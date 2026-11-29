#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0

"""Tables A to E: the deck arithmetic against what Magic extracted.

Reads the netlists the bench Makefile writes into netlist/pex/ and prints the comparison.
With --json <file> it also writes every compared value for check_results.py.
"""
import json
import os
import re
import sys

BENCH = os.path.realpath(os.path.join(os.path.dirname(os.path.realpath(__file__)), ".."))
PEX = os.path.join(BENCH, "netlist", "pex")
MULT = {"f": 1e-15, "p": 1e-12, "a": 1e-18, "n": 1e-9, "": 1.0}

# aF/um^2 and aF/um.
# All coefficients from the nominal "variants ()" blocks of libs.tech/magic/sky130A-extract.tech
# (open_pdks 1.0.620, which moved the extract section out of the main tech file). The style
# opens at line 6 with "style ngspice variants (),(orig),(si),(hrhc),(lrhc),(hrlc),(lrlc)"; the
# resistances follow in the "variants (),(orig),(si)" block at 94 and the capacitances in the
# one at 264.
# This stack has six conductors: li1, the local interconnect, sits below Metal1 and is a
# conductor in its own right, with a sheet resistance two orders of magnitude above the metals.
# aF/um^2 and aF/um.
AREA = {"li1": 36.888, "m1": 26.009, "m2": 18.430, "m3": 13.292, "m4": 9.153, "m5": 6.785}
PERI = {"li1": 35.149, "m1": 36.253, "m2": 32.926, "m3": 36.470, "m4": 32.609, "m5": 36.431}
# defaultoverlap / defaultsideoverlap (upper edge down to the lower plate)
OVER = [(("li1", "m1"), 116.950, 54.599), (("m1", "m2"), 147.570, 57.285),
        (("m2", "m3"), 88.540, 61.869), (("m3", "m4"), 93.081, 62.163),
        (("m4", "m5"), 70.131, 74.635), (("m1", "m3"), 36.034, 48.005),
        (("m1", "m5"), 10.011, 40.634)]
# mOhm/square. li1 is 12.8 Ohm/square, a hundred times the metals: res_li1 comes out at 1.27 kOhm.
RSH = {"li1": 12800, "m1": 125, "m2": 125, "m3": 47, "m4": 47, "m5": 29}
# mOhm/cut. Deck names: mcon, m2c, m3c, via3, via4. Four distinct values over five levels,
# the widest spread of any of the four PDKs.
RVIA = {("li1", "m1"): 9300, ("m1", "m2"): 4500, ("m2", "m3"): 3410,
        ("m3", "m4"): 3410, ("m4", "m5"): 380}
# Which via-chain family table E reads per level. One via family per level in this PDK, as in
# gf180mcuD, so every level is a vc_* chain and there is no gen_via3.py.
VIA_CELL = {("li1", "m1"): "vc", ("m1", "m2"): "vc", ("m2", "m3"): "vc",
            ("m3", "m4"): "vc", ("m4", "m5"): "vc"}
SIDEWALL_M1 = (45.560, 0.268)
SPACINGS = ((0.2, "0p2"), (0.4, "0p4"), (0.8, "0p8"), (1.6, "1p6"), (3.2, "3p2"))

ROWS = []   # (table, key, source, value) for --json


def magic(cell, mode):
    return os.path.join(PEX, "%s_magic_pex_%d.spice" % (cell, mode))


def caps(path):
    out = {}
    if not os.path.exists(path):
        return out
    for line in open(path):
        if line.startswith("C"):
            p = line.split()
            m = re.match(r"([0-9.eE+-]+)([fpan]?)$", p[3])
            out[tuple(sorted((p[1], p[2])))] = float(m.group(1)) * MULT[m.group(2)]
    return out


def res(path):
    out = []
    if os.path.exists(path):
        for line in open(path):
            if line.startswith("R"):
                p = line.split()
                out.append((p[1], p[2], float(p[3])))
    return out


def row(table, key, name, pred, got):
    ROWS.append((table, key, "deck", pred))
    if got is None:
        print("%-22s %12.4f %12s %10s" % (name, pred, "-", "-"))
        return
    ROWS.append((table, key, "magic", got))
    print("%-22s %12.4f %12.4f %9.2f%%" % (name, pred, got, (got - pred) / pred * 100.0))


