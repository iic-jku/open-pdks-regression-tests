# ihp-sg13g2 regression design: PDK guard and known failures.
# Every target lives in ../common.mk, run with "make <target>" from this directory.
#
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
# ========================================================================

MAKEFILE_DIR := $(patsubst %/,%,$(dir $(realpath $(firstword $(MAKEFILE_LIST)))))

# PDK this design is verified against. common.mk switches the environment to it
# via sak-pdk, so make in here can never verify against another PDK.
REQUIRED_PDK := ihp-sg13g2

# Cell name for the single-cell targets (default: top-level cell)
# Override with: make <target> CELL=<cellname>
CELL ?= sg13_combined

# Cells whose klayout-pex keeps a device kpex has no model for (sak-pex.sh -u): the PDK has no
# SPICE model for the metal resistor lvsres, and kpex would stop on its LVS classes
# (res_topmetal1, res_topmetal2) in every mode.
KPEX_UNMAPPED_CELLS ?= sg13_ind_lvsres sg13_ind_lvsres_swap \
	sg13_balun_lvsres sg13_balun_lvsres_swap \
	sg13_line_lvsres sg13_line_lvsres_swap

# Ports a layout leaves open on purpose (scripts/check_pex_ports.py --open-port): the gate of
# the cell whose gate contact misses its poly, and the pad of the ESD diode whose pin is off the device.
PEX_OPEN_PORTS ?= sg13_lv_nmos_tap_open_g:G sg13_diodevdd_2kv_open_pad:PAD

# Steps of regression that do not simply pass. ../common.mk has the entry syntax and what
# each outcome is reported as.
#   KNOWN_FAILS         tool bug: the step fails although it should pass (KNOWN_ISSUES.md)
#   EXPECTED_FAILS      the cell is broken on purpose, the step has to fail (EXPECTED_FAILS.md)
#   KNOWN_FALSE_PASSES  the cell is broken on purpose, but a tool bug lets the step pass
#                       (KNOWN_ISSUES.md)
KNOWN_FAILS ?= sg13_npn13G2:magic-lvs sg13_npn13G2:magic-pex1 sg13_npn13G2:magic-pex2 sg13_npn13G2:magic-pex3 \
	sg13_npn13G2l:magic-lvs sg13_npn13G2v:magic-lvs \
	sg13_combined:magic-drc sg13_combined_wo_rfcmim:magic-drc \
	sg13_combined_cmim_ontop:magic-drc sg13_combined_cmim_ontop_wo_rfcmim:magic-drc \
	sg13_combined_cmim_ontop:klayout-lvs sg13_combined_cmim_ontop:klayout-pex1 sg13_combined_cmim_ontop:klayout-pex2 sg13_combined_cmim_ontop:klayout-pex3 \
	sg13_combined_wo_rfcmim_sealring:magic-drc \
	sg13_hv_pmos_tap:magic-drc sg13_lv_pmos_tap:magic-drc \
	sg13_dnwell_inv:magic-drc sg13_dnwell_nmos:magic-drc sg13_dnwell_nmos_hier:magic-drc \
	sg13_dnwell_stack_hier:magic-drc sg13_dnwell_stack_hier:klayout-lvs \
	sg13_moscap_n:magic-lvs sg13_moscap_p:magic-lvs sg13_moscap_n_m2:magic-lvs \
	sg13_svaricap:magic-lvs sg13_svaricap_r90:magic-lvs sg13_diodevdd_2kv:magic-lvs \
	sg13_diodevdd_4kv:magic-lvs sg13_diodevss_2kv:magic-lvs sg13_diodevss_4kv:magic-lvs \
	sg13_nmoscl_2:magic-lvs sg13_nmoscl_4:magic-lvs sg13_inductor2:magic-lvs \
	sg13_moscap_n_m2:klayout-lvs sg13_svaricap_r90:klayout-lvs \
	sg13_nmoscl_2:gdscheck-drc sg13_nmoscl_4:gdscheck-drc sg13_nmoscl_2_model:gdscheck-drc
