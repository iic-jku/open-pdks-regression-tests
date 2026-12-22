# ihp-sg13cmos5l PEX bench: metal-only dummy layouts whose parasitics follow from the extraction
# deck by hand, extracted with Magic and with the kpex engines, then compared.
# Run from this directory: make pex-bench
# The single-cell targets (magic-pex, klayout-pex) come from ../../common.mk.
#
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
# ========================================================================

MAKEFILE_DIR := $(patsubst %/,%,$(dir $(realpath $(firstword $(MAKEFILE_LIST)))))

REQUIRED_PDK := ihp-sg13cmos5l

# Default cell for the single-cell targets
CELL ?= sidewall_m1_s0p2

# The bench compares capacitance in C-coupled mode, so that is the default here
EXT_MODE ?= 2

# Full-RC settings the bench uses for the resistance tables: no extresist gating, so every net keeps
# its resistors on any Magic version (defect 2 of ../../doc/pex_bench/defects.html)
THRESHOLD ?= 0
MINRES ?= 0
MINDELAY ?= 0

# kpex FasterCap triangulation (--delaunay-amax, um^2) and auto tolerance (-a).
# 50 is kpex's default and far too coarse for sub-micron gaps. 2 is the bench default, 0.1 is
# where the sidewall sweep converged. FasterCap's -m is overridden by -a, so --mesh does nothing.
KPEX_AMAX ?= 2
KPEX_TOL ?= 0.05

# Threads for the FasterCap field solve. Empty means kpex's own default, which is
# os.cpu_count() * 4 - 128 threads on a 32-core machine, four times oversubscribed on an
# OpenMP solver. Set it explicitly on a big machine, and remember that FasterCap is only
# part of the run: the KLayout triangulation and the LVS in front of it are single-threaded,
# so cell-level parallelism buys more than threads per cell past a handful.
# Left empty by default so the committed expected values stay reproducible bit for bit.
KPEX_THREADS ?=

# Set FASTERCAP=1 to include the field solve in pex-bench (hours with kpex 0.12.0, see ../../doc/pex_bench/fastercap.md)
FASTERCAP ?= 0

# Cells the engine comparison runs on: the device-less structures with a hand answer.
# The Magic tables run on every layout.
KPEX_CELLS := capsub_m1 capsub_m2 capsub_m3 capsub_m4 capsub_tm1 \
	overlap_m1_m2 overlap_m2_m3 overlap_m3_m4 overlap_m4_tm1 \
	overlap_m1_m3 overlap_m1_tm1 \
	sidewall_m1_s0p2 sidewall_m1_s0p4 sidewall_m1_s0p8 sidewall_m1_s1p6 sidewall_m1_s3p2

# Extraction engines this bench can run on an unmodified container. The regression test asks
# the bench for this list rather than assuming one, and calls no engine that is not in it.
# Up to kpex 0.4.4 this was "magic" alone: the wheel shipped this PDK's LVS deck without the
# rule decks it includes, so no kpex run of any kind succeeded. kpex 0.4.5 ships them.
PEX_ENGINES := magic kpex25 fastercap

# kpex 2.5D cells that are expected to fail, tolerated like common.mk's KNOWN_FAILS: a listed
# cell that fails is reported and ignored, a listed cell that passes fails the target so the
# entry gets removed. Use it only for a defect that is understood and written down.
KPEX_KNOWN_FAILS ?=

# common.mk's regression on this directory means: every layout through the three Magic modes.
# pex-bench-magic tolerates the same KNOWN_FAILS, with the entry syntax of common.mk.
REGRESSION_STEPS ?= magic-pex1 magic-pex2 magic-pex3
KNOWN_FAILS ?=

include $(MAKEFILE_DIR)/../../common.mk

SCRIPTS   := scripts
EXPECTED  := expected
RUN_DIR   := runs
KPEX_DIR  := $(NET_PEX_DIR)/kpex
FRESH     := $(RUN_DIR)/results.json

# ================================================================================================

