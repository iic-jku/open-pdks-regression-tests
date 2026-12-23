#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
"""Reproduce the six extractor defects of the PEX bench on this PDK and decide whether each is still there.

Every case runs in a fresh directory under runs/defects/, through sak-pex.sh as the flow does, except
defect 4, which needs ext2spice hierarchy switched on and off in Magic directly. The verdict of each
defect is computed from the extracted numbers, never assumed: "present", "fixed", or "unclear" when
the numbers fit neither, and "no reference" when the FasterCap matrices for defect 6 are missing.
The transcript goes to stdout, the verdicts and numbers to runs/defects.json, which
pex-bench-expected files next to results.json and the report generator reads.

runs/defects.json is written only when every defect has a verdict. An extraction without a
netlist or a defect that raises ends with exit code 1 and no file, so a broken run cannot be
filed. "defects.py --verify <file>" checks that a file is complete and comes from the tools on
the PATH, which pex-bench-expected runs before it files one. "defects.py --compare <fresh>
<expected>" fails when a verdict differs from the filed one, which make pex-bench runs, so a
defect fixed upstream shows up there like an UNEXPECTED PASS of the regression.
"""
import ast
import glob
import json
import os
import re
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.realpath(__file__))
BENCH = os.path.realpath(os.path.join(HERE, ".."))
RUNS = os.path.join(BENCH, "runs", "defects")
OUT = os.path.join(BENCH, "runs", "defects.json")
sys.path.insert(0, HERE)
from read_kpex import SUBSTRATE, summary  # noqa: E402

PDK = os.environ.get("PDK", "")
PDKPATH = os.environ.get("PDKPATH", "")
SAK_PEX = os.environ.get("SAK_PEX") or "sak-pex.sh"
IDS = ["1", "2a", "2b", "3", "4", "5", "6"]
MULT = {"f": 1e-15, "p": 1e-12, "a": 1e-18, "n": 1e-9, "": 1.0}
FAILED = []


def const(script, name):
    """A top-level literal of a sibling script, read without running it (analyse.py and
    compare_engines.py execute on import)."""
    tree = ast.parse(open(os.path.join(HERE, script), encoding="utf-8").read())
    for node in tree.body:
        if isinstance(node, ast.Assign) and any(getattr(t, "id", None) == name for t in node.targets):
            return ast.literal_eval(node.value)
    raise KeyError("%s has no %s" % (script, name))


def netlist(path):
    """(ports, capacitors {(n1, n2): F}, resistors [(n1, n2, Ohm)]) of a flat SPICE file."""
    ports, caps, res = [], {}, []
    if not os.path.exists(path):
        return None
    for line in open(path, encoding="utf-8", errors="replace"):
        p = line.split(";")[0].split()
        if not p:
            continue
        if p[0].lower() == ".subckt":
            ports = p[2:]
        elif p[0][0] in "Cc" and len(p) >= 4:
            m = re.match(r"([0-9.eE+-]+)([fpan]?)", p[3])
            if m:
                key = tuple(sorted((p[1], p[2])))
                caps[key] = caps.get(key, 0.0) + float(m.group(1)) * MULT[m.group(2)]
        elif p[0][0] in "Rr" and len(p) >= 4:
            res.append((p[1], p[2], float(re.match(r"[0-9.eE+-]+", p[3]).group(0))))
    return ports, caps, res


def is_sub(node):
    return node in SUBSTRATE or "sub" in node.lower() or bool(re.match(r"w_.*#$", node))


def coupling(caps):
    return sum(v for (a, b), v in caps.items() if not is_sub(a) and not is_sub(b))


def to_sub(caps):
    """Capacitance to substrate per net, RC nodes (net.n0, net.t1) folded onto their net."""
    out = {}
    for (a, b), v in caps.items():
        if is_sub(a) != is_sub(b):
            n = (b if is_sub(a) else a).split(".")[0]
            out[n] = out.get(n, 0.0) + v
    return out


def sakpex(tag, cell, *args):
    d = os.path.join(RUNS, tag)
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d)
    cmd = [SAK_PEX, *args, "--workdir", d, os.path.join(BENCH, "layout", cell + ".gds")]
    with open(os.path.join(d, "log"), "w", encoding="utf-8") as log:
        subprocess.run(cmd, stdout=log, stderr=subprocess.STDOUT, cwd=BENCH)
    n = netlist(os.path.join(d, cell + ".pex.spice"))
    if n is None:
        FAILED.append("%s (%s)" % (tag, " ".join(cmd)))
    return n


