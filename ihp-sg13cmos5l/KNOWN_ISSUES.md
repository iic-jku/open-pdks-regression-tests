# Known Issues

Every entry of `KNOWN_FAILS` and `KNOWN_FALSE_PASSES` in the [Makefile](Makefile) has a section here. Remove both once the tool is fixed: the regression then reports the step as `UNEXPECTED PASS` (a known fail that passes) or `UNEXPECTED FAIL` (a known false pass that catches the error now) and fails.

KLayout DRC passes on every cell that is not broken on purpose, and so do gdscheck DRC, except on the ESD clamps, KLayout LVS, except on `sg13_svaricap_r90` and `sg13_moscap_n_m2`, and Magic DRC, except on `sg13_combined_sealring`. Every other `KNOWN_FAILS` entry is an issue of the Magic + Netgen LVS flow. Of the `KNOWN_FALSE_PASSES` entries one is a Magic DRC issue, two are one Magic + Netgen LVS issue and two are checks that KLayout LVS does not make.

## Magic DRC reports Seal.a on the TopMetal1 of the sealring

`KNOWN_FAILS` entry: `sg13_combined_sealring:magic-drc`

Magic reports `EdgeSeal-TopMetal1 width < 3.5um (Seal.a)` all around the sealring, as strips 0.2 um wide. The drawn TopMetal1 ring is 4.2 um wide, and KLayout DRC and gdscheck pass the cell. Magic derives the seal TopMetal1 from the seal TopVia1 (`templayer seal_metal5 sealv4`, `grow 1440`, `and m5` in `libs.tech/magic/ihp-sg13cmos5l-cifout.tech`), and the comment there assumes a via 0.62 um wide. The seal TopVia1 of the CMOS5L sealring is 0.42 um wide, so the derived ring is 3.30 um, 0.2 um short of the rule. The `ihp-sg13g2` tech grows its 0.9 um seal TopVia2 by 1.3 um to exactly 3.5 um and passes.

