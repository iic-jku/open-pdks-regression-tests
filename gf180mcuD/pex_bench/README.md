# PEX bench for the gf180mcuD Open-PDK

Metal-only dummy layouts whose parasitics can be computed by hand from the PDK extraction deck, extracted with Magic and with the kpex engines, compared term by term, and checked against expected values.
It is the test that says whether the parasitic extractors in IIC-OSIC-TOOLS implement the deck.

This is the [`ihp-sg13g2` bench](../../ihp-sg13g2/pex_bench/) ported to `gf180mcuD`. The geometry is unchanged, the layers and every coefficient are read from this PDK. See that directory's README for the investigation that built the bench. The six extractor defects it found are properties of the tools, not of the PDK, and this bench reruns them like the others (see [Report and defects](#report-and-defects)).

**Up to kpex 0.5.1, kpex 2.5D could not extract this PDK's top metal.** `klayout_pex_protobuf/gf180mcuD_tech.pb.json` declared the computed layer `metal5_con` with `"original_layer_name": "MetalTop"`, while every parasitics table in the same file names that layer `Metal5`. One wrong string, two consequences:

- Any cell whose fringe extraction touches the top metal crashed: `RuntimeError: KeyError: 'MetalTop' in EdgeNeighborhoodVisitor.on_edge`. That was `overlap_m4_m5` and `overlap_m1_m5`, which sat in `KPEX_KNOWN_FAILS`.
- `capsub_m5` did not crash but was silently wrong. The `substrates` table carried a stray `MetalTop` row whose coefficients are **`sky130A`'s** met5 values (6.32 aF/um^2 and 38.85 aF/um), so kpex returned 23.5703 fF where the deck gives 20.5722 fF, 14.6 % high. `expected/results.json` pinned that value, so the check would notice the day it changed.

kpex 0.5.2 fixed the tech file. Both overlap cells extract, `KPEX_KNOWN_FAILS` is empty, and `capsub_m5` now matches the deck. `expected/results.json` was re-blessed with kpex 0.6.3, and with kpex 0.12.0 and the first FasterCap references of this bench on 2026-12-01.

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

Five conductors, `m5` being the thick top metal. It is called `m5` and not `tm1` as in the two IHP benches because that is what this PDK calls it everywhere: `Metal5` in `libs.tech/klayout/tech/gf180mcu.map`, `allm5`/`metal5` in the Magic deck. There is no separate TopMetal layer and no skipped count, so the name is unambiguous. The pin purpose lives on datatype 10 here, not 2 as in the IHP PDKs.

| Bench name | Magic deck | drawn | pin | Rsheet [mOhm/sq] |
|---|---|---|---|---|
| `m1` | `allm1` / `metal1` | 34/0 | 34/10 | 90 |
| `m2` | `allm2` / `metal2` | 36/0 | 36/10 | 90 |
| `m3` | `allm3` / `metal3` | 42/0 | 42/10 | 90 |
| `m4` | `allm4` / `metal4` | 46/0 | 46/10 | 90 |
| `m5` | `allm5` / `metal5` | 81/0 | 81/10 | 40 |

Vias: `Via1` 35/0 m1-m2, `Via2` 38/0 m2-m3, `Via3` 40/0 m3-m4, `Via4` 41/0 m4-m5. All four are a fixed 0.26 x 0.26 um cut on 0.26 um minimum spacing (rules `V<n>.1` and `V<n>.2a` in `libs.tech/klayout/tech/drc/rule_decks/via.rb`) and all four carry 4500 mOhm per cut. There is one via family, so unlike the IHP benches there is no `vp_*` chain and no `gen_via3.py`. `Via5` appears in the shared gf180mcu layer map but has no metal above it in this metal option.

## What is compared

| Column | How it is produced | What it is |
|---|---|---|
| deck | by hand from `$PDKPATH/libs.tech/magic/gf180mcuD-extract.tech` (open_pdks 1.0.620, older trees keep it as the extract section of `gf180mcuD.tech`), variant `()` | the arithmetic the PDK specifies |
| Magic | `sak-pex.sh`, i.e. `make magic-pex` | Magic's implementation |
| kpex 2.5D | `kpex --2.5D` | a second implementation, reading its coefficients from the kpex tech protobuf |
| FasterCap | `kpex --fastercap` | a boundary-element field solve on the kpex process stack |

