# DRC / LVS / PEX Regression Tests for the gf180mcuD Open-PDK

[![Regression gf180mcuD](https://github.com/iic-jku/open-pdks-regression-tests/actions/workflows/regression-gf180mcuD.yml/badge.svg?branch=main)](https://github.com/iic-jku/open-pdks-regression-tests/actions/workflows/regression-gf180mcuD.yml)

This Makefile-driven directory runs standalone DRC, LVS, and PEX regression tests on individual cells of the `gf180mcuD` Open-PDK, with KLayout, Magic + Netgen, gdscheck and kpex. Every target lives in [../common.mk](../common.mk), shared with the other PDK directories. The [Makefile](Makefile) only selects the PDK and lists the known failures. The IIC-OSIC-TOOLS run it with every nightly build and before every release, as [test 47](https://github.com/iic-jku/IIC-OSIC-TOOLS/blob/next_release/_tests/47/test_drc_lvs_pex_gf180mcud.sh). The [regression-gf180mcuD.yml](../.github/workflows/regression-gf180mcuD.yml) workflow of this repository runs the regression and the PEX bench on every change of `main` on the IIC-OSIC-TOOLS nightly image.

Things in this PDK that are easy to get wrong when drawing these devices are collected in [FINDINGS.md](FINDINGS.md), the causes of the known failures in [KNOWN_ISSUES.md](KNOWN_ISSUES.md), and the cells broken on purpose in [EXPECTED_FAILS.md](EXPECTED_FAILS.md).

## Show Available Targets

The default Make target is `help`, so running `make` prints usage and all available targets with short descriptions.

```sh
make
make help
```

## PDK Guard

Every target except `help`, `clean` and `clean-all` needs the `gf180mcuD` PDK, which the [Makefile](Makefile) names in `REQUIRED_PDK`. A wrong `$PDK` silently mixes technologies: DRC and LVS run against the wrong rule decks, Magic reads the wrong `magicrc`, and the results look valid. The chip templates abort in that case. This repository holds four PDK folders, so [../common.mk](../common.mk) switches the PDK itself instead. When make parses the [Makefile](Makefile) and `$PDK` differs from `REQUIRED_PDK`, it runs `sak-pdk-script.sh gf180mcuD`, imports the variables that call prints (`PDK`, `PDKPATH`, `STD_CELL_LIBRARY`, `KLAYOUT_PATH`, ...) and exports them to every recipe, which the line `[PDK] switched to gf180mcuD` reports once per run. The switch reaches the recipes of make only, the shell keeps its PDK. `PDK_ROOT` has to be set, as it is in the IIC-OSIC-TOOLS container. A PDK that `sak-pdk` does not offer is a warning in `make help` and an error in every target that starts a tool, which names the PDKs it found.

## Open the Design Files

Opens a file browser for this folder with `sak-open.py` from the IIC-OSIC-TOOLS, one button per design file, grouped by directory. It needs the desktop of the container, and the tools it starts inherit the PDK of the guard above:

```sh
make open
make open OPEN_ARGS=--all     # also the generated netlists and reports
```

## Design Rule Check (DRC)

Runs DRC on the GDS layout in `layout/`. All three flows use `sak-drc.py` and write their reports into per-cell run folders: `verification/drc/<CELL>.magic.drc/` (Magic), `verification/drc/<CELL>.klayout.drc/` (KLayout, `.lyrdb`) and `verification/drc/<CELL>.gdscheck.drc/` (gdscheck, `.lyrdb`). The run folders are wiped at the start of each run, so they always reflect the latest run only.

KLayout DRC runs the PDK's `gf180mcu.drc` deck directly, with the metal stack preset of variant D. The `DRC_LEVEL` parameter selects which rule groups it runs, and which gdscheck suite (`sak-drc.py --level`). It is ignored by `magic-drc`, since Magic has no selectable rule decks and always runs the full rule set compiled into the PDK's Magic tech file:

| Rule groups | `precheck` | `macro` _(default)_ | `regular` |
| --- | :---: | :---: | :---: |
| All device and layer rules | ✓ | ✓ | ✓ |
| Off-grid | – | ✓ | ✓ |
| Density | – | – | ✓ |
| Antenna | – | – | ✓ |

The `DRC_JOBS` parameter (`sak-drc.py --jobs`) sets the threads of one run. KLayout runs as one process with that many threads, by default 4 or the CPU count if lower, and gdscheck as one process on every CPU the container may use. On cells this small, more threads change nothing.

**KLayout DRC** runs a KLayout DRC at the selected `DRC_LEVEL`:

```sh
make klayout-drc
make klayout-drc CELL=gf180_nfet_03v3_tap
make klayout-drc CELL=gf180_nfet_03v3_tap DRC_LEVEL=regular
```

**Magic DRC** runs Magic's full DRC on the layout (`sak-drc.py --engine magic`), hierarchically and without flattening any cell:

```sh
make magic-drc
make magic-drc CELL=gf180_nfet_03v3_tap
```

**gdscheck DRC** runs the standalone [gdscheck](https://github.com/aesc-silicon/gdscheck) engine (`sak-drc.py --engine gdscheck`) at the selected `DRC_LEVEL`, `GDSCHECK_SUITE` or `GDSCHECK_DECKS`. The levels map onto its built-in suites: `precheck` and `macro` run `core` (all geometric rules without density and antenna, gf180mcu has no precheck suite) and `regular` runs `main` (all rules). The `GDSCHECK_SUITE` parameter (`sak-drc.py --suite`) replaces this mapping and also reaches `density`, `antenna` and `recommended`. The `GDSCHECK_DECKS` parameter (`sak-drc.py --decks`) runs single rule decks instead, comma-separated, and `gdscheck list-decks --process gf180mcuD` lists them:

```sh
make gdscheck-drc
make gdscheck-drc CELL=gf180_nfet_03v3_tap
make gdscheck-drc CELL=gf180_nfet_03v3_tap GDSCHECK_SUITE=recommended
```

Magic DRC and the KLayout deck disagree in both directions. Magic reports errors on cells the KLayout deck passes, and misses errors the deck catches, such as `NAT.6` and `MIMTM.10` away from the top plate of a MIM capacitor. Both are listed in [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

## Export Schematic Netlist for LVS

Exports the schematic netlist for LVS from Xschem and places it in `netlist/schematic/`.

The `EV_PRECISION` parameter sets the number of significant digits used by Xschem's `ev` function when calculating device properties (default: 5). Increase this to avoid LVS mismatches caused by floating-point rounding differences between Xschem and KLayout (see [xschem#465](https://github.com/StefanSchippers/xschem/issues/465)).

KLayout uses CDL netlists, while Magic uses SPICE netlists. Accordingly, `klayout-lvs-netlist` uses the Xschem commands `set spiceprefix 1`, `set lvs_netlist 1`, `set top_is_subckt 1`, and `set lvs_ignore 1`, while `magic-lvs-netlist` uses `set spiceprefix 1`, `set lvs_netlist 0`, `set top_is_subckt 1`, and `set lvs_ignore 1`.

The `gf180mcu_fd_pr` symbols of capacitors, resistors and bipolar transistors have no `lvs_format`, so their CDL lines are subcircuit calls the KLayout deck cannot read. Every such instance here sets `lvs_format` itself, see [FINDINGS.md](FINDINGS.md) ("Passive symbols and the KLayout deck"). `gf180_cap_nmos_03v3_nofmt` is the one cell without it.

```sh
make klayout-lvs-netlist
make klayout-lvs-netlist CELL=gf180_nfet_03v3_tap
make magic-lvs-netlist
make magic-lvs-netlist CELL=gf180_nfet_03v3_tap
```

## Layout Versus Schematic (LVS)

Exports the schematic netlist from Xschem, then runs LVS. Compares the GDS layout in `layout/` against the schematic netlist in `netlist/schematic/`. Both flows use `sak-lvs.py` and write their reports into per-cell run folders: `verification/lvs/<CELL>.magic.lvs/` (Magic + Netgen) and `verification/lvs/<CELL>.klayout.lvs/` (KLayout, `.lvsdb`). The run folders are wiped at the start of each run, so they always reflect the latest run only. The extracted layout netlist is moved to `netlist/layout/`.

**KLayout LVS** uses `sak-lvs.py` (`--engine klayout`), which runs the PDK's `gf180mcu.lvs` deck directly rather than its `run_lvs.py` wrapper, with the variant D stack, `check_ports=false` and the deck's other defaults. Since [iic-jku/IIC-OSIC-TOOLS#491](https://github.com/iic-jku/IIC-OSIC-TOOLS/pull/491) it also sets `combine=true`, which folds parallel devices into one in both netlists, and `top_lvl_pins=true`, which keeps every labelled net a pin, so that `combine` does not fold series devices across a labelled net. A layout with `nf` fingers then matches a schematic device with `nf` set. With the `sak-lvs` of an older image `combine` is off, and `gf180_nfet_03v3_nf4` and `gf180_pfet_03v3_nf3` fail. It writes the extracted netlist as `<CELL>.cir`, not `<CELL>_extracted.cir` as for the IHP PDKs, which is what `KLAYOUT_EXT_CIR` in the [Makefile](Makefile) is for.

```sh
make klayout-lvs
make klayout-lvs CELL=gf180_nfet_03v3_tap
```

**Magic + Netgen LVS** uses `sak-lvs.py` (`--engine magic`, the default), which extracts the layout netlist with Magic and compares it against the schematic netlist with Netgen, using the Netgen setup from the gf180mcu Open-PDK:

```sh
make magic-lvs
make magic-lvs CELL=gf180_nfet_03v3_tap
```

## Parasitic Extraction (PEX)

Runs parasitic extraction on the GDS layout in `layout/`. The extracted SPICE netlist is written to `netlist/pex/`.

The extracted SPICE filenames include the selected extraction mode:
- `klayout-pex` writes `netlist/pex/<CELL>_klayout_pex_<EXT_MODE>.spice`
- `magic-pex` writes `netlist/pex/<CELL>_magic_pex_<EXT_MODE>.spice`

The `EXT_MODE` parameter selects the extraction mode:
- `1` = C-decoupled (default)
- `2` = C-coupled
- `3` = full-RC

> [!NOTE]
> For `klayout-pex`, `EXT_MODE=1` (C-decoupled) runs kpex in its mode `C`, which replaces each coupling capacitance by its full value from both nets to the substrate.

The `.subckt` name in the extracted SPICE file is `<CELL>_pex`: both targets set it via the `sak-pex.py` option `--name <CELL>_pex`.

After every extraction, `scripts/check_pex_ports.py` checks that each port of the netlist is connected to at least one element, and that a port which full-RC extraction splits into resistance fragments reaches one of them. It also fails a netlist in which a port reaches no device while nothing drives a device terminal on an internal net, the sign that the extraction lost a connection. A lost net that different terminals share, like the output of an inverter, looks like any internal net and is not found. `PEX_OPEN_PORTS` (empty here) exempts a port that the layout leaves open on purpose. A netlist with a dangling port fails the target, since anything wired to that pin in a simulation would float. After a full-RC extraction (`EXT_MODE=3`), `scripts/check_pex_modes.py` compares the netlist with the C-coupled netlist of the same cell (`EXT_MODE=2`, which `make regression` extracts first): every device terminal has to reach the same ports, and no two ports that are separate nets in the C-coupled netlist may be joined through resistors. A port of several shorted pins, which kpex names `D|S` in its C-decoupled and C-coupled netlists and keeps as the pins D and S in the full-RC one, counts as both pins. It catches a short between pins, or a device terminal cut off from its pin, that the port check passes because other elements keep the pin connected. Without a C-coupled netlist, or with one older than the layout, it says so and does not compare. The extracted values themselves are checked by the PEX bench.

**KLayout PEX** uses `sak-pex.py --engine kpex`, which extracts with the 2.5D engine of `kpex`. `KPEX_REDUCE` (the full-RC reduction, default `ticer`), `PEX_SUB_NET` (the net the substrate port `SUB` is tied to, empty by default to keep the port) and `KPEX_UNMAPPED_CELLS` (empty here) work as described in [../ihp-sg13g2/README.md](../ihp-sg13g2/README.md), and as there the target passes no schematic to kpex. Up to kpex 0.5.1 the 2.5D engine could not extract the top metal of this PDK, see [pex_bench/README.md](pex_bench/README.md):

```sh
make klayout-pex
make klayout-pex CELL=gf180_nfet_03v3_tap
make klayout-pex CELL=gf180_nfet_03v3_tap EXT_MODE=3
```

**Magic PEX** uses `sak-pex.py`, which extracts the parasitics with Magic (C-decoupled, C-coupled, or full-RC). The capacitance threshold `CTHRESH` and, for full-RC extraction (`EXT_MODE=3`), the `extresist` parameters `THRESHOLD`, `MINRES` and `MINDELAY` apply as described in [../ihp-sg13g2/README.md](../ihp-sg13g2/README.md):

```sh
make magic-pex
make magic-pex CELL=gf180_nfet_03v3_tap
make magic-pex CELL=gf180_nfet_03v3_tap EXT_MODE=3
```

## Verify a Cell

Runs DRC, LVS and PEX of one cell in sequence with KLayout (`klayout-drc`, `klayout-lvs`, `klayout-pex`) or with Magic (`magic-drc`, `magic-lvs`, `magic-pex`), each step only if the one before it passed. `make regression` runs every step instead and judges the outcome against the lists, and `gdscheck-drc` runs on its own:

```sh
make klayout-verify CELL=gf180_nfet_03v3_tap
make magic-verify CELL=gf180_nfet_03v3_tap
```

## PEX Bench

[pex_bench/](pex_bench/) is a second, independent PEX test: 50 metal-only dummy layouts whose parasitics follow from the PDK extraction deck by hand (a 50 x 50 um plate, a 0.5 x 50 um wire, a plate over a plate, two wires at swept spacing, a wire with two ports, via chains, a tee and a cross). Each one is extracted with Magic in all three modes and with the kpex 2.5D engine, the numbers are compared with the deck arithmetic and with a FasterCap field solve, and the result is checked against `pex_bench/expected/results.json`.

```sh
make pex-bench                      # Magic modes 1/2/3 and kpex 2.5D, compare, check against expected (a few minutes)
make pex-bench FASTERCAP=1          # additionally field-solve the comparison cells (hours, a job for a compute host)
make pex-bench-defects              # rerun the six extractor defects on their smallest cases, with a verdict each
make -C pex_bench pex-bench-report  # write pex_bench/report/pex_bench_report.html from the expected values
make -C pex_bench help              # the finer-grained targets
```

[pex_bench/report/pex_bench_report.html](pex_bench/report/pex_bench_report.html) shows this bench's tables and its verdict on each of the six extractor defects, generated from the expected values. The defects themselves are written up once for all PDKs in [doc/pex_bench/defects.html](../doc/pex_bench/defects.html), [doc/pex_bench/index.html](../doc/pex_bench/index.html) has the verdicts of all four benches side by side, and [pex_bench/README.md](pex_bench/README.md) the details of this bench.

It is the `ihp-sg13g2` bench ported to this PDK, with the same geometry.

## Regression

The `regression` target is this repository's end-to-end smoke test for the [IIC-OSIC-TOOLS](https://github.com/iic-jku/IIC-OSIC-TOOLS) environment. It runs the full DRC / LVS / PEX toolchain over **every** cell in `layout/`, so a single command exercises the KLayout, Magic + Netgen, gdscheck and kpex flows across all supported devices.

```sh
make regression
```

The target auto-discovers every cell from the `.gds` files in `layout/`, then runs the steps listed in `REGRESSION_STEPS` on each cell and records which ones fail. The default steps are:

- `klayout-drc`
- `klayout-lvs`
- `magic-drc`
- `magic-lvs`
- `gdscheck-drc`
- `magic-pex1` (C-decoupled)
- `magic-pex2` (C-coupled)
- `magic-pex3` (full-RC)
- `klayout-pex1` (C-decoupled)
- `klayout-pex2` (C-coupled)
- `klayout-pex3` (full-RC)

`REGRESSION_STEPS` picks the steps, and `LAYOUT_CELLS` restricts the run to some cells:

```sh
make regression LAYOUT_CELLS="gf180_nwell gf180_rm2" REGRESSION_STEPS="klayout-lvs magic-lvs klayout-pex2"
```

`STEPS` runs only the default steps that match, `%` matches any text. Both LVS steps:

```sh
make regression STEPS=%-lvs
```

A run restricted by `LAYOUT_CELLS`, `STEPS` or `REGRESSION_STEPS` prints a `Partial run:` line with the cells and steps it covers, at the start and again in the summary. `SAK_DRC=<path>`, `SAK_LVS=<path>` and `SAK_PEX=<path>` run the `sak-drc.py`, `sak-lvs.py` or `sak-pex.py` of another SAK folder in every step, for example of an open IIC-OSIC-TOOLS pull request. The script needs the rest of its folder.

Each cell prints a `PASSED` or `FAILED` line, or one line per listed outcome (see below), and the run ends with a summary. The last summary line lists every cell with the steps that failed it, for example:

```
[REGRESSION] PASSED: gf180_nfet_03v3_tap
...
[REGRESSION] KNOWN FAIL (tool bug, ignored): gf180_nwell (magic-lvs)
...
========================================
[REGRESSION] SUMMARY: KNOWN FAIL cells (tool bug, ignored): gf180_nwell(magic-lvs)
[REGRESSION] SUMMARY: No unexpected failures
========================================
```

`make regression` exits with a non-zero status when a step fails that is not listed, or a listed step does not end the way its list says, so it can be used directly as a CI gate.

The following tools and flows are checked:

| Tool / flow | Where it is exercised |
| --- | --- |
| KLayout DRC (`sak-drc.py --engine klayout`) | `klayout-drc` |
| KLayout LVS (`sak-lvs.py --engine klayout`) | `klayout-lvs` |
| Magic DRC (`sak-drc.py --engine magic`) | `magic-drc` |
| Magic extract + Netgen LVS (`sak-lvs.py`) | `magic-lvs` |
| gdscheck DRC (`sak-drc.py --engine gdscheck`) | `gdscheck-drc` |
| Magic PEX (`sak-pex.py`, C-decoupled / C-coupled / full-RC), then the port check (`scripts/check_pex_ports.py`, for full-RC also `scripts/check_pex_modes.py`) | `magic-pex1` / `magic-pex2` / `magic-pex3` |
| KLayout PEX (`sak-pex.py --engine kpex`, the kpex 2.5D engine, C-decoupled / C-coupled / full-RC), then the same checks | `klayout-pex1` / `klayout-pex2` / `klayout-pex3` |

### Known failures

`KNOWN_FAILS` in this directory's `Makefile` lists the steps that should pass but fail because of a tool or PDK bug, one entry per `<cell>:<step>`, or `<cell>` for every step of that cell. Why each entry is there is written up in [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

- A listed step that fails is reported as `KNOWN FAIL (tool bug, ignored)` and does not fail the regression.
- A listed step that passes is reported as `UNEXPECTED PASS` and **does** fail the regression, so an entry cannot outlive the bug it stands for. Remove the entry, and its section in `KNOWN_ISSUES.md`, once that happens.
- Any other failing step fails the regression.

Some cells exist to show a tool defect and would be wrong the other way round: `gf180_nfet_03v3_tap_nostrap`, `gf180_nfet_03v3_tap_poly2pin`, `gf180_cap_nmos_03v3_nofmt`, `gf180_nfet_03v3_mintap` and `gf180_nfet_03v3_ring_cogap` are drawn so that one flow must fail until it is fixed.

### Expected failures

A cell can be broken on purpose, to check that a tool still catches the mistake. `EXPECTED_FAILS` lists the DRC and LVS steps that have to catch such a cell, one entry per `<cell>:<step>`, or `<cell>` for every DRC and LVS step of that cell. PEX steps cannot be listed, they check that the extraction gives a usable netlist, not the cell. What is broken in each cell is written up in [EXPECTED_FAILS.md](EXPECTED_FAILS.md).

- A listed step that fails with a finding (DRC violations, layout and schematic do not match) is reported as `EXPECTED FAIL (broken on purpose, caught)` and does not fail the regression.
- A listed step that passes is reported as `FALSE PASS` and fails the regression: the tool missed the deliberate error.
- A listed step that fails without a finding is reported as `BROKEN` and fails the regression. The check did not run to the end, for example because the schematic could not be netlisted, so it says nothing about the cell. The regression tells the two apart by the exit code of `sak-drc.py` or `sak-lvs.py`, which every DRC and LVS target writes to `verification/drc/<cell>.<step>.rc` or `verification/lvs/<cell>.<step>.rc`.

### Known false passes

When a tool misses the error in a cell that is broken on purpose because of a bug, that step goes into `KNOWN_FALSE_PASSES` instead, and the bug gets a section in [KNOWN_ISSUES.md](KNOWN_ISSUES.md).

- A listed step that passes is reported as `KNOWN FALSE PASS (tool bug, ignored)` and does not fail the regression.
- A listed step that fails with a finding is reported as `UNEXPECTED FAIL` and fails the regression: the tool catches the error now, move the entry to `EXPECTED_FAILS`. For a whole-cell entry this happens once every DRC and LVS step of the cell catches it. Until then, a step that catches it is reported as `EXPECTED FAIL`.
- A listed step that fails without a finding is reported as `BROKEN`, as above.

A step can be covered by one of the three lists only. The regression stops before running anything when a step is listed twice, or when a PEX step is listed under `EXPECTED_FAILS` or `KNOWN_FALSE_PASSES`.

## Clean

`make clean` deletes everything the targets generate: `netlist/` (schematic, layout and PEX netlists), `verification/drc/` and `verification/lvs/` (the DRC and LVS reports and the `.rc` exit code files of the regression) and `schematic/xschem/simulations/` (netlists written by the Xschem GUI). The cells in `layout/` and `schematic/xschem/` stay untouched, and so does `pex_bench/`. `make clean-all` runs `clean` here and then `pex-bench-clean` in `pex_bench/`, which deletes the bench outputs (`pex_bench/netlist/pex/` and `pex_bench/runs/`):

```sh
make clean        # this folder only
make clean-all    # this folder and pex_bench/
```

## Supported Cells / Files

Each cell has a matching layout (`layout/<cell>.gds`) and schematic (`schematic/xschem/<cell>.sch`), both with the same name as the layout top cell. Pass a name via `CELL=<cellname>` to run a single target on one cell, or a list via `LAYOUT_CELLS="<cell> <cell> ..."` to restrict `make regression` to those cells. The status is the one on the IIC-OSIC-TOOLS nightly image, and `KNOWN_FAILS` in the `Makefile` is the reference.

The layouts are built from the `gf180mcu` KLayout PCells of the PDK, the BJTs from its fixed layouts. Where a PCell draws something that breaks a rule of the GF180MCU design manual, the cell repairs it and [FINDINGS.md](FINDINGS.md) says what and why. Where a layout follows the rules and a tool still fails on it, the cell is left as drawn and the step is a `KNOWN_FAILS` entry. MOS cells come as `_tap` (the PCell's butted bulk tie plus a Metal1 strap, bulk on the source, pins D/S/G), `_ring` (the device without bulk option inside a drawn guard ring, pins D/S/G/B), and `_nf<n>` (the PCell with `n` fingers and its butted bulk tie, sources and gates strapped in Metal1, drains in Metal2, bulk on the source, pins D/S/G).

**MOS transistors**

- `gf180_nfet_03v3_tap`, `gf180_nfet_03v3_ring` (PASS)
- `gf180_nfet_05v0_tap`, `gf180_nfet_05v0_ring` (PASS)
- `gf180_nfet_06v0_tap`, `gf180_nfet_06v0_ring` (PASS)
- `gf180_nfet_06v0_nvt_tap`, `gf180_nfet_06v0_nvt_ring` (PASS): native 6 V NMOS
- `gf180_pfet_03v3_tap`, `gf180_pfet_03v3_ring` (PASS)
- `gf180_pfet_05v0_tap`, `gf180_pfet_05v0_ring` (PASS)
- `gf180_pfet_06v0_tap`, `gf180_pfet_06v0_ring` (PASS)
- `gf180_nfet_03v3_nf4`, `gf180_pfet_03v3_nf3` (PASS with the `sak-lvs.py` of [iic-jku/IIC-OSIC-TOOLS#491](https://github.com/iic-jku/IIC-OSIC-TOOLS/pull/491)): 4 and 3 fingers
- `gf180_nfet_03v3_tap_nostrap` (KNOWN FAIL: KLayout LVS, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): butted bulk tie without the Metal1 strap
- `gf180_nfet_03v3_tap_poly2pin` (KNOWN FAIL: Magic + Netgen LVS, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): gate pin on Poly2_Label instead of Metal1
- `gf180_nfet_03v3_mintap` (KNOWN FAIL: Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): one tap as small as the rules allow instead of the guard ring
- `gf180_nfet_03v3_ring_cogap` (KNOWN FAIL: Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): guard ring contacts 0.29 um apart at the corners
- `gf180_nfet_06v0_nvt_ring_nat` (broken on purpose, EXPECTED FAIL: KLayout DRC, gdscheck DRC, KNOWN FALSE PASS: Magic DRC, see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)): NAT over the guard ring (NAT.6)

**Deep Nwell**

- `gf180_dnwell_nmos` (KNOWN FAIL: Magic DRC, Magic full-RC PEX, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): NMOS in LVPWELL inside DNWELL, pins D/S/G/VDD/VSS
- `gf180_dnwell_inv` (KNOWN FAIL: Magic DRC, Magic full-RC PEX, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): PMOS and NMOS in one DNWELL

**Capacitors**

- `gf180_cap_mim_2f0fF` (PASS)
- `gf180_cap_mim_2f0fF_via3` (broken on purpose, EXPECTED FAIL: gdscheck DRC, KNOWN FALSE PASS: KLayout DRC, Magic DRC, see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)): bottom plate connected through Via3 (MIMTM.10)
- `gf180_cap_nmos_03v3`, `gf180_cap_nmos_06v0` (KNOWN FAIL: Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_cap_pmos_03v3`, `gf180_cap_pmos_06v0` (KNOWN FAIL: Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_cap_nmos_03v3_b`, `gf180_cap_nmos_06v0_b` (PASS)
- `gf180_cap_pmos_03v3_b`, `gf180_cap_pmos_06v0_b` (KNOWN FAIL: Magic + Netgen LVS, Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_cap_nmos_03v3_nofmt` (KNOWN FAIL: KLayout LVS, Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): without the `lvs_format` work-around

**Resistors**

- `gf180_nplus_u`, `gf180_pplus_u` (PASS)
- `gf180_nplus_s`, `gf180_pplus_s` (KNOWN FAIL: Magic + Netgen LVS, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_nwell` (KNOWN FAIL: Magic + Netgen LVS, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_npolyf_u`, `gf180_npolyf_s`, `gf180_ppolyf_u`, `gf180_ppolyf_s` (KNOWN FAIL: Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_ppolyf_u_1k`, `gf180_ppolyf_u_1k_6p0` (KNOWN FAIL: Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_rm1`, `gf180_rm2`, `gf180_rm3` (PASS)

**Inductor and balun with metal resistors**

The layouts come from [../scripts/gen_lvsres_cells.py](../scripts/gen_lvsres_cells.py), the generator of the `sg13_*_lvsres` cells of ihp-sg13g2. A metal resistor on each lead (`tm11k` on Metal5, `rm4` on Metal4) breaks the coil net, so that LVS can tell its pins apart.

- `gf180_ind_mres` (PASS): two-turn Metal5 spiral with a Metal4 underpass, a metal resistor on each lead. KLayout PEX needs kpex 0.16.3 or later
- `gf180_ind_mres_short` (broken on purpose, EXPECTED FAIL: KLayout LVS, Magic + Netgen LVS, see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)): no metal resistors, LA and LB shorted through the coil
- `gf180_ind_mres_swap` (broken on purpose, EXPECTED FAIL: Magic + Netgen LVS, KNOWN FALSE PASS: KLayout LVS, see [EXPECTED_FAILS.md](EXPECTED_FAILS.md) and [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): LA and LB labels swapped
- `gf180_balun_mres` (PASS): stacked transformer, Metal5 primary, Metal4 secondary with centre tap
- `gf180_balun_mres_swap` (broken on purpose, EXPECTED FAIL: Magic + Netgen LVS, KNOWN FALSE PASS: KLayout LVS, see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)): S1 and CT labels swapped

**Diodes**

- `gf180_diode_nd2ps_03v3`, `gf180_diode_nd2ps_06v0`, `gf180_diode_pd2nw_03v3`, `gf180_diode_pd2nw_06v0` (schematic with the PCell parameters, smaller than the drawn diode: EXPECTED FAIL: Magic + Netgen LVS, KNOWN FALSE PASS: KLayout LVS, KNOWN FAIL: Magic DRC, see [EXPECTED_FAILS.md](EXPECTED_FAILS.md) and [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_diode_nw2ps_03v3`, `gf180_diode_nw2ps_06v0` (KNOWN FAIL: Magic + Netgen LVS, Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_diode_pw2dw`, `gf180_diode_dw2ps` (KNOWN FAIL: KLayout LVS, Magic + Netgen LVS, Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_sc_diode` (KNOWN FAIL: Magic + Netgen LVS, Magic DRC, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): kept as a finding, the PCell and both decks disagree on the device. KLayout LVS passes only because it does not compare the diode area.

**Bipolar transistors**

- `gf180_npn_00p54x02p00`, `gf180_npn_00p54x08p00`, `gf180_npn_00p54x16p00`, `gf180_npn_05p00x05p00` (KNOWN FAIL: Magic DRC, Magic full-RC PEX, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_npn_00p54x04p00`, `gf180_npn_10p00x10p00` (KNOWN FAIL: Magic DRC, Magic full-RC PEX, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md))
- `gf180_pnp_10p00x00p42`, `gf180_pnp_05p00x00p42`, `gf180_pnp_05p00x05p00`, `gf180_pnp_10p00x10p00` (PASS)

"Magic full-RC PEX" stands for `magic-pex3`. The kpex 2.5D engine (`klayout-pex3`) passes these cells.

**Combined test cells**

- `gf180_combined` (KNOWN FAIL: Magic DRC, Magic full-RC PEX, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): 15 of the cells above as instances (the two diodes with `la = 0.565`, see [FINDINGS.md](FINDINGS.md)) and a 46 x 46 um MIM capacitor beside them, 16 devices on VDD, VSS and G, after `sg13_combined`
- `gf180_combined_cmim_ontop` (KNOWN FAIL: KLayout LVS, Magic DRC, Magic full-RC PEX, see [KNOWN_ISSUES.md](KNOWN_ISSUES.md)): the same with the MIM capacitor over all devices, after `sg13_combined_cmim_ontop`. KLayout PEX passes, but its netlist lacks the NPN under the MIM, and up to kpex 0.15.0 also the Via2 and Via3 under it
- `gf180_short1` (PASS): 3.3 V and 6 V NMOS and PMOS with every terminal on VDD

### Devices without a cell

- `cap_mim_1f0fF`, `cap_mim_1f5fF`, `ppolyf_u_2k`, `ppolyf_u_3k`: other variants of the PDK than D.
- `efuse`, the `pwell` resistor: no Xschem symbol.
- `nfet_10v0_asym`, `pfet_10v0_asym` (LDMOS), left out: neither generator of the PDK draws a usable layout. The `gf180mcu_klayoutapi` PCell fails KLayout DRC already at its default size (`CO.4`, `DF.6_MV`, `PL.4_MV`), the Magic generator writes the drain without contacts, and Magic's GDS import has no rule for the LDMOS drain types, so Magic + Netgen LVS could not pass on any layout.
- `nfet_03v3_dss`, `pfet_03v3_dss`, `nfet_06v0_dss`, `pfet_06v0_dss`: only the Magic generator draws them, and its GDS has no source and drain contacts and salicide block over the whole device.