EXPECTED_FAILS ?= sg13_dnwell_inv_nmosi_c:magic-drc sg13_dnwell_inv_nmosi_c:gdscheck-drc \
	sg13_lv_nmos_tap_m1_a:klayout-drc sg13_lv_nmos_tap_m1_a:magic-drc sg13_lv_nmos_tap_m1_a:gdscheck-drc \
	sg13_lv_nmos_tap_m1_b:klayout-drc sg13_lv_nmos_tap_m1_b:magic-drc sg13_lv_nmos_tap_m1_b:gdscheck-drc \
	sg13_lv_nmos_tap_cnt_c:klayout-drc sg13_lv_nmos_tap_cnt_c:magic-drc sg13_lv_nmos_tap_cnt_c:gdscheck-drc \
	sg13_lv_nmos_tap_cnt_c_ptap:klayout-drc sg13_lv_nmos_tap_cnt_c_ptap:gdscheck-drc \
	sg13_lv_nmos_tap_gat_c:magic-drc sg13_lv_nmos_tap_gat_c:gdscheck-drc \
	sg13_lv_nmos_tap_short_ds:klayout-lvs sg13_lv_nmos_tap_short_ds:magic-lvs \
	sg13_lv_nmos_tap_open_g:klayout-lvs sg13_lv_nmos_tap_open_g:magic-lvs \
	sg13_lv_nmos_tap_w_mismatch:klayout-lvs sg13_lv_nmos_tap_w_mismatch:magic-lvs \
	sg13_ind_lvsres_swap:klayout-lvs \
	sg13_ind_lvsres_short:klayout-lvs sg13_ind_lvsres_short:magic-lvs \
	sg13_balun_lvsres_swap:klayout-lvs sg13_balun_lvsres_swap:magic-lvs \
	sg13_line_lvsres_swap:klayout-lvs \
	sg13_moscap_n_w_mismatch:klayout-lvs sg13_moscap_n_w_mismatch:magic-lvs \
	sg13_moscap_p_short_gb:klayout-lvs sg13_moscap_p_short_gb:magic-lvs \
	sg13_svaricap_nx_mismatch:klayout-lvs sg13_svaricap_nx_mismatch:magic-lvs \
	sg13_pnpMPA_w_mismatch:klayout-lvs sg13_pnpMPA_w_mismatch:magic-lvs \
	sg13_diodevdd_2kv_model:klayout-lvs sg13_diodevdd_2kv_model:magic-lvs \
	sg13_diodevdd_2kv_open_pad:klayout-lvs sg13_diodevdd_2kv_open_pad:magic-lvs \
	sg13_diodevss_2kv_swap:klayout-lvs sg13_diodevss_2kv_swap:magic-lvs \
	sg13_nmoscl_2_model:klayout-lvs sg13_nmoscl_2_model:magic-lvs \
	sg13_moscap_n_m_mismatch:magic-lvs sg13_lv_nmos_tap_no_bondpad:magic-lvs sg13_inductor2_open:magic-lvs
KNOWN_FALSE_PASSES ?= sg13_lv_nmos_tap_cnt_c_ptap:magic-drc \
	sg13_ind_lvsres_swap:magic-lvs sg13_line_lvsres_swap:magic-lvs \
	sg13_moscap_n_m_mismatch:klayout-lvs sg13_lv_nmos_tap_no_bondpad:klayout-lvs sg13_inductor2_open:klayout-lvs

include $(MAKEFILE_DIR)/../common.mk

# PEX bench: dummy metal layouts with hand-computable parasitics, extracted with Magic and the
# kpex engines and checked against expected values. Everything else lives in pex_bench/Makefile.
FASTERCAP ?= 0

pex-bench: ## Run the PEX bench, Magic and kpex 2.5D against expected values (usage: make pex-bench [FASTERCAP=1])
	$(MAKE) -C $(MAKEFILE_DIR)/pex_bench pex-bench FASTERCAP=$(FASTERCAP)
.PHONY: pex-bench

pex-bench-defects: ## Reproduce the six PEX extractor defects on their smallest cases and judge each (usage: make pex-bench-defects)
	$(MAKE) -C $(MAKEFILE_DIR)/pex_bench pex-bench-defects
.PHONY: pex-bench-defects

clean-all: ## Delete all generated files of this folder and of the PEX bench in pex_bench/
	$(MAKE) clean
	$(MAKE) -C $(MAKEFILE_DIR)/pex_bench pex-bench-clean
.PHONY: clean-all