layouts: ## Regenerate every layout/*.gds from the generators in scripts/ (usage: make layouts)
	@mkdir -p $(LAY_DIR)
	@for g in $(SCRIPTS)/gen_*.py; do \
		klayout -b -r $$g > $(RUN_DIR).genlog 2>&1 || { echo "[LAYOUTS] FAILED $$g"; cat $(RUN_DIR).genlog; rm -f $(RUN_DIR).genlog; exit 1; }; \
		grep -v '^wrote' $(RUN_DIR).genlog || true; \
	done; rm -f $(RUN_DIR).genlog
	@ls $(LAY_DIR)/*.gds | wc -l | sed 's/^/[LAYOUTS] /; s/$$/ layouts in $(LAY_DIR)\//'
.PHONY: layouts

layouts-check: ## Assert the generators reproduce layout/ byte for byte (usage: make layouts-check)
	@tmp=$$(mktemp -d); \
	cp -r $(LAY_DIR) $$tmp/ref; \
	$(MAKE) --no-print-directory layouts > /dev/null || { rm -rf $$tmp; exit 1; }; \
	if diff -rq $$tmp/ref $(LAY_DIR); then \
		echo "[LAYOUTS] reproducible: the generators rewrite every committed GDS byte for byte"; \
		rm -rf $$tmp; \
	else \
		echo "[LAYOUTS] the generators no longer reproduce $(LAY_DIR)/ - commit the new layouts, or fix the generator"; \
		rm -rf $$tmp; exit 1; \
	fi
.PHONY: layouts-check

pex-bench-magic: check-pdk ## Extract every layout with Magic in modes 1, 2 and 3 (usage: make pex-bench-magic)
	@set -f; \
	$(REGRESSION_SH) \
	for kf in $(KNOWN_FAILS); do \
		kf_cell="$${kf%%:*}"; kf_step="$${kf#*:}"; \
		[ "$$kf_step" = "$$kf" ] && kf_step="*"; \
		case " $(LAYOUT_CELLS) " in *" $$kf_cell "*) ;; \
			*) echo "[MAGIC] WARNING: stale KNOWN_FAILS entry '$$kf': no $(LAY_DIR)/$$kf_cell.gds" ;; \
		esac; \
		[ "$$kf_step" = "*" ] || case " $(REGRESSION_STEPS) " in *" $$kf_step "*) ;; \
			*) echo "[MAGIC] WARNING: stale KNOWN_FAILS entry '$$kf': step '$$kf_step' is not in REGRESSION_STEPS" ;; \
		esac; \
	done; \
	fails=; known=; xpass=; \
	for cell in $(LAYOUT_CELLS); do \
		any_fail=; \
		for mode in 1 2 3; do \
			step=magic-pex$$mode; \
			if $(MAKE) --no-print-directory magic-pex CELL=$$cell EXT_MODE=$$mode > /dev/null; then \
				case " $(KNOWN_FAILS) " in *" $$cell:$$step "*) xpass="$$xpass $$cell:$$step" ;; esac; \
			elif in_list "$(KNOWN_FAILS)" $$cell $$step all; then \
				any_fail=1; echo "[MAGIC] KNOWN FAIL (ignored) $$cell mode $$mode"; known="$$known $$cell:$$step"; \
			else \
				any_fail=1; echo "[MAGIC] FAILED $$cell mode $$mode"; fails="$$fails $$cell:$$mode"; \
			fi; \
		done; \
		if [ -z "$$any_fail" ] && whole_cell "$(KNOWN_FAILS)" $$cell; then xpass="$$xpass $$cell"; fi; \
		echo "[MAGIC] $$cell: modes 1 2 3"; \
	done; \
	[ -z "$$known" ] || echo "[MAGIC] known fails:$$known"; \
	[ -z "$$xpass" ] || { echo "[MAGIC] UNEXPECTED PASS:$$xpass - listed in KNOWN_FAILS but passed, remove the entry"; exit 1; }; \
	[ -z "$$fails" ] || { echo "[MAGIC] failed:$$fails"; exit 1; }
.PHONY: pex-bench-magic

pex-bench-2.5d: check-pdk ## Extract the comparison cells with the kpex 2.5D engine (usage: make pex-bench-2.5d)
	@# Clean up front as well: the tail cleanup below is a separate recipe line, so a loop
	@# ending in "exit 1" aborts the target before ever reaching it and the droppings then
	@# outlive the failed run. Cleaning here means the next run tidies whatever it left.
	@rm -f $(LAY_DIR)/*_extracted.cir $(MAKEFILE_DIR)/../*_extracted.cir 2>/dev/null || true
	@fails=; known=; xpass=; \
	for kf in $(KPEX_KNOWN_FAILS); do \
		case " $(KPEX_CELLS) " in *" $$kf "*) ;; \
			*) echo "[KPEX 2.5D] WARNING: stale KPEX_KNOWN_FAILS entry '$$kf': not in KPEX_CELLS" ;; \
		esac; \
	done; \
	for cell in $(KPEX_CELLS); do \
		d=$(KPEX_DIR)/2.5D/$$cell; mkdir -p $$d; \
		if kpex extract --pdk $(PDK) --cell $$cell --layout $(LAY_DIR)/$$cell.gds --2.5D --out-dir $$d --out-netlist $$d/out.spice > $$d/log 2>&1; then \
			rm -rf $$d/.kpex_cache; \
			echo "[KPEX 2.5D] $$cell: $$(grep -h '^Cext_1 ' $$d/out.spice | awk '{print $$2, $$3, $$4}')"; \
			case " $(KPEX_KNOWN_FAILS) " in *" $$cell "*) xpass="$$xpass $$cell" ;; esac; \
		else \
			case " $(KPEX_KNOWN_FAILS) " in \
				*" $$cell "*) echo "[KPEX 2.5D] KNOWN FAIL (ignored): $$cell, see $$d/log"; known="$$known $$cell" ;; \
				*) echo "[KPEX 2.5D] FAILED $$cell, see $$d/log"; fails="$$fails $$cell" ;; \
			esac; \
		fi; \
	done; \
	[ -z "$$known" ] || echo "[KPEX 2.5D] known fails:$$known"; \
	[ -z "$$xpass" ] || { echo "[KPEX 2.5D] UNEXPECTED PASS:$$xpass - listed in KPEX_KNOWN_FAILS but passed, remove the entry"; exit 1; }; \
	[ -z "$$fails" ] || { echo "[KPEX 2.5D] failed:$$fails"; exit 1; }
	@# kpex's KLayout LVS step drops an empty <cell>_extracted.cir next to its input. The
	@# directory it picks differs per PDK runset, so clean both places it has been seen in.
	@rm -f $(LAY_DIR)/*_extracted.cir $(MAKEFILE_DIR)/../*_extracted.cir 2>/dev/null || true
.PHONY: pex-bench-2.5d

pex-bench-fastercap: check-pdk ## Field-solve the comparison cells with kpex FasterCap (usage: make pex-bench-fastercap [KPEX_AMAX=<um2>] [KPEX_TOL=<frac>])
	@# Clean up front as well: the tail cleanup below is a separate recipe line, so a loop
	@# ending in "exit 1" aborts the target before ever reaching it and the droppings then
	@# outlive the failed run. Cleaning here means the next run tidies whatever it left.
	@rm -f $(LAY_DIR)/*_extracted.cir $(MAKEFILE_DIR)/../*_extracted.cir 2>/dev/null || true
	@for cell in $(KPEX_CELLS); do \
		d=$(KPEX_DIR)/fastercap/$${cell}_a$(KPEX_AMAX); mkdir -p $$d; \
		kpex extract --pdk $(PDK) --cell $$cell --layout $(LAY_DIR)/$$cell.gds --fastercap \
			--delaunay-amax $(KPEX_AMAX) --delaunay-b 0.5 --tolerance $(KPEX_TOL) \
			$(if $(KPEX_THREADS),--threads $(KPEX_THREADS),) \
			--out-dir $$d --out-netlist $$d/out.spice > $$d/log 2>&1 || { echo "[FASTERCAP] FAILED $$cell, see $$d/log"; exit 1; }; \
		find $$d -type d \( -name FasterCap_Input_Files -o -name Geometries -o -name .kpex_cache \) -prune -exec rm -rf {} + 2>/dev/null; \
		python3 $(SCRIPTS)/read_kpex.py $$d | sed 's/^/[FASTERCAP] /'; \
	done
	@# kpex's KLayout LVS step drops an empty <cell>_extracted.cir next to its input. The
	@# directory it picks differs per PDK runset, so clean both places it has been seen in.
	@rm -f $(LAY_DIR)/*_extracted.cir $(MAKEFILE_DIR)/../*_extracted.cir 2>/dev/null || true
.PHONY: pex-bench-fastercap

pex-bench-compare: ## Print tables A to I from whatever has been extracted and write $(FRESH) (usage: make pex-bench-compare)
	@mkdir -p $(RUN_DIR)
	@python3 $(SCRIPTS)/analyse.py --json $(RUN_DIR)/results_magic.json
	@echo
	@python3 $(SCRIPTS)/compare_engines.py --json $(RUN_DIR)/results_engines.json
	@python3 -c "import json,sys; a=json.load(open('$(RUN_DIR)/results_magic.json')); b=json.load(open('$(RUN_DIR)/results_engines.json')); json.dump(a+b, open('$(FRESH)','w'), indent=1)"
.PHONY: pex-bench-compare

pex-bench-check: ## Fail if the fresh results drift from $(EXPECTED)/results.json (usage: make pex-bench-check)
	@python3 $(SCRIPTS)/check_results.py $(FRESH) $(EXPECTED)/results.json
.PHONY: pex-bench-check

pex-bench-expected: ## Overwrite expected/results.json, and expected/defects.json after pex-bench-defects, with the fresh results, after a deliberate change only (usage: make pex-bench-expected)
	@# a defects.json from a broken run or from other tool versions is refused before anything is written
	@if [ -f $(RUN_DIR)/defects.json ]; then python3 $(SCRIPTS)/defects.py --verify $(RUN_DIR)/defects.json; fi
	@python3 $(SCRIPTS)/check_results.py $(FRESH) $(EXPECTED)/results.json --write
	@if [ -f $(RUN_DIR)/defects.json ]; then cp $(RUN_DIR)/defects.json $(EXPECTED)/defects.json && echo "[CHECK] wrote $(EXPECTED)/defects.json"; fi
.PHONY: pex-bench-expected

pex-bench: check-pdk ## Magic, then the engines in PEX_ENGINES, compare, check the values and the defect verdicts against expected (usage: make pex-bench [FASTERCAP=1] [KPEX_AMAX=<um2>])
	$(MAKE) --no-print-directory pex-bench-magic
	@# PEX_ENGINES is this bench's own statement of what its tooling can run here, so the
	@# collecting target honours it too and a hand-run does not walk into an engine the PDK
	@# cannot use. The single targets stay callable: pex-bench-2.5d still gives the real error.
	@case " $(PEX_ENGINES) " in \
		*" kpex25 "*) $(MAKE) --no-print-directory pex-bench-2.5d ;; \
		*) echo "[KPEX 2.5D] skipped: kpex25 is not in PEX_ENGINES" ;; \
	esac
	@if [ "$(FASTERCAP)" = "1" ]; then \
		case " $(PEX_ENGINES) " in \
			*" fastercap "*) $(MAKE) --no-print-directory pex-bench-fastercap ;; \
			*) echo "[FASTERCAP] skipped: fastercap is not in PEX_ENGINES" ;; \
		esac; \
	fi
	$(MAKE) --no-print-directory pex-bench-compare
	@# both checks run, so a log shows drifted values and changed verdicts together
	@rc=0; $(MAKE) --no-print-directory pex-bench-check || rc=1; \
	$(MAKE) --no-print-directory pex-bench-defects-check || rc=1; exit $$rc
.PHONY: pex-bench

pex-bench-defects: check-pdk ## Reproduce the six extractor defects on their smallest cases, judge each and write runs/defects.json (usage: make pex-bench-defects)
	@SAK_PEX=$(SAK_PEX) python3 $(SCRIPTS)/defects.py
.PHONY: pex-bench-defects

pex-bench-defects-check: check-pdk ## Rerun the defect checks and fail if a verdict differs from expected/defects.json (usage: make pex-bench-defects-check)
	$(MAKE) --no-print-directory pex-bench-defects
	@python3 $(SCRIPTS)/defects.py --compare $(RUN_DIR)/defects.json $(EXPECTED)/defects.json
.PHONY: pex-bench-defects-check

pex-bench-report: ## Write report/pex_bench_report.html from the committed expected values (usage: make pex-bench-report)
	@python3 $(SCRIPTS_DIR)/make_pex_report.py $(MAKEFILE_DIR)
.PHONY: pex-bench-report

pex-bench-report-check: ## Fail if report/ or doc/pex_bench/index.html differ from what pex-bench-report writes from expected/ (usage: make pex-bench-report-check)
	@t=$$(mktemp -d); rep=$(MAKEFILE_DIR)/report/pex_bench_report.html; idx=$(MAKEFILE_DIR)/../../doc/pex_bench/index.html; \
	cp $$rep $$t/report.html; cp $$idx $$t/index.html; \
	python3 $(SCRIPTS_DIR)/make_pex_report.py $(MAKEFILE_DIR) > /dev/null; \
	if diff -q --strip-trailing-cr $$t/report.html $$rep > /dev/null && diff -q --strip-trailing-cr $$t/index.html $$idx > /dev/null; then \
		echo "[REPORT] report/pex_bench_report.html and doc/pex_bench/index.html match expected/"; rm -rf $$t; \
	else \
		echo "[REPORT] STALE: report/pex_bench_report.html or doc/pex_bench/index.html differ from what expected/ gives, commit them as make pex-bench-report writes them"; rm -rf $$t; exit 1; \
	fi
.PHONY: pex-bench-report-check

pex-bench-clean: ## Remove every bench output (usage: make pex-bench-clean)
	rm -rf $(NET_PEX_DIR) $(RUN_DIR)
.PHONY: pex-bench-clean
