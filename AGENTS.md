# Repository conventions

Guidance for coding agents and contributors working in this repo (DRC / LVS / PEX regression tests for the open-source PDKs `ihp-sg13g2`, `ihp-sg13cmos5l`, `gf180mcuD`, and `sky130A`).

## What this repo tests

The tests check the tools and the PDK decks, not a design. The cells under `<pdk>/layout/` and `<pdk>/schematic/xschem/` are the test input. Never change a cell to make a step pass: a failing step is either a tool or PDK bug (`KNOWN_FAILS`), a cell broken on purpose (`EXPECTED_FAILS`), a real regression to report, or a drawing error in a cell meant to be clean. Only a drawing error is fixed in the cell, with the rule and the measured values in the commit message.

## Environment

- Run every target inside the IIC-OSIC-TOOLS container (https://github.com/iic-jku/IIC-OSIC-TOOLS), tag `2027.01` or later, the nightly image until that tag is out (`README.md`). CI uses `ghcr.io/iic-jku/iic-osic-tools:nightly`, and the lists in the Makefiles follow that image.
- The PDK guard of `common.mk` switches the environment of make to the PDK of the folder (`REQUIRED_PDK`) with `sak-pdk-script.sh` when make parses its `Makefile`, so the PDK of the container does not matter. The chip templates abort instead, and the shell itself keeps its PDK. `PDK_ROOT` must be set.
- Run make inside the folder or with `make -C <pdk> <target>`. `make -f <pdk>/Makefile` resolves the relative paths against the current directory and does not work.

## Repository layout

| Path | Contents |
| --- | --- |
| `common.mk` | Every target (DRC, LVS, PEX, regression, clean), included by the `Makefile` of each PDK folder and of each `pex_bench/` |
| `scripts/` | `check_pex_ports.py` (run after every extraction) and `check_pex_modes.py` (after every full-RC extraction), `make_fastercap_expected.sh` (FasterCap references of the benches), `make_pex_report.py` (the bench reports and their overview), `check_bench_copies.sh` (the bench scripts every bench carries as its own copy are identical), `gen_lvsres_cells.py` (the metal resistor cells `*_lvsres` and `*_mres` of all four PDKs), `gen_ihp_device_cells.py` (the cells of both IHP PDKs with one PCell: MOS capacitors, varactor, ESD devices, `pnpMPA`, inductor) |
| `<pdk>/Makefile` | `REQUIRED_PDK`, the default `CELL`, the lists `KNOWN_FAILS`, `EXPECTED_FAILS`, `KNOWN_FALSE_PASSES`, `KPEX_UNMAPPED_CELLS`, `PEX_OPEN_PORTS`, and the `pex-bench`, `pex-bench-defects` and `clean-all` targets that forward to `pex_bench/` |
| `<pdk>/README.md` | Every target, the regression rules, and the status of every cell ("Supported Cells") |
| `<pdk>/KNOWN_ISSUES.md`, `<pdk>/EXPECTED_FAILS.md`, `<pdk>/FINDINGS.md` | Why each list entry is there, what is broken in each cell broken on purpose, PDK pitfalls |
| `<pdk>/layout/`, `<pdk>/schematic/xschem/` | One GDS and one schematic per cell, with the same name, the sheet and symbol of each subcircuit a hierarchical cell keeps, and the folder's `xschemrc` |
| `<pdk>/pex_bench/` | PEX bench: `Makefile`, generators and checks in `scripts/`, generated `layout/`, `expected/` results (`results.json`, `defects.json`, FasterCap matrices), and the generated `report/` |
| `doc/pex_bench/` | What all benches share: the write-up of the six extractor defects (`defects.html`), the generated overview of their verdicts (`index.html`), `fastercap.md`, the stylesheet of every bench page, and the upstream issue drafts |
| `doc/fig/` | Figures of the root `README.md` (layout renders, the hand-written SVG of the regression flow, funding logos) |
| `.github/workflows/` | `regression-<pdk>.yml` per PDK on top of `regression-common.yml`, `license-check.yml` |

## Makefiles

- `common.mk` holds every target. A PDK `Makefile` only sets variables, includes it, and forwards `pex-bench`, `pex-bench-defects` and `clean-all` to `pex_bench/`. Change a flow in `common.mk`, never copy a target into a PDK folder.
- `.DEFAULT_GOAL := help`, and `make help` lists every target from its `## ` comment. Give every new target a `## ` comment.
- Variables are set with `?=` and overridden on the command line, for example `CELL=<cell>`, `EXT_MODE=<1|2|3>`, `CTHRESH=<fF>`, `DRC_LEVEL=<precheck|macro|regular>`, `DRC_JOBS=<n>`, `GDSCHECK_SUITE=<suite>`, `KPEX_REDUCE=<none|floating|ticer>`, `PEX_SUB_NET=<net>`, `KPEX_UNMAPPED_CELLS="<cell> ..."`, `PEX_OPEN_PORTS="<cell>:<port> ..."`, `STEPS=<pattern>`, `LAYOUT_CELLS="<cell> ..."`. `SAK_DRC`, `SAK_LVS` and `SAK_PEX` point every target of `common.mk` at another copy of a sak script, for example the one of an open IIC-OSIC-TOOLS pull request.
- The DRC engines are KLayout (`klayout-drc`, the sign-off deck), Magic (`magic-drc`) and gdscheck (`gdscheck-drc`). gdscheck has rule decks for `ihp-sg13g2`, `ihp-sg13cmos5l` and `gf180mcuD` only, so `sky130A/Makefile` sets `GDSCHECK_STEP` empty and its regression leaves the step out.
- `klayout-pex` runs the kpex 2.5D engine through `sak-pex.sh -k` and passes no schematic (`-S`): kpex's device check would fail the full-RC step of every cell broken on purpose, and PEX steps may not be in `EXPECTED_FAILS`.
- `KPEX_UNMAPPED_CELLS` in a PDK `Makefile` lists the cells on which `klayout-pex` passes `sak-pex.sh -u`, so kpex keeps a device it has no model for under its LVS class name. A cell goes there only when the PDK itself has no model for the device (the sky130A photodiode). A device that kpex fails to map although the PDK has a model is a kpex bug and goes to `KNOWN_FAILS`.
- `PEX_OPEN_PORTS` in a PDK `Makefile` lists the ports a layout leaves open on purpose, as `<cell>:<port>`, so the port check accepts that they reach no device. A port goes there only for a cell broken on purpose. A pin the extraction cuts off from its device goes to `KNOWN_FAILS`.
- `make regression` discovers the cells from `layout/*.gds`. A new cell needs a GDS and a schematic of the same name, nothing else. A hierarchical cell also needs a sheet and a symbol for each layout subcell that LVS is to compare as a subcircuit, named like that subcell: KLayout LVS flattens every layout subcell without a schematic subcircuit of the same name, PCells included.

## Regression lists

- `KNOWN_FAILS` lists steps that fail because of a tool or PDK bug, each with a section in `KNOWN_ISSUES.md`. `EXPECTED_FAILS` lists the DRC and LVS steps of cells broken on purpose, each with a section in `EXPECTED_FAILS.md`. `KNOWN_FALSE_PASSES` lists the DRC and LVS steps that miss a deliberate error because of a bug, each with a section in `KNOWN_ISSUES.md`.
- An entry is `<cell>:<step>` or `<cell>`. A step may be in one list only, and PEX steps may only be in `KNOWN_FAILS`. The regression refuses to run otherwise.
- When an upstream fix turns an entry into an UNEXPECTED PASS, remove the entry and its section in the same commit, update the cell status in the folder `README.md`, and name the fixing version in the commit message, for example "Drop the MIM.e known fails, fixed in Magic 8.3.700".
- Every list change also updates the status of the cell in "Supported Cells" of the folder `README.md`.

## Layouts

- The metal resistor cells (`*_lvsres`, `*_mres`) in `<pdk>/layout/` are written by `scripts/gen_lvsres_cells.py`. Change the generator, rerun it (its header has the command), and check that the cells you did not mean to change stay byte-identical. Never edit those GDS by hand.
- The same holds for the device cells of both IHP PDKs (`sg13_moscap_*`, `sg13_svaricap*`, `sg13_diodev*`, `sg13_nmoscl_*`, `sg13_inductor2*`, `sg13_pnpMPA*`, `sg13_lv_nmos_tap_no_bondpad`), written by `scripts/gen_ihp_device_cells.py`. Only `sg13_pnpMPA` of `ihp-sg13g2` is drawn by hand.

## Schematics

A graphical rework of the schematics leaves every netlist byte for byte as it was.

- Every sheet carries `title-3.sym` at the origin, `C {title-3.sym} 0 0 0 0 {name=l1 author="<name>" rev=1.0 lock=true}`, with the person who drew the cell as author and Julian Schwarz where nobody is named. One title sits above the drawing, `T {<title>} 1250 -1690 0 0 1 1 {hcenter=true}`, naming the device like the existing sheets (`Cap. MOMf`, `LV NMOS with Substrate Tap`) and, for a cell broken on purpose, the rule it breaks.
- The drawing is centered in the frame: the middle of its wires, ports and device symbols, not counting the device parameter texts, sits at x 1260, y -910, where the capacitor of `sg13_cmomf` sits, on the grid of 10.
- Each port sits on a short stub at the pin it belongs to, above, below or left of the device. At a subcircuit symbol it sits on the side the symbol has the pin. A bulk or substrate port of a MOS or bipolar sits on the right at the height of its pin, past the parameter texts, and a bulk tied to the source loops around them. The IHP MOS symbols put `ng` and `m` at the height of the bulk pin, so there the bulk wire crosses them. An NMOS has its drain on top and a PMOS its source, by mirroring, never by rotating.
- Nets are wired, not connected by label. A supply label is used only where a wire would cross the drawing, as for the inner supplies of the stacked inverters of the combined cells.
- Xschem names a net without label or port `net<n>` in the order of the wires in the file, so reordering wires renames those nets. The combined sheets of all four PDKs have such nets. Netlist every changed sheet with `make klayout-lvs-netlist` and `make magic-lvs-netlist` before and after the edit and diff the files without the `** sch_path` line: the diff must be empty.
- A symbol next to a sheet of the same name sets the port order of that sheet's netlist. A new symbol for an existing cell lists its pins in the order of the cell's `.subckt` line before the symbol existed, or the cell's netlist changes.
- The IHP `xschemrc` sets `autotrim_wires`, which on opening a sheet splits a wire at every T junction and joins collinear pieces, also across a device pin on the joint, and then asks to save a sheet nobody changed. Split and join the wires that way yourself, and check that a GUI load and `xschem saveas` reproduces the file (`xschem save` writes nothing on an unchanged sheet).

## PEX bench

- The layouts in `pex_bench/layout/` are written by `pex_bench/scripts/gen_*.py`. Change the generator, run `make -C <pdk>/pex_bench layouts`, and confirm with `make -C <pdk>/pex_bench layouts-check`. Never edit a bench GDS by hand.
- `gen_hier.py` copies the inverter from the standard-cell library of the PDK, so `layouts-check` also reports a difference when the PDK changes that cell.
- `pex_bench/expected/results.json` is the reference of `make pex-bench`. `make -C <pdk>/pex_bench pex-bench-expected` overwrites it. Re-bless only after a deliberate change or an understood tool change, and name the tool version in the commit message, for example "PEX bench: re-bless kpex 2.5D for kpex 0.9.0".
- `FASTERCAP=1` adds the FasterCap field solve, which takes hours with kpex 0.12.0. `scripts/make_fastercap_expected.sh` produces the references in `expected/fastercap/` and belongs on a large machine. `--provenance` rewrites a bench's `PROVENANCE.md` from the filed solves without solving.
- `make pex-bench` also reruns the defect checks and fails when a verdict differs from `expected/defects.json` (`pex-bench-defects-check`), so a defect fixed upstream shows up like an UNEXPECTED PASS. IIC-OSIC-TOOLS test 35 calls the bench targets one by one and does not run this check.
- `defects.py`, `read_kpex.py`, `check_results.py` and the four `try_*.sh` are the same file in every bench. Change one, copy it to all four, and `scripts/check_bench_copies.sh` confirms it.
- `make -C <pdk>/pex_bench pex-bench-defects` writes `runs/defects.json` only when every defect has a verdict, and `pex-bench-expected` files it as `expected/defects.json` only when it names the Magic and kpex on the PATH. Rerun it with every re-bless.
- `report/pex_bench_report.html` and `doc/pex_bench/index.html` are written by `make -C <pdk>/pex_bench pex-bench-report` from `expected/` alone. Regenerate them after every re-bless and never edit them by hand. `pex-bench-report-check` fails when the committed pages differ from what `expected/` gives. `doc/pex_bench/defects.html` is hand-written and explains the defects, not their current verdicts.

## CI

- `.github/workflows/license-check.yml` runs `reuse lint` on pushes and pull requests to `main`.
- `.github/workflows/regression-<pdk>.yml` (one per PDK, for one badge each) call `regression-common.yml`, which runs `make regression` and then `make pex-bench` of that PDK in `ghcr.io/iic-jku/iic-osic-tools:nightly`, then `pex-bench-report-check` and `scripts/check_bench_copies.sh`. They run on pushes and pull requests to `main` that touch more than documentation (`**.md`, `doc/**`), and on manual dispatch with an `image` input. There is no schedule: the IIC-OSIC-TOOLS test every nightly image against `main` with tests 26, 31, 35, 47, and 48, so a tool regression shows up there, and the lists here are updated in a commit that these workflows then check.
- A new PDK folder needs its own `regression-<pdk>.yml` and its badge in the root `README.md` (badge row and PDK table).

## Traps

- Generated output (`<pdk>/netlist/`, `<pdk>/verification/`, `pex_bench/netlist/`, `pex_bench/runs/`) is git-ignored. `make clean` deletes the first two, `make -C <pdk>/pex_bench pex-bench-clean` the bench outputs, and `make clean-all` both.
- The root `README.md` states the number of cells and bench layouts per PDK. Update it when adding or removing a cell.
- The PDK folders are also run by IIC-OSIC-TOOLS tests 26 (`ihp-sg13g2`), 31 (`ihp-sg13cmos5l`), 47 (`gf180mcuD`) and 48 (`sky130A`), and all bench folders by test 35. Renaming a target or a folder breaks those tests.

## License headers

The repo is licensed under Apache-2.0 (`LICENSE`), and `reuse lint` must pass.

- Scripts and Makefiles start with this header, below the shebang if there is one:

  ```
  # SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
  # Johannes Kepler University, Department for Integrated Circuits
  # SPDX-License-Identifier: Apache-2.0
  ```

- Workflows carry the two SPDX lines and a `# Description:` line.
- Layouts, schematics, documentation, expected results, and figures carry no header. `REUSE.toml` covers them by path. A new file in a path no annotation covers fails `reuse lint`, so extend `REUSE.toml` in the same change.
- The inverters copied from the PDK libraries (`pex_bench/layout/*_inv_1.gds`, also inside `hier_test.gds`) keep their original copyright holders in `REUSE.toml`.

## Writing style

These rules apply to documentation, code comments, commit messages, and pull request descriptions in this repo.

- No em-dashes, no double-hyphen dashes, and no semicolons in prose. Code is exempt. Use commas, colons, periods, or parentheses, and split long sentences instead.
- Plain, factual tone: numbers, paths, tool versions, and verdicts over adjectives, no filler.
- Never hard-wrap prose at a fixed column in documentation (Markdown and HTML), commit messages, and pull request descriptions. Put each sentence or paragraph on one line and let the editor wrap it. Code comments and docstrings follow the wrapping of the file they are in, as in the chip templates and IIC-OSIC-TOOLS. When editing, never reflow neighboring lines.
- Keep comments short and accurate: say what is non-obvious and why, never restate what the code already shows.
- Commit subjects are imperative and start with the folder or area they touch when there is one, for example `gf180mcuD: ...`, `common.mk: ...`, `PEX bench: ...`.