def magic_hier(tag, cell, mode):
    """Flat extraction of one cell with ext2spice hierarchy on or off, as try_hier.sh does."""
    d = os.path.join(RUNS, tag)
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(d)
    tcl = os.path.join(d, "run.tcl")
    with open(tcl, "w", encoding="utf-8") as f:
        f.write("\n".join([
            "crashbackups stop", "drc off",
            "gds read %s" % os.path.join(BENCH, "layout", cell + ".gds"),
            "load %s" % cell, "select top cell", "flatten f", "load f",
            "cellname delete %s -noprompt" % cell, "cellname rename f %s" % cell, "select top cell",
            "extract path %s" % d, "extract all", "ext2spice format ngspice",
            "ext2spice hierarchy %s" % mode, "ext2spice cthresh 0.01",
            "ext2spice -p %s -o %s" % (d, os.path.join(d, "out.spice")), "quit -noprompt", ""]))
    rc = os.path.join(PDKPATH, "libs.tech", "magic", PDK + ".magicrc")
    with open(os.path.join(d, "log"), "w", encoding="utf-8") as log:
        subprocess.run(["magic", "-dnull", "-noconsole", "-rcfile", rc, tcl], stdout=log,
                       stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL, cwd=d)
    n = netlist(os.path.join(d, "out.spice"))
    if n is None:
        FAILED.append(tag)
    return n


def fc_finest(cell):
    """The finest filed FasterCap solve of a cell, expected/ only, as the report reads it: a local
    FASTERCAP=1 run must not become the evidence that pex-bench-expected files."""
    for amax in const("compare_engines.py", "FINE"):
        dirs = sorted(glob.glob(os.path.join(BENCH, "expected", "fastercap", "%s_a%s_*" % (cell, amax))))
        dirs += sorted(glob.glob(os.path.join(BENCH, "expected", "fastercap", "%s_a%s" % (cell, amax))))
        for d in dirs:
            s = summary(d)
            if s:
                return s + (os.path.basename(d),)
    return None


def fF(x):
    return round(x * 1e15, 5)


def version(cmd):
    try:
        out = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8").stdout
        return out.split("\n")[0].replace("kpex ", "").strip()
    except OSError:
        return "not found"


DEFECTS = []


def verdict(did, title, case, verdict_, values, note):
    DEFECTS.append({"id": did, "title": title, "case": case, "verdict": verdict_,
                    "values": values, "note": note})
    print("    -> defect %s: %s. %s" % (did, verdict_.upper(), note))
    print()


def defect1():
    print("=== 1  full-RC adds every coupling capacitance to ground as well ===")
    cases = []
    for cell, args in (("sidewall_m1_s0p2", ("--res-threshold", "0", "--min-res", "0", "--min-delay", "0")),
                       ("rc_tee_pair_m1", ("--res-threshold", "10000", "--min-res", "1000", "--min-delay", "0"))):
        m2 = sakpex("d1_%s_m2" % cell, cell, "--mode", "2")
        m3 = sakpex("d1_%s_m3" % cell, cell, "--mode", "3", *args)
        if not (m2 and m3):
            return
        cc = coupling(m2[1])
        excess = sum(m3[1].values()) - sum(m2[1].values())
        factor = excess / (2 * cc) if cc else 0.0
        print("  %-18s mode 2: coupling %.4f fF, total %.4f fF | mode 3 %s: %d R, total %.4f fF"
              % (cell, fF(cc), fF(sum(m2[1].values())), " ".join(args), len(m3[2]), fF(sum(m3[1].values()))))
        print("  %-18s excess %.4f fF = %.3f x the coupling on each of the two nets" % ("", fF(excess), factor))
        cases.append((cell, factor, cc, excess, len(m3[2])))
    # The pair of plain wires showed the double count without any resistor network on Magic 8.3.681,
    # so it counts as evidence, but "fixed" also needs the case with a network to be clean.
    cell, factor, cc, excess, nres = max(cases, key=lambda c: abs(c[1]))
    if factor > 0.5:
        v = "present"
    elif all(abs(c[1]) < 0.05 for c in cases) and cases[-1][4]:
        v = "fixed"
        cell, factor, cc, excess, nres = cases[-1]
    else:
        v = "unclear"
    verdict("1", "Full-RC (EXT_MODE=3) adds every coupling capacitance to ground as well", cell, v,
            {"coupling_fF": fF(cc), "excess_fF": fF(excess), "factor": round(factor, 4), "resistors": nres},
            "Mode 3 with %d resistors exceeds mode 2 by %.3f x the coupling per net (1 = double count, 0 = correct)."
            % (nres, factor))


