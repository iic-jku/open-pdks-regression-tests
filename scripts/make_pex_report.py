#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
"""Write <pdk>/pex_bench/report/pex_bench_report.html from the committed expected values of one bench,
and doc/pex_bench/index.html, the defect verdicts of all benches side by side.

Usage: make_pex_report.py <bench dir>     (make pex-bench-report runs it)

Reads only what is committed under expected/: results.json (tables A to H), defects.json (the
verdicts of pex-bench-defects), the table titles of RESULTS.txt, and the FasterCap matrices with
their PROVENANCE.md. A local run in netlist/ or runs/ never leaks into the page, so the report
always shows the state the repository vouches for. The same script writes the page of every PDK,
which keeps the four pages alike. The defects themselves are explained once, in
doc/pex_bench/defects.html.
"""
import ast
import glob
import html
import json
import os
import re
import sys

ENGINES = [("deck", "deck"), ("magic", "Magic"), ("kpex25", "kpex 2.5D"), ("fastercap", "FasterCap")]
TITLES = {
    "A": "Capacitance to substrate: C = A*areacap + P*perimc [fF]",
    "B": "Overlap between layers: C = A*overlap + P*sideoverlap [fF]",
    "C": "Lateral sidewall coupling, Metal1, W = 0.5 um, L = 50 um [fF]",
    "D": "Sheet resistance, 1 um wide wire, ports 99 um apart [Ohm]",
    "E": "Contact resistance, n cuts in parallel [Ohm]",
    "F": "Capacitance to substrate: three models against a field solve [fF]",
    "G": "Interlayer overlap, plate-to-plate coupling [fF]",
    "H": "Lateral sidewall coupling, Metal1, W = 0.5 um, L = 50 um [fF]",
}
CHIP = {"fixed": "ok", "present": "bad", "unclear": "warn", "no reference": "warn"}
# raw-matrix asymmetry in per cent: settled below ASYM_WARN, not quotable above ASYM_REFUSE of make_fastercap_expected.sh
ASYM_WARN = 0.2
ASYM_REFUSE = 5.0
FONTS = ("https://fonts.googleapis.com/css2?family=Archivo:wght@500;600;700"
         "&family=IBM+Plex+Mono:wght@400;500;600&family=Source+Serif+4:opsz,wght@8..60,400;8..60,600&display=swap")


def esc(s):
    return html.escape(str(s), quote=True)


def load(path, default=None):
    if not os.path.exists(path):
        return default
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def titles(bench):
    """Table titles as the bench prints them in RESULTS.txt, with the defaults above as fallback."""
    out = dict(TITLES)
    path = os.path.join(bench, "expected", "RESULTS.txt")
    if os.path.exists(path):
        for line in open(path, encoding="utf-8"):
            m = re.match(r"^([A-H])  (.+?)\s*$", line)
            if m:
                out[m.group(1)] = re.sub(r"\s{2,}", " ", m.group(2))
    return out


def provenance(bench):
    path = os.path.join(bench, "expected", "fastercap", "PROVENANCE.md")
    if not os.path.exists(path):
        return {}
    rows = re.findall(r"^\| ([^|]+?) \| ([^|]*?) \|$", open(path, encoding="utf-8").read(), re.M)
    return {k: v for k, v in rows if k.strip() and not k.startswith("-")}


def fc_finest(bench, cell, fine, summary):
    """The finest filed FasterCap solve of a cell, as compare_engines.py picks it, expected/ only."""
    for amax in fine:
        for d in sorted(glob.glob(os.path.join(bench, "expected", "fastercap", "%s_a%s_*" % (cell, amax)))) + \
                sorted(glob.glob(os.path.join(bench, "expected", "fastercap", "%s_a%s" % (cell, amax)))):
            s = summary(d)
            if s:
                return s[3], os.path.basename(d)
    return None


def cell_of(table, key):
    if table == "F":
        return "capsub_" + key.rsplit("_", 1)[0]
    if table == "G":
        up, lo = key.split("_over_")
        return "overlap_%s_%s" % (lo, up)
    if table == "H":
        return "sidewall_m1_" + key
    return None