print("=" * 70)
print("A  Capacitance to substrate: C = A*areacap + P*perimc     [fF]")
print("%-22s %12s %12s %10s" % ("structure", "hand calc", "Magic", "delta"))
print("-" * 70)
for m in AREA:
    c = caps(magic("capsub_" + m, 2))
    for tag, A, P in (("plate", 2500.0, 200.0), ("wire", 25.0, 101.0)):
        got = next((v * 1e15 for k, v in c.items() if tag in k), None)
        row("A", "%s_%s" % (m, tag), "%s %s" % (m, tag), (A * AREA[m] + P * PERI[m]) * 1e-3, got)

print()
print("=" * 70)
print("B  Overlap between layers: C = A*overlap + P*sideoverlap  [fF]")
print("   (30x30 lower plate, 10x10 upper plate centred on it)")
print("%-22s %12s %12s %10s" % ("pair", "hand calc", "Magic", "delta"))
print("-" * 70)
for (lo, up), ov, sov in OVER:
    got = caps(magic("overlap_%s_%s" % (lo, up), 2)).get(("bot", "top"))
    row("B", "%s_over_%s" % (up, lo), "%s over %s" % (up, lo),
        (100.0 * ov + 40.0 * sov) * 1e-3, got * 1e15 if got else None)

print()
print("=" * 70)
print("C  Lateral sidewall coupling, M1, W=0.5 um, L=50 um       [fF]")
print("   tech line: defaultsidewall allm1 metal1 %s %s" % SIDEWALL_M1)
print("%-10s %12s %12s %10s" % ("spacing", "k*L/(s+off)", "Magic", "Magic/deck"))
print("-" * 70)
# Magic 8.3.679 to 8.3.692 emitted half of this, with the offset quantised to whole lambda;
# 8.3.693 emits the full value with the exact offset again (magic#557).
k, off = SIDEWALL_M1
for s, tag in SPACINGS:
    got = caps(magic("sidewall_m1_s" + tag, 2)).get(("a", "b"))
    full = k * 50.0 / (s + off) * 1e-3
    ROWS.append(("C", "s" + tag, "deck", full))
    if got is None:
        print("%-10.2f %12.4f %12s %10s" % (s, full, "-", "-"))
        continue
    ROWS.append(("C", "s" + tag, "magic", got * 1e15))
    print("%-10.2f %12.4f %12.4f %9.4f" % (s, full, got * 1e15, got * 1e15 / full))
print()
print("=" * 70)
print("D  Sheet resistance, 1 um wide wire, ports 99 um apart    [Ohm]")
print("   (full-RC with THRESHOLD=0 MINRES=0 MINDELAY=0, the only setting that emits it)")
print("%-22s %12s %12s %10s" % ("layer", "99*Rsheet", "Magic", "delta"))
print("-" * 70)
for m in RSH:
    r = res(magic("res_" + m, 3))
    row("D", m, m, 99.0 * RSH[m] * 1e-3, r[0][2] if r else None)

print()
print("=" * 70)
print("E  Contact resistance, n cuts in parallel                 [Ohm]")
print("%-22s %12s %12s %10s" % ("via / cuts", "Rvia/n", "Magic (diff)", "delta"))
print("-" * 70)
for (lo, up), rv in RVIA.items():
    pre = VIA_CELL[(lo, up)]
    vals = {}
    for n in (1, 2, 4, 8):
        r = res(magic("%s_%s_%s_n%d" % (pre, lo, up, n), 3))
        if r:
            vals[n] = r[0][2]
    if 1 not in vals:
        continue
    base_metal = vals[1] - rv * 1e-3
    for n in sorted(vals):
        row("E", "%s_%s_n%d" % (lo, up, n), "%s-%s  n=%d" % (lo, up, n), rv * 1e-3 / n, vals[n] - base_metal)

if "--json" in sys.argv:
    out = sys.argv[sys.argv.index("--json") + 1]
    with open(out, "w") as f:
        json.dump([{"table": t, "key": k, "source": s, "value": v} for t, k, s, v in ROWS], f, indent=1)
    print("\nwrote %d values to %s" % (len(ROWS), out))