def defect2():
    print("=== 2  the shipped extresist defaults against a branched and an unbranched net ===")
    ref = sakpex("d2_cross_open", "cross_m1", "--mode", "3", "--res-threshold", "0", "--min-res", "0", "--min-delay", "0")
    dflt = sakpex("d2_cross_default", "cross_m1", "--mode", "3")
    if ref and dflt:
        used = {n.split(".")[0] for a, b, _ in dflt[2] for n in (a, b)}
        used |= {n.split(".")[0] for k in dflt[1] for n in k}
        lost = [p for p in dflt[0] if p not in used]
        for tag, n in (("open gates", ref), ("shipped defaults", dflt)):
            print("  cross_m1 %-17s %d R: %s" % (tag, len(n[2]), " | ".join("%s %s %.4f" % r for r in n[2])))
        collapsed = bool(lost) or 0 < len(dflt[2]) < len(ref[2])
        v = "present" if collapsed else "fixed"
        verdict("2a", "The shipped MINDELAY=1 collapses a branched resistor network", "cross_m1", v,
                {"resistors_open": len(ref[2]), "resistors_default": len(dflt[2]), "ports_unconnected": lost},
                "At the shipped defaults %d of %d resistors, %s." % (
                    len(dflt[2]), len(ref[2]), "unconnected ports " + ", ".join(lost) if lost else "every port connected"))
    ref = sakpex("d2_long_open", "res_long_m1", "--mode", "3", "--res-threshold", "0", "--min-res", "0", "--min-delay", "0")
    dflt = sakpex("d2_long_default", "res_long_m1", "--mode", "3")
    if ref and dflt:
        r_open = sum(r[2] for r in ref[2])
        print("  res_long_m1 open gates %d R, %.4f Ohm | shipped defaults %d R" % (len(ref[2]), r_open, len(dflt[2])))
        # THRESHOLD defaults to 10 Ohm, so a longer wire has to keep its resistor
        v = "present" if not dflt[2] and r_open > 10.0 else "fixed" if dflt[2] else "unclear"
        verdict("2b", "An unbranched net above THRESHOLD gets no resistor at the shipped defaults", "res_long_m1", v,
                {"resistance_open_ohm": round(r_open, 4), "resistors_default": len(dflt[2])},
                "%.2f Ohm wire, %d resistor(s) at the shipped defaults." % (r_open, len(dflt[2])))


def defect3():
    print("=== 3  C-decoupled drops coupling instead of grounding it ===")
    cell = "sidewall_m1_s0p2"
    m1 = sakpex("d3_m1", cell, "--mode", "1")
    m2 = sakpex("d3_m2", cell, "--mode", "2")
    # the same 0.5 x 50 um Metal1 wire alone, 60 um from the plate of capsub_m1
    lone = sakpex("d3_lone", "capsub_m1", "--mode", "2")
    if not (m1 and m2 and lone):
        return
    cc, sub2, sub1 = coupling(m2[1]), to_sub(m2[1]), to_sub(m1[1])
    alone = to_sub(lone[1]).get("wire", 0.0)
    for k, v in sorted(m1[1].items()):
        print("  mode 1: %s %s %.5f fF" % (k[0], k[1], fF(v)))
    for k, v in sorted(m2[1].items()):
        print("  mode 2: %s %s %.5f fF" % (k[0], k[1], fF(v)))
    print("  the same wire alone (capsub_m1, mode 2): %.5f fF" % fF(alone))
    nets = sorted(sub2)
    grounded = sum(sub2[n] for n in nets) / len(nets) + cc
    got = sum(sub1.get(n, 0.0) for n in nets) / len(nets) + coupling(m1[1])
    # the defect is mode 1 extracting each wire as if its neighbour were absent
    if not coupling(m1[1]) and alone and abs(got - alone) < 0.01 * alone and got < grounded - 0.05 * cc:
        v = "present"
    elif abs(got - grounded) < 0.02 * grounded:
        v = "fixed"
    else:
        v = "unclear"
    verdict("3", "C-decoupled (EXT_MODE=1) drops coupling instead of grounding it", cell, v,
            {"mode1_per_net_fF": fF(got), "lone_wire_fF": fF(alone), "grounded_per_net_fF": fF(grounded),
             "coupling_fF": fF(cc)},
            "Mode 1 gives %.4f fF per wire, the wire alone %.4f fF, grounding the coupling would give %.4f fF."
            % (fF(got), fF(alone), fF(grounded)))