def label(table, key):
    if table in ("A", "F"):
        return key.replace("_", " ")
    if table in ("B", "G"):
        return key.replace("_over_", " over ")
    if table in ("C", "H"):
        return key[1:].replace("p", ".") + " um"
    if table == "E":
        lo, up, n = key.split("_")
        return "%s-%s, %s cut%s" % (lo, up, n[1:], "" if n == "n1" else "s")
    return key


def delta(got, ref):
    if got is None or not ref:
        return ""
    d = (got - ref) / ref * 100.0
    cls = "d-ok" if abs(d) <= 0.5 else "" if abs(d) <= 5 else "d-warn" if abs(d) <= 20 else "d-bad"
    return '<td class="%s">%+.2f %%</td>' % (cls, d)


def table_html(letter, title, rows, bench, fine, summary):
    keys = []
    vals = {}
    for r in rows:
        if r["key"] not in keys:
            keys.append(r["key"])
        vals[(r["key"], r["source"])] = r["value"]
    sources = [s for s, _ in ENGINES if any((k, s) in vals for k in keys)]
    fcol = "fastercap" in sources
    head = ["Structure"] + [n for s, n in ENGINES if s in sources]
    ref = "fastercap" if fcol else "deck"
    if fcol:
        head.append("FC asym.")
    comp = [s for s in sources if s not in ("deck", ref)]
    if fcol:
        comp = ["deck"] + comp
    head += ["%s vs %s" % (dict(ENGINES)[s], dict(ENGINES)[ref]) for s in comp]
    out = ['<div class="tablewrap"><table>', "<caption>%s &middot; %s</caption>" % (letter, esc(title)),
           "<thead><tr>%s</tr></thead><tbody>" % "".join("<th>%s</th>" % esc(h) for h in head)]
    for k in keys:
        tds = ["<td>%s</td>" % esc(label(letter, k))]
        tds += ["<td>%s</td>" % ("%.4f" % vals[(k, s)] if (k, s) in vals else "&ndash;") for s in sources]
        unconv = False
        if fcol:
            fc = fc_finest(bench, cell_of(letter, k), fine, summary)
            unconv = bool(fc and fc[0] > ASYM_REFUSE)
            tds.append('<td title="%s"%s>%s</td>' % (esc(fc[1]) if fc else "",
                                                    ' class="d-warn"' if fc and fc[0] > ASYM_WARN else "",
                                                    "%.2f %%" % fc[0] if fc else "&ndash;"))
        tds += [delta(vals.get((k, s)), vals.get((k, ref))) or "<td></td>" for s in comp]
        out.append('<tr%s>%s</tr>' % (' class="unconv"' if unconv else "", "".join(tds)))
    out.append("</tbody></table></div>")
    if fcol:
        out.append('<p class="tnote">FasterCap is the finest filed solve per cell. FC asym. is the raw matrix '
                   'asymmetry, an estimate of the numerical error of that solve: marked above %g %%, where the '
                   'solve has not settled to that criterion, greyed above %g %%, where it is not quotable. How far '
                   'each mesh is from converged is in <a href="../../../doc/pex_bench/fastercap.md">fastercap.md</a>.'
                   '</p>' % (ASYM_WARN, ASYM_REFUSE))
    return "\n".join(out)