Upstream: [iic-jku/IHP-Open-PDK#68](https://github.com/iic-jku/IHP-Open-PDK/issues/68)

## Magic DRC does not check contacts in substrate taps

`KNOWN_FALSE_PASSES` entry: `sg13_lv_nmos_tap_cnt_c_ptap:magic-drc`

Magic reads a contact in a substrate tap (diffusion tagged `sub!` with the Substrate marker, as every IHP `ptap1` PCell draws it) as its own type `ptapc` (`ptapdiffcont`), not as `psc`. The DRC rules (`libs.tech/magic/ihp-sg13cmos5l-drc.tech`) have no rule for `ptapc` at all, neither directly nor through the aliases that contain it (`allpdiffcontlv`, `allpdiffconthv`): Cnt.a, Cnt.b and Cnt.c are never checked at a substrate tap. `sg13_lv_nmos_tap_cnt_c_ptap` has two contacts 0.04 um inside the tap Activ (Cnt.c asks for 0.07 um). KLayout reports both, Magic reports nothing. The same error at a drain contact (`sg13_lv_nmos_tap_cnt_c`) is caught by Magic.

## Magic + Netgen LVS cannot tell the leads of a coil apart

`KNOWN_FALSE_PASSES` entries: `sg13_ind_lvsres_swap:magic-lvs`, `sg13_line_lvsres_swap:magic-lvs`

Magic extracts every metal resistor as an ideal resistor without a model (`device resistor None rm5 *metal5` and its siblings in `libs.tech/magic/ihp-sg13cmos5l-extract.tech`, where `metal5` and `rm5` are TopMetal1), so to Netgen a TopMetal1 resistor and a Metal4 resistor are the same device. The two `lvsres` of the inductor sit in series on the coil net, Netgen merges them into one resistor between LA and LB (`Merged 1 series devices`), and that resistor has no direction. With LA and LB swapped in `sg13_ind_lvsres_swap`, Netgen still ends with `Circuits match uniquely`. The two TopMetal1 resistors of `sg13_line_lvsres_swap` differ in width, and Magic gives them values of their own, 7.38 and 9.84 mOhm, but Netgen merges them in series all the same and passes that swap too. KLayout keeps one device class per metal, merges no `lvsres` in series (iic-jku/IHP-Open-PDK#81), and catches both swaps. The same issue on ihp-sg13g2 is in its [KNOWN_ISSUES.md](../ihp-sg13g2/KNOWN_ISSUES.md).

## Magic + Netgen LVS does not know the MOS capacitors, the varactor and the ESD devices

`KNOWN_FAILS` entries: `sg13_moscap_n:magic-lvs`, `sg13_moscap_p:magic-lvs`, `sg13_moscap_n_m2:magic-lvs`, `sg13_svaricap:magic-lvs`, `sg13_svaricap_r90:magic-lvs`, `sg13_diodevdd_2kv:magic-lvs`, `sg13_diodevdd_4kv:magic-lvs`, `sg13_diodevss_2kv:magic-lvs`, `sg13_diodevss_4kv:magic-lvs`, `sg13_nmoscl_2:magic-lvs`, `sg13_nmoscl_4:magic-lvs`

KLayout LVS extracts all of these devices. Magic extracts something else, so Netgen has no match for the device of the schematic:

- **`sg13_moscap_n`, `sg13_moscap_p`, `sg13_moscap_n_m2`.** A `sg13_lv_nmos` or `sg13_lv_pmos` with source, drain and bulk on one net.
- **`sg13_svaricap`, `sg13_svaricap_r90`.** Two lines `N0 G1 W sg13_hv_svaricap l=0.3u w=3.915u` and `N1 G2 W ...`, one per gate, instead of one device with four terminals. Netgen reads no device from them and ends with `has no elements and/or nodes.  Not checked.`
- **`sg13_diodevdd_*`, `sg13_diodevss_*`.** An empty subcircuit.
- **`sg13_nmoscl_2`, `sg13_nmoscl_4`.** The fingers as single `sg13_hv_nmos` transistors, 0.36 um long.

The Magic PEX steps pass on these cells, since they only check that every port reaches something, but the netlists hold the same devices: no ESD diode and a transistor for a MOS capacitor.

Upstream: [iic-jku/IHP-Open-PDK#68](https://github.com/iic-jku/IHP-Open-PDK/issues/68)

## KLayout LVS confuses the terminals of a rotated flat varactor

`KNOWN_FAILS` entry: `sg13_svaricap_r90:klayout-lvs`

The extractor of the KLayout LVS deck sorts the gates of the `SVaricap` by their position in the layout and not by the device. In a flat layout that is rotated by 90 or 180 degrees or mirrored at one of two axes, G1 and G2 change places. `sg13_svaricap_r90` is the right cell `sg13_svaricap`, flattened and rotated by 90 degrees, and KLayout reports `Netlists don't match`. The same rotation of the instance of the PCell in a hierarchical layout matches.

Upstream: [iic-jku/IHP-Open-PDK#100](https://github.com/iic-jku/IHP-Open-PDK/issues/100) (finding 3), corrected by [IHP-GmbH/IHP-Open-PDK#1472](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/1472), which is not merged yet

## KLayout LVS does not compare `m` of the MOS capacitors

`KNOWN_FAILS` entry: `sg13_moscap_n_m2:klayout-lvs`

`KNOWN_FALSE_PASSES` entry: `sg13_moscap_n_m_mismatch:klayout-lvs`

The parameter `m` of `sg13_moscap_n` and `sg13_moscap_p` is lost on the way to the comparison. Two capacitors in parallel do not match the schematic with `m=2` that they belong to (`sg13_moscap_n_m2`), and one capacitor matches the same schematic (`sg13_moscap_n_m_mismatch`), so half of the capacitance can be missing without an error. The varactor has the same problem.

Upstream: [iic-jku/IHP-Open-PDK#100](https://github.com/iic-jku/IHP-Open-PDK/issues/100) (finding 2), corrected by [IHP-GmbH/IHP-Open-PDK#1475](https://github.com/IHP-GmbH/IHP-Open-PDK/pull/1475), which is not merged yet

## KLayout LVS does not notice a missing bond pad

`KNOWN_FALSE_PASSES` entry: `sg13_lv_nmos_tap_no_bondpad:klayout-lvs`

The symbol `bondpad` writes a line into the LVS netlist (`XX1 D bondpad`), but the KLayout LVS deck extracts no bond pad. The comparison drops the one of the schematic without an error, and a layout without the pad matches.

Upstream: [iic-jku/IHP-Open-PDK#100](https://github.com/iic-jku/IHP-Open-PDK/issues/100) (finding 11)

## gdscheck and KLayout do not agree on the channel length of the ESD clamps

`KNOWN_FAILS` entries: `sg13_nmoscl_2:gdscheck-drc`, `sg13_nmoscl_4:gdscheck-drc`, `sg13_nmoscl_2_model:gdscheck-drc`

The transistors of `nmoscl_2` and `nmoscl_4` are 0.36 um long. gdscheck checks them against the 0.45 um of a 3.3 V NFET and reports Gat.a3 (24 and 48 markers). The KLayout deck has the same rule and leaves the clamps out (`ext_outside(nmoscl...)` in `rule_decks/sg13cmos5l_maximal.drc`). The layout rules have the 0.45 um of the NFET as Gat.a2, and no exception for the clamps. So the decks disagree, and it is not clear what the rule is meant to say about the clamps. The entries expect the PCell of the PDK to be right.

Upstream: [iic-jku/IHP-Open-PDK#101](https://github.com/iic-jku/IHP-Open-PDK/issues/101) (finding 41)