def defect4():
    print("=== 4  ext2spice hierarchy on moves wire capacitance to other nets ===")
    off = magic_hier("d4_off", "hier_test", "off")
    on = magic_hier("d4_on", "hier_test", "on")
    if not (off and on):
        return
    keys = sorted(set(off[1]) | set(on[1]))
    moved = sum(abs(off[1].get(k, 0.0) - on[1].get(k, 0.0)) for k in keys) / 2
    for k in keys:
        print("  %-48s off %9.5f  on %9.5f fF" % ("%s %s" % k, fF(off[1].get(k, 0.0)), fF(on[1].get(k, 0.0))))
    total = sum(off[1].values())
    v = "present" if moved > 0.01 * total else "fixed" if moved < 1e-4 * total else "unclear"
    verdict("4", "ext2spice hierarchy on moves wire capacitance to other nets", "hier_test", v,
            {"moved_fF": fF(moved), "total_off_fF": fF(total), "total_on_fF": fF(sum(on[1].values()))},
            "%.4f fF of %.4f fF lands on another net with hierarchy on." % (fF(moved), fF(total)))


def defect5():
    print("=== 5  Magic's lateral coupling against the deck coefficient ===")
    deck = os.path.join(PDKPATH, "libs.tech", "magic", PDK + "-extract.tech")
    if not os.path.exists(deck):  # older PDK trees keep the extract section in the main tech file
        deck = os.path.join(PDKPATH, "libs.tech", "magic", PDK + ".tech")
    # the first metal1 sidewall line is the nominal variant in all four decks, the one analyse.py uses
    m = re.search(r"^\s*defaultsidewall\s+allm1\s+metal1\s+(\S+)\s+(\S+)\s*$",
                  open(deck, encoding="utf-8").read(), re.M)
    k, off = float(m.group(1)), float(m.group(2))
    n = sakpex("d5_m2", "sidewall_m1_s0p8", "--mode", "2")
    if not n:
        return
    cc, formula = coupling(n[1]), k * 50 / (0.8 + off) * 1e-18
    ratio = cc / formula
    print("  deck: defaultsidewall allm1 metal1 %s %s, so %s x 50 / (0.8 + %s) = %.5f fF" % (k, off, k, off, fF(formula)))
    print("  Magic, mode 2: %.5f fF, %.4f x the deck" % (fF(cc), ratio))
    v = "present" if ratio < 0.75 else "fixed" if abs(ratio - 1) < 0.02 else "unclear"
    verdict("5", "Magic's lateral coupling is half the deck coefficient", "sidewall_m1_s0p8", v,
            {"magic_fF": fF(cc), "deck_fF": fF(formula), "ratio": round(ratio, 4)},
            "Magic emits %.4f x the deck value." % ratio)


def defect6():
    print("=== 6  the halo model sends shielded plate-to-plate coupling to the substrate ===")
    lo, up = const("analyse.py", "OVER")[-1][0]
    cell = "overlap_%s_%s" % (lo, up)
    n = sakpex("d6_m2", cell, "--mode", "2")
    if not n:
        return
    sub = to_sub(n[1])
    top = min(sub, key=sub.get)
    mc, mtop = coupling(n[1]), sub[top]
    print("  Magic, mode 2:    coupling %.4f fF, upper plate to substrate %.4f fF" % (fF(mc), fF(mtop)))
    fc = fc_finest(cell)
    if not fc:
        verdict("6", "The halo model sends shielded plate-to-plate coupling to the substrate", cell, "no reference",
                {"magic_coupling_fF": fF(mc), "magic_top_sub_fF": fF(mtop)},
                "No FasterCap matrices in expected/fastercap/ for this cell.")
        return
    names, coup, resid, asym, src = fc
    s = next((x for x in names if x in SUBSTRATE), "VSUBS")
    sig = [x for x in names if x != s]
    fsub = {x: coup.get(tuple(sorted((s, x))), 0.0) for x in sig}
    ftop = min(fsub, key=fsub.get)
    fcc = coup.get(tuple(sorted(sig)), 0.0)
    print("  FasterCap %s: coupling %.4f fF, upper plate to substrate %.4f fF, to far field %.4f fF, asymmetry %.2f %%"
          % (src, fF(fcc), fF(fsub[ftop]), fF(resid[ftop]), asym))
    deficit = (fcc - mc) / fcc
    misrouted = mtop > fsub[ftop] + resid[ftop]
    v = "present" if deficit > 0.10 and misrouted else "fixed" if abs(deficit) < 0.05 else "unclear"
    verdict("6", "The halo model sends shielded plate-to-plate coupling to the substrate", cell, v,
            {"magic_coupling_fF": fF(mc), "magic_top_sub_fF": fF(mtop), "fastercap_coupling_fF": fF(fcc),
             "fastercap_top_sub_fF": fF(fsub[ftop]), "fastercap_far_field_fF": fF(resid[ftop]),
             "fastercap_asymmetry_pct": round(asym, 2), "fastercap_run": src},
            "Magic's coupling is %.1f %% below the field solve, and its %.4f fF to substrate %s the %.4f fF the solve "
            "sends to substrate and far field." % (deficit * 100, fF(mtop), "exceeds" if misrouted else "is within",
                                                  fF(fsub[ftop] + resid[ftop])))