def main(bench):
    bench = os.path.realpath(bench)
    sys.path.insert(0, os.path.join(bench, "scripts"))
    from read_kpex import summary  # noqa: E402  (the bench's own reader, identical in every bench)

    tree = ast.parse(open(os.path.join(bench, "scripts", "compare_engines.py"), encoding="utf-8").read())
    fine = next(ast.literal_eval(n.value) for n in tree.body if isinstance(n, ast.Assign)
                and any(getattr(t, "id", None) == "FINE" for t in n.targets))
    pdk = os.path.basename(os.path.dirname(bench))
    results = load(os.path.join(bench, "expected", "results.json"), [])
    defects = load(os.path.join(bench, "expected", "defects.json"), {})
    prov = provenance(bench)
    names = titles(bench)
    n_layouts = len(glob.glob(os.path.join(bench, "layout", "*.gds")))
    doc = "../../../doc/pex_bench/"

    n_fc = len(glob.glob(os.path.join(bench, "expected", "fastercap", "*", "")))
    # the settings of the solves the tables quote, which may come from several runs of the script
    quoted = [q[1] for q in (fc_finest(bench, cell_of(r["table"], r["key"]), fine, summary) for r in results
                             if r["source"] == "fastercap") if q]
    found = [re.search(r"_a([0-9.]+)(?:_b[0-9.]+_t([0-9.]+))?$", q) for q in quoted]
    amaxes = sorted({m.group(1) for m in found if m}, key=float)
    tols = sorted({m.group(2) for m in found if m and m.group(2)}, key=float)
    # the kpex of each quoted solve from its done marker ("0 kpex 0.12.0"), not of the last run alone
    kpexes = set()
    for q in quoted:
        done = os.path.join(bench, "expected", "fastercap", q, "done")
        kpexes.add(open(done, encoding="utf-8").read().split(" ", 1)[1].strip() if os.path.exists(done) else "?")
    if prov:
        fc_meta = "%s, %s, amax %s, tolerance %s" % (prov.get("produced", "?")[:10], " and ".join(sorted(kpexes)) or "?",
                                                     " and ".join(amaxes) or "?", " and ".join(tols) or "?")
    else:
        fc_meta = "%d filed solves, no PROVENANCE.md" % n_fc if n_fc else "no filed matrices"
    meta = [("PDK", pdk), ("Magic", defects.get("magic", "?")), ("kpex", defects.get("kpex", "?")),
            ("FasterCap reference", fc_meta), ("Structures", "%d layouts" % n_layouts),
            ("Checked values", "%d in expected/results.json" % len(results))]

    out = ["<!DOCTYPE html>", '<html lang="en">', "<head>", '<meta charset="utf-8">',
           '<meta name="viewport" content="width=device-width, initial-scale=1">',
           "<title>%s PEX Bench</title>" % esc(pdk),
           '<link rel="preconnect" href="https://fonts.googleapis.com">',
           '<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>',
           '<link rel="stylesheet" href="%s">' % FONTS.replace("&", "&amp;"),
           '<link rel="stylesheet" href="%sreport.css">' % doc, "</head>", "<body>", '<div class="page">',
           '<header class="mast">', '<p class="eyebrow">Extraction bench &middot; %s</p>' % esc(pdk),
           "<h1>%s PEX bench</h1>" % esc(pdk),
           '<p class="standfirst">%d dummy metal layouts with hand-computable parasitics, extracted by Magic and kpex '
           "2.5D and compared with the PDK deck and a FasterCap field solve. This page is generated from the committed "
           "expected values by <code>make pex-bench-report</code>. Do not edit it by hand.</p>" % n_layouts,
           '<dl class="runmeta">' + "".join("<div><dt>%s</dt><dd>%s</dd></div>" % (esc(k), esc(v)) for k, v in meta)
           + "</dl>", "</header>"]

    out += ["<section>", "<h2>Defects</h2>", '<hr class="h2rule">',
            '<p>The six extractor defects the bench found, rerun on this PDK by <code>make pex-bench-defects</code>. '
            'What each one is and how it was found is in the <a href="%sdefects.html">shared write-up</a>.</p>' % doc]
    if defects.get("defects"):
        out.append('<div class="tablewrap"><table><thead><tr><th class="wrap">Defect</th><th>Verdict</th><th>Case</th>'
                   '<th class="wrap">Evidence</th></tr></thead><tbody>')
        for d in defects["defects"]:
            out.append('<tr><td class="wrap"><a href="%sdefects.html#defect-%s">%s</a> %s</td>'
                       '<td><span class="chip %s">%s</span></td><td>%s</td><td class="wrap">%s</td></tr>' % (
                           doc, esc(d["id"][0]), esc(d["id"]), esc(d["title"]), CHIP.get(d["verdict"], "warn"),
                           esc(d["verdict"]), esc(d["case"]), esc(d["note"])))
        out.append("</tbody></table></div>")
    else:
        out.append("<p>No <code>expected/defects.json</code> yet. Run <code>make pex-bench-defects</code>, then "
                   "<code>make pex-bench-expected</code>.</p>")
    out.append("</section>")

    out += ["<section>", "<h2>Model against tools</h2>", '<hr class="h2rule">',
            "<p>Tables A to E hold the deck arithmetic against Magic, tables F to H the three models against the "
            "field solve. Deltas within 0.5 % are green, above 5 % amber, above 20 % red.</p>"]
    for letter in "ABCDEFGH":
        rows = [r for r in results if r["table"] == letter]
        if rows:
            out.append(table_html(letter, names[letter], rows, bench, fine, summary))
    out.append("</section>")

    out += ["<footer>", "<p>Regenerate with <code>make -C %s/pex_bench pex-bench-report</code> after "
            "<code>make pex-bench-expected</code>. Bench: <code>%s/pex_bench/</code>, generator: "
            "<code>scripts/make_pex_report.py</code>.</p>" % (esc(pdk), esc(pdk)), "</footer>", "</div>", "</body>",
            "</html>", ""]

    path = os.path.join(bench, "report", "pex_bench_report.html")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))
    print("[REPORT] wrote %s" % os.path.relpath(path, os.path.dirname(os.path.dirname(bench))))
    return [path, overview(os.path.dirname(os.path.dirname(bench)))]


