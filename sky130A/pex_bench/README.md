# PEX bench for the sky130A Open-PDK

Metal-only dummy layouts whose parasitics can be computed by hand from the PDK extraction deck, extracted with Magic and with the kpex engines, compared term by term, and checked against expected values.
It is the test that says whether the parasitic extractors in IIC-OSIC-TOOLS implement the deck.

This is the [`ihp-sg13g2` bench](../../ihp-sg13g2/pex_bench/) ported to `sky130A`. The geometry is unchanged, the layers and every coefficient are read from this PDK. See that directory's README for the investigation that built the bench. The six extractor defects it found are properties of the tools, not of the PDK, and this bench reruns them like the others (see [Report and defects](#report-and-defects)).

Everything runs inside the IIC-OSIC-TOOLS container from this directory. `make help` lists the targets.

```sh
make pex-bench                  # Magic modes 1/2/3 on every layout, kpex 2.5D on the comparison cells, tables, check
make pex-bench FASTERCAP=1      # also field-solve the comparison cells (KPEX_AMAX=2 by default, hours)
make pex-bench-defects          # the six extractor defects on their smallest cases, with a verdict each
make pex-bench-report           # write report/pex_bench_report.html from expected/
make magic-pex CELL=cross_m1 EXT_MODE=3 MINDELAY=1      # any single cell, any setting
make klayout-pex CELL=sidewall_m1_s0p8                   # kpex 2.5D on a single cell
make layouts                    # regenerate layout/ from scripts/gen_*.py
make layouts-check              # assert the generators still reproduce layout/ byte for byte
```

The layouts are committed as well as generated. `make layouts-check` guards that pair: the generators write GDS with timestamps disabled, so a regeneration that changes nothing produces byte-identical files, and any real change to a generator shows up as a layout diff that has to be committed deliberately.

## Report and defects

`report/pex_bench_report.html` is written by `make pex-bench-report` from the committed `expected/` files only: tables A to H from `results.json`, the defect verdicts from `defects.json`, and the FasterCap settings from `fastercap/PROVENANCE.md`. A local run never leaks into it. `scripts/make_pex_report.py` in the repository root writes the page of every bench, so the four reports are alike, and it also rewrites [doc/pex_bench/index.html](../../doc/pex_bench/index.html), the defect verdicts of all four benches side by side.

`make pex-bench-defects` reruns the six extractor defects that the bench found on `ihp-sg13g2` in 2026-09, each on its smallest case, with `scripts/defects.py`. It prints the evidence and a verdict per defect, computed from the numbers, and writes `runs/defects.json` when every defect has a verdict, which `make pex-bench-expected` files next to `results.json` if it comes from the tools on the PATH. What each defect is, and when it was fixed, is written up once in [doc/pex_bench/defects.html](../../doc/pex_bench/defects.html). `scripts/try_dbl.sh`, `try_tee.sh`, `try_hier.sh` and `try_sw.sh` are the wider sweeps behind defects 1, 2, 4 and 5. They read the PDK from the shell, so run them after `source sak-pdk-script.sh <pdk>`, they stop on another PDK.

## The metal stack

Six conductors. This is the only one of the four PDKs whose stack starts below Metal1: `li1`, the local interconnect, is a conductor in its own right, with a sheet resistance two orders of magnitude above the metals (12.8 Ohm/square against 0.125 for met1). The bench covers it like any other layer, so `res_li1` comes out at 1.27 kOhm where the metals are single-digit ohms.

Names follow `libs.tech/klayout/tech/sky130A.map`, which calls the layers `li1` and `met1` to `met5`. The Magic deck calls the same layers `allli`/`locali` and `allm<n>`/`metal<n>`, so the bench's short names `li1` and `m1` to `m5` are unambiguous. This PDK stacks purposes in the datatype: 20 is the drawn shape, 16 the pin, 44 the via cut, 5 the label.

| Bench name | Magic deck | drawn | pin | Rsheet [mOhm/sq] |
|---|---|---|---|---|
| `li1` | `allli` / `locali` | 67/20 | 67/16 | 12800 |
| `m1` | `allm1` / `metal1` | 68/20 | 68/16 | 125 |
| `m2` | `allm2` / `metal2` | 69/20 | 69/16 | 125 |
| `m3` | `allm3` / `metal3` | 70/20 | 70/16 | 47 |
| `m4` | `allm4` / `metal4` | 71/20 | 71/16 | 47 |
| `m5` | `allm5` / `metal5` | 72/20 | 72/16 | 29 |

Five via levels, and the widest spread of cut sizes and resistances of any of the four PDKs:

| Level | deck name | cut | size | min spacing | mOhm/cut |
|---|---|---|---|---|---|
| li1-m1 | `mcon` | 67/44 | 0.17 | 0.19 | 9300 |
| m1-m2 | `m2c` | 68/44 | 0.15 | 0.17 | 4500 |
| m2-m3 | `m3c` | 69/44 | 0.20 | 0.20 | 3410 |
| m3-m4 | `via3` | 70/44 | 0.20 | 0.20 | 3410 |
| m4-m5 | `via4` | 71/44 | 0.80 | 0.80 | 380 |

There is one via family per level, so as in `gf180mcuD` there is no `vp_*` chain and no `gen_via3.py`. The via chains use a 16 um wide landing arm rather than the 12 um of the IHP benches, because `via4`'s eight 0.8 um cuts on 0.8 um spacing need 12 um of room.

Note that `cifinput` grows the via layers before forming the contact: `VIA3` by 60 nm per side and `VIA4` by 190 nm, so a drawn 0.8 um `via4` becomes 1.18 um inside Magic. Anything narrower than that will not form a contact even though the drawn cut looks legal.

## Table E and the via3 and via4 chains

Up to Magic 8.3.691, full-RC extraction emitted no resistor at all for `vc_m3_m4_*` and `vc_m4_m5_*`, at any `extresist` setting (swept over `MINDELAY` 0 and 1 and `THRESHOLD` 0, 1, 10 and 100 mOhm, always nothing), so table E covered li1-m1, m1-m2 and m2-m3 only. The deck was not the cause: the same structure with a narrow, resistive arm came out right, 8.0635 Ohm for one `via3` (1 um wide, 49.5 um per arm, deck 2 x 49.5 x 47 mOhm + 3410 mOhm = 8.063) and 2.26195 Ohm for one `via4` (2 um wide, deck 24.75 x 47 + 24.75 x 29 + 380 mOhm = 2.261). The defect was reported in [magic#568](https://github.com/RTimothyEdwards/magic/issues/568) and fixed in 8.3.692. Since then table E covers all five levels, `via4`'s 380 mOhm included, and every row matches the deck to 0.001 %.

Until then the mode 3 netlists of these ten chains also failed `scripts/check_pex_ports.py`, which `magic-pex` in `common.mk` runs after every extraction: without a resistor `l` and `u` shared one node, the netlist still declared both, and port `l` was connected to nothing. The ten steps were in `KNOWN_FAILS` in the Makefile up to that fix.

## What is compared

| Column | How it is produced | What it is |
|---|---|---|
| deck | by hand from `$PDKPATH/libs.tech/magic/sky130A-extract.tech`, variant `()` | the arithmetic the PDK specifies |
| Magic | `sak-pex.sh`, i.e. `make magic-pex` | Magic's implementation |
| kpex 2.5D | `kpex --2.5D` | a second implementation, reading its coefficients from the kpex tech protobuf |
| FasterCap | `kpex --fastercap` | a boundary-element field solve on the kpex process stack |

`make klayout-pex` runs the same kpex 2.5D engine through `sak-pex.sh --engine kpex`, so it gives the kpex 2.5D column of a single cell. The Magic engine of kpex (`kpex --magic`) is no further opinion: it drives Magic, and the coupling capacitors are bit-identical to `magic-pex`.

Where Magic and kpex 2.5D disagree, exactly one of them has a bug, and FasterCap arbitrates.

Since open_pdks 1.0.620 the extraction rules are in `libs.tech/magic/sky130A-extract.tech`, before that they were part of the main tech file. The style opens at line 6 with `style ngspice variants (),(orig),(si),(hrhc),(lrhc),(hrlc),(lrlc)`. The nominal resistances are the `variants (),(orig),(si)` block at 94 and the nominal capacitances the one at 264. Every coefficient is repeated per corner, so a value taken from the wrong block is a plausible-looking wrong number. The hand-maintained tables in `scripts/analyse.py` and `scripts/compare_engines.py` are transcribed from those two blocks only.

Unlike `ihp-sg13cmos5l` and `gf180mcuD`, this PDK's `klayout_pex_protobuf/sky130A_tech.pb.json` is consistent with its deck: every `sidewalls` and `substrates` value matches, and the computed-layer names resolve to layers the parasitics tables know.

## Structures

All in `layout/`, 58 cells, regenerated by `make layouts` from `scripts/gen_*.py`. Each isolates one term.

| Cells | Term | Geometry |
|---|---|---|
| `capsub_<layer>` | area and perimeter to substrate | a 50 x 50 um plate (A/P = 12.5) and a 0.5 x 50 um wire (A/P = 0.25), 60 um apart, so the two coefficients separate |
| `overlap_<lower>_<upper>` | plate-to-plate and edge fringe | a 10 x 10 um upper plate centred in a 30 x 30 um lower one, for the five adjacent pairs plus `m1_m3` and `m1_m5` |
| `sidewall_m1_s<spacing>` | lateral coupling | two 0.5 x 50 um met1 wires at 0.2, 0.4, 0.8, 1.6, 3.2 um |
| `res_<layer>` | sheet resistance | 1 um wide wire, ports 99 um apart (99 squares, Magic measures between labels) |
| `vc_*` | contact resistance | via chains with 1, 2, 3, 4, 8 cuts, legal spacing, wide landing metal |
| `res_long_m1`, `res_long3_m1`, `res_tee_m1`, `tee_asym_m1`, `cross_m1` | extresist gating and topology | a 1000 um wire, with and without a middle port, and branched nets with distinct arm lengths |
| `rc_pair_m1`, `rc_tee_pair_m1` | coupling on a resistive net | two wires that also branch |
| `sky130_fd_sc_hd__inv_1`, `hier_test` | the `ext2spice hierarchy` defect | one standard cell, and the same cell with a 200 um met2 wire on its input |

Reaching that wire takes two cuts here, not one as in the other PDKs: the standard cell's pins are on `li1` and `met1` is already occupied by the power rails, so `gen_hier.py` builds `li1 -> mcon -> met1 pad -> via -> met2`. The pin is labelled `A` on the li1 label purpose 67/5, while the pin box that positions the cut is on 67/16 and is exactly one `mcon` wide.

The geometry was carried over from `ihp-sg13g2` unchanged and is not DRC clean for this PDK. That was a deliberate call: the bench measures extractor arithmetic on known shapes, and identical shapes across PDKs are what make the columns comparable. Fitting the shapes to this PDK's rules would move every hand-computed number.

## Outputs and the check

- `netlist/pex/<cell>_magic_pex_<mode>.spice`, `netlist/pex/kpex/2.5D/<cell>/`, `netlist/pex/kpex/fastercap/<cell>_a<amax>/` are the run outputs (ignored by git).
- `scripts/analyse.py` prints tables A to E (deck against Magic), `scripts/compare_engines.py` tables F to I (all engines against the field solve). Both write their values to JSON.
- `scripts/check_results.py` compares that JSON with `expected/results.json`: deck, Magic and kpex 2.5D values to 0.05 %, FasterCap to 5 % (the triangulation is rebuilt every run, so points scatter). FasterCap values are optional in the check, so the bench passes without a field solve.
- `make pex-bench` then reruns the defect checks (`pex-bench-defects-check`) and fails when a verdict differs from `expected/defects.json`. CI also runs `pex-bench-report-check`, which fails when `report/` or `doc/pex_bench/index.html` differ from what `expected/` gives.
- The exit code of `check_results.py` says what drifted, so a CI test can triage without reading the log: `0` clean, `1` a deck value moved (the hand-maintained tables were edited), `2` only tool values moved, `3` the run is incomplete or the fresh file is missing or broken, `4` usage error or the expected file is missing.
- `expected/RESULTS.txt` is the full table set as it stood when the expected values were written.

`make pex-bench-expected` overwrites `expected/results.json` with a fresh run, and `expected/defects.json` after `make pex-bench-defects`. Do that after a deliberate change (a new tool version that fixes a defect), never to make a failing check pass.

## FasterCap references

`expected/fastercap/` holds the matrices that `scripts/make_fastercap_expected.sh` in the repository root solved for this bench, with a `PROVENANCE.md` that records the tool versions, the date, the triangulation and tolerance, and the cells that did not converge. `compare_engines.py` takes per cell the finest filed solve, so the FasterCap column needs no field solve on every run, and `read_kpex.py <dir>` reads one of them. What is in those files, how the numbers come about and how to choose `--delaunay-amax` and `--tolerance` is written up once in [doc/pex_bench/fastercap.md](../../doc/pex_bench/fastercap.md).

## Notes for anyone extending this

- Magic measures resistance between the label positions, not the wire ends. A 100 um wire with ports 0.5 um in from each end is 99 squares.
- Read every coefficient from this PDK's own deck. Reusing another PDK's table minus a row is the one mistake that fails silently: the layer names line up, the numbers do not.
- Keep via cuts inside the landing metal and on legal spacing, and remember the `cifinput` growth above when sizing the metal around a cut.
- Structures meant not to couple must be more than `sidehalo` (8 um here) apart. The bench uses 60 um.
- Text on the pin datatype (`68/16` for met1) becomes a port. The pin box is OR'ed into the metal, so keep it inside the drawn shape.
- kpex names the dummy nets `$2`, `$3` because there is no schematic to match against. `compare_engines.py` identifies them by magnitude, which only works because the bench shapes are deliberately very different in size.
- Never `pkill -f` a pattern that appears in your own command line. Use `pkill -x FasterCap`.
- `defects.py`, `read_kpex.py`, `check_results.py` and the four `try_*.sh` are the same file in every bench. Change one, copy it to all four, and `scripts/check_bench_copies.sh` in the repository root confirms it.