def verify(path):
    """Exit 1 unless the file holds a verdict for every defect and names the Magic and kpex on the PATH."""
    d = json.load(open(path, encoding="utf-8"))
    ids = [x["id"] for x in d.get("defects", [])]
    tools = (version(["magic", "--version"]), version(["kpex", "--version"]))
    if sorted(ids) != sorted(IDS) or tools != (d.get("magic"), d.get("kpex")):
        sys.exit("[DEFECTS] %s is incomplete or stale: defects %s, Magic %s, kpex %s, the PATH has Magic %s, kpex %s. "
                 "Rerun make pex-bench-defects." % (path, " ".join(ids), d.get("magic"), d.get("kpex"), *tools))


def compare(fresh, expected):
    """Exit 1 unless every defect has the verdict filed in the expected file."""
    want = {d["id"]: d["verdict"] for d in json.load(open(expected, encoding="utf-8"))["defects"]}
    if not os.path.exists(fresh):
        sys.exit("[DEFECTS] FAILED, %s is not there" % fresh)
    got = {d["id"]: d["verdict"] for d in json.load(open(fresh, encoding="utf-8"))["defects"]}
    changed = ["%s expected %s, got %s" % (i, want.get(i, "none"), got.get(i, "none"))
               for i in IDS if want.get(i) != got.get(i)]
    if changed:
        print("[DEFECTS] CHANGED %d of %d verdicts: %s. Re-bless a deliberate change with make pex-bench-defects "
              "and make pex-bench-expected." % (len(changed), len(IDS), ", ".join(changed)))
        sys.exit(1)
    print("[DEFECTS] %d verdicts as expected" % len(IDS))


def main():
    if sys.argv[1:2] == ["--verify"]:
        return verify(sys.argv[2])
    if sys.argv[1:2] == ["--compare"]:
        return compare(sys.argv[2], sys.argv[3])
    if not PDK or not PDKPATH:
        sys.exit("[DEFECTS] PDK and PDKPATH are not set, run this through make pex-bench-defects")
    if os.path.exists(OUT):
        os.remove(OUT)
    os.makedirs(RUNS, exist_ok=True)
    magic_v, kpex_v = version(["magic", "--version"]), version(["kpex", "--version"])
    print("[DEFECTS] %s, Magic %s, kpex %s" % (PDK, magic_v, kpex_v))
    print()
    for f in (defect1, defect2, defect3, defect4, defect5, defect6):
        try:
            f()
        except Exception as e:  # one broken case must not lose the verdicts of the others
            FAILED.append("%s (%s: %s)" % (f.__name__, type(e).__name__, e))
            print("    -> %s raised %s: %s" % (f.__name__, type(e).__name__, e))
            print()
    print("[DEFECTS] %s" % ", ".join("%s %s" % (d["id"], d["verdict"]) for d in DEFECTS))
    missing = [i for i in IDS if i not in [d["id"] for d in DEFECTS]]
    if FAILED or missing:
        print("[DEFECTS] FAILED, nothing written. No verdict for: %s. %s" % (" ".join(missing), "; ".join(FAILED)))
        sys.exit(1)
    with open(OUT, "w", encoding="utf-8") as fh:
        json.dump({"pdk": PDK, "magic": magic_v, "kpex": kpex_v, "defects": DEFECTS}, fh, indent=1)
        fh.write("\n")
    print("[DEFECTS] wrote %s" % os.path.relpath(OUT, BENCH))
    return OUT


if __name__ == "__main__":
    main()