def overview(repo):
    """doc/pex_bench/index.html: the defect verdicts of every bench side by side, from their defects.json."""
    order = ["ihp-sg13g2", "ihp-sg13cmos5l", "gf180mcuD", "sky130A"]   # the order of the root README
    benches = sorted((os.path.dirname(p) for p in glob.glob(os.path.join(repo, "*", "pex_bench", "Makefile"))),
                     key=lambda b: (order + [os.path.basename(os.path.dirname(b))]).index(os.path.basename(os.path.dirname(b))))
    data = [(os.path.basename(os.path.dirname(b)), load(os.path.join(b, "expected", "defects.json"), {})) for b in benches]
    rows = []
    for _, d in data:
        for x in d.get("defects", []):
            if x["id"] not in [r[0] for r in rows]:
                rows.append((x["id"], x["title"]))
    out = ["<!DOCTYPE html>", '<html lang="en">', "<head>", '<meta charset="utf-8">',
           '<meta name="viewport" content="width=device-width, initial-scale=1">', "<title>PEX Bench Overview</title>",
           '<link rel="preconnect" href="https://fonts.googleapis.com">',
           '<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>',
           '<link rel="stylesheet" href="%s">' % FONTS.replace("&", "&amp;"), '<link rel="stylesheet" href="report.css">',
           "</head>", "<body>", '<div class="page">', '<header class="mast">',
           '<p class="eyebrow">Extraction bench &middot; all PDKs</p>', "<h1>PEX bench overview</h1>",
           '<p class="standfirst">The verdict of every extractor defect on every PDK, as each bench last filed it in '
           "<code>expected/defects.json</code>. Generated by <code>make pex-bench-report</code> in any bench. "
           'Do not edit it by hand. The defects are explained in <a href="defects.html">the write-up</a>.</p>',
           '<dl class="runmeta">' + "".join("<div><dt>%s</dt><dd>Magic %s, kpex %s</dd></div>" % (
               esc(p), esc(d.get("magic", "?")), esc(d.get("kpex", "?"))) for p, d in data) + "</dl>", "</header>",
           "<section>", "<h2>Defects by PDK</h2>", '<hr class="h2rule">',
           '<div class="tablewrap"><table><thead><tr><th class="wrap">Defect</th>%s</tr></thead><tbody>' % "".join(
               '<th><a href="../../%s/pex_bench/report/pex_bench_report.html">%s</a></th>' % (esc(p), esc(p)) for p, _ in data)]
    for did, title in rows:
        cells = []
        for _, d in data:
            v = next((x["verdict"] for x in d.get("defects", []) if x["id"] == did), None)
            cells.append('<td><span class="chip %s">%s</span></td>' % (CHIP.get(v, "warn"), esc(v)) if v else "<td>&ndash;</td>")
        out.append('<tr><td class="wrap"><a href="defects.html#defect-%s">%s</a> %s</td>%s</tr>' % (
            esc(did[0]), esc(did), esc(title), "".join(cells)))
    out += ["</tbody></table></div>", "</section>", "<footer>",
            "<p>Per PDK, the numbers behind each verdict are on the bench report linked in the table head.</p>",
            "</footer>", "</div>", "</body>", "</html>", ""]
    path = os.path.join(repo, "doc", "pex_bench", "index.html")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out))
    print("[REPORT] wrote %s" % os.path.relpath(path, repo))
    return path


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