`make klayout-pex` runs the same kpex 2.5D engine through `sak-pex.sh --engine kpex`, so it gives the kpex 2.5D column of a single cell. The Magic engine of kpex (`kpex --magic`) is no further opinion: it drives Magic, and the coupling capacitors are bit-identical to `magic-pex`.

Where Magic and kpex 2.5D disagree, exactly one of them has a bug, and FasterCap arbitrates.

Since open_pdks 1.0.620 the extraction rules are in `libs.tech/magic/gf180mcuD-extract.tech`, before that they were part of the main tech file. The style opens at line 6 with `style ngspice variants (),(hrhc),(lrhc),(hrlc),(lrlc)`. The nominal resistances are the `variants ()` block at 63 and the nominal capacitances the one at 242. Every coefficient is repeated per corner, so a value taken from the wrong block is a plausible-looking wrong number. The hand-maintained tables in `scripts/analyse.py` and `scripts/compare_engines.py` are transcribed from those two blocks only.

## Structures

All in `layout/`, 50 cells, regenerated by `make layouts` from `scripts/gen_*.py`. Each isolates one term.

| Cells | Term | Geometry |
|---|---|---|
| `capsub_<layer>` | area and perimeter to substrate | a 50 x 50 um plate (A/P = 12.5) and a 0.5 x 50 um wire (A/P = 0.25), 60 um apart, so the two coefficients separate |
| `overlap_<lower>_<upper>` | plate-to-plate and edge fringe | a 10 x 10 um upper plate centred in a 30 x 30 um lower one, for the four adjacent pairs plus `m1_m3` and `m1_m5` |
| `sidewall_m1_s<spacing>` | lateral coupling | two 0.5 x 50 um Metal1 wires at 0.2, 0.4, 0.8, 1.6, 3.2 um |
| `res_<layer>` | sheet resistance | 1 um wide wire, ports 99 um apart (99 squares, Magic measures between labels) |
| `vc_*` | contact resistance | via chains with 1, 2, 3, 4, 8 cuts, legal spacing, wide landing metal |
| `res_long_m1`, `res_long3_m1`, `res_tee_m1`, `tee_asym_m1`, `cross_m1` | extresist gating and topology | a 1000 um wire, with and without a middle port, and branched nets with distinct arm lengths |
| `rc_pair_m1`, `rc_tee_pair_m1` | coupling on a resistive net | two wires that also branch |
| `gf180mcu_fd_sc_mcu7t5v0__inv_1`, `hier_test` | the `ext2spice hierarchy` defect | one standard cell, and the same cell with a 200 um Metal2 wire on its input |

The standard cell's input pin is called `I` here, not `A` as in the IHP libraries, and this library ships one GDS per library rather than one per cell. It draws no pin boxes on the Metal1 pin datatype, only labels, so `gen_hier.py` takes the landing metal from the drawn Metal1 shape the label falls inside.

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
- Read every coefficient from this PDK's own deck. Reusing another PDK's table minus a row is the one mistake that fails silently: the layer names line up, the numbers do not. The `MetalTop` row above was exactly that mistake, made in kpex's tech file.
- Keep via cuts inside the landing metal and on legal spacing. Cuts that fall off the metal make it look as though Magic is miscounting parallel vias when it is counting exactly what is there.
- Structures meant not to couple must be more than `sidehalo` (8 um here) apart. The bench uses 60 um.
- Text on the pin datatype (`34/10` for Metal1) becomes a port. The pin box is OR'ed into the metal, so keep it inside the drawn shape.
- kpex names the dummy nets `$2`, `$3` because there is no schematic to match against. `compare_engines.py` identifies them by magnitude, which only works because the bench shapes are deliberately very different in size.
- Never `pkill -f` a pattern that appears in your own command line. Use `pkill -x FasterCap`.
- `defects.py`, `read_kpex.py`, `check_results.py` and the four `try_*.sh` are the same file in every bench. Change one, copy it to all four, and `scripts/check_bench_copies.sh` in the repository root confirms it.
