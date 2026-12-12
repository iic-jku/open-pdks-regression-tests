# Known Issues

Every entry of `KNOWN_FAILS` and `KNOWN_FALSE_PASSES` in the [Makefile](Makefile) has a section here. Remove both once the tool is fixed: the regression then reports the step as `UNEXPECTED PASS` (a known fail that passes) or `UNEXPECTED FAIL` (a known false pass that catches the error now) and fails.

KLayout DRC and LVS and gdscheck DRC pass on every cell that is not broken on purpose. Every `KNOWN_FAILS` entry is an issue of Magic or of a Magic flow. Of the `KNOWN_FALSE_PASSES` entries one is a Magic issue and two are one issue of the Magic + Netgen LVS flow.

## Magic + Netgen LVS fails on the MOM capacitors

`KNOWN_FAILS` entries: `sg13_cmomi:magic-lvs`, `sg13_cmomf:magic-lvs`

Magic does not extract the MOM capacitors, neither the interdigitated `cap_cmomi` nor the fringe `cap_cmomf`: the Magic tech file has no device for them and does not read their markers (`Recog.mom` 99/39, `Recog.momf` 99/40). The layout netlist keeps the two pins but no device, while the schematic has one, and Netgen ends with `has no elements and/or nodes. Not checked.`

Upstream: [magic#552](https://github.com/RTimothyEdwards/magic/issues/552)

## Magic DRC checks NBL.d without nets

`KNOWN_FAILS` entries: `sg13_combined:magic-drc`, `sg13_combined_wo_rfcmim:magic-drc`, `sg13_combined_wo_rfcmim_sealring:magic-drc`, `sg13_combined_cmim_ontop:magic-drc`, `sg13_combined_cmim_ontop_wo_rfcmim:magic-drc`, `sg13_hv_pmos_tap:magic-drc`, `sg13_lv_pmos_tap:magic-drc`

The IHP rule is "NBL.d: Min. PWell width between nBuLay and NWell (different net) = 2.20". The `ntap1` PCell always draws nBuLay under its NWell, and guard rings can carry nBuLay too. Magic checks the rule by geometry only (`spacing dnwell allnwell 2200 surround_ok`), so it reports an NWell of the same net that overlaps the nBuLay only partly. KLayout checks the rule per net and is clean on these cells. The same problem with "NBL.f: Min. nBuLay space to unrelated P+Activ = 0.50", where Magic reported the P+ source and drain of a PMOS in that NWell, is fixed since IHP-Open-PDK#1340 (`spacing dnwell allpactivetap 500 surround_ok`, P+ taps only), which made `sg13_short1` pass. Both tools do catch a real violation, tested in separate cells: an NWell of another net 2.0 um from the nBuLay, and a substrate tie 0.30 um from it.

## Magic DRC reports nmosi.b and nmosi.d on every `isolbox`

`KNOWN_FAILS` entries: `sg13_dnwell_inv:magic-drc`, `sg13_dnwell_nmos:magic-drc`, `sg13_dnwell_nmos_hier:magic-drc`, `sg13_dnwell_stack_hier:magic-drc`

Magic reads the NWell of the IHP `isolbox` PCell as its own type `isolbox`. The derived layers Magic uses for the nmosi rules (`style drc` in the cifout rules, starting with `pwell_in_dnwell = dnwell and-not nwell`) only count `nwell`, so the whole NWell ring around the isolated PWell is reported as missing (`N-well overlap of deep N-well < 0.62um inside (nmosi.d)`), and nmosi.b fires along the same ring. Other Magic rules do list `nwell,isolbox` together. In these cells the ring overlaps the nBuLay by 0.65 um (nmosi.d asks for 0.62), and KLayout DRC with the extra rules reports no nmosi violation.

## KLayout LVS makes an isolated PWell on an internal net a subcircuit pin

`KNOWN_FAILS` entry: `sg13_dnwell_stack_hier:klayout-lvs`

In the subcell `sg13_dnwell_stack` the isolated PWell of the `isolbox` NMOS is the internal node between the drain of `sg13_lv_nmos_tap` and the source of the isolated NMOS, which is tied to its bulk. It is no port in the schematic. KLayout LVS in deep mode still extracts it as an extra pin of `sg13_dnwell_stack` and passes it up through `sg13_dnwell_stack_pair` to the top cell, where it ends on a net with nothing else on it (IHP-Open-PDK#1428). With `sg13_dnwell_stack_pair` itself as the top cell LVS matches, so the cell places the pair one level below the top, where LVS fails with `No equivalent pin $5 from netlist found in reference netlist` on `sg13_dnwell_stack`. The layout is right otherwise: a schematic that adds the isolated PWell as a sixth pin of `sg13_dnwell_stack` and passes it up through the pair matches. Magic + Netgen LVS compares the flattened layout and passes.

## Magic DRC does not check contacts in substrate taps

`KNOWN_FALSE_PASSES` entry: `sg13_lv_nmos_tap_cnt_c_ptap:magic-drc`

Magic reads a contact in a substrate tap (diffusion tagged `sub!` with the Substrate marker, as every IHP `ptap1` PCell draws it) as its own type `ptapc` (`ptapdiffcont`), not as `psc`. The DRC rules (`libs.tech/magic/ihp-sg13g2-drc.tech`) have no rule for `ptapc` at all, neither directly nor through the aliases that contain it (`allpdiffcontlv`, `allpdiffconthv`): Cnt.a, Cnt.b and Cnt.c are never checked at a substrate tap. `sg13_lv_nmos_tap_cnt_c_ptap` has two contacts 0.04 um inside the tap Activ (Cnt.c asks for 0.07 um). KLayout reports both, Magic reports nothing. The same error at a drain contact (`sg13_lv_nmos_tap_cnt_c`) is caught by Magic.

## Magic + Netgen LVS cannot tell the leads of a coil apart

`KNOWN_FALSE_PASSES` entries: `sg13_ind_lvsres_swap:magic-lvs`, `sg13_line_lvsres_swap:magic-lvs`

Magic extracts every metal resistor as an ideal resistor without a model (`device resistor None rm6 *metal6` and its siblings in `libs.tech/magic/ihp-sg13g2-extract.tech`), so to Netgen a TopMetal1 resistor and a TopMetal2 resistor are the same device. The two `lvsres` of the inductor sit in series on the coil net, Netgen merges them into one resistor between LA and LB (`Merged 1 series devices`), and that resistor has no direction. With LA and LB swapped in `sg13_ind_lvsres_swap`, Netgen still ends with `Circuits match uniquely`. The two TopMetal2 resistors of `sg13_line_lvsres_swap` differ in width, and Magic gives them values of their own, 5.5 and 7.33 mOhm, but Netgen merges them in series all the same and passes that swap too. KLayout keeps one device class per metal, merges no `lvsres` in series (iic-jku/IHP-Open-PDK#81), and catches both swaps. The Magic tech README (`libs.tech/magic/README.md`) says these resistors wait for an `lvsres` model, and IHP-Open-PDK#1121 adds `lvsres` on the KLayout and Xschem side only.

## Not checked at `DRC_LEVEL=macro`: KLayout misses nmosi.c in `sg13_dnwell_inv_nmosi_c`

No list entry. `klayout-drc` runs at `DRC_LEVEL=macro`, which leaves out the IHP extra rules in `sg13g2_maximal.drc`, and nmosi.c is one of them, so the step passes `sg13_dnwell_inv_nmosi_c` legitimately (see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)). With the extra rules (`DRC_LEVEL=regular`) KLayout would still miss it: the deck measures nmosi.c only against `NWell.with_holes`, the isolation ring, not against an NWell inside it, and reports `nmosi.c: 0 error(s)`. Should the regression ever run the extra rules, the step belongs in `KNOWN_FALSE_PASSES`. gdscheck, whose `core` suite includes the extra rules, reports nmosi.c on the cell, so `sg13_dnwell_inv_nmosi_c:gdscheck-drc` is an `EXPECTED_FAILS` entry.
