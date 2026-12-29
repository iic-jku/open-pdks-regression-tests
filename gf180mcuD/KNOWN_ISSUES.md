# Known Issues

Every entry of `KNOWN_FAILS` and `KNOWN_FALSE_PASSES` in the [Makefile](Makefile) has a section here. Remove both once the tool is fixed: the regression then reports the step as `UNEXPECTED PASS` (a known fail that passes) or `UNEXPECTED FAIL` (a known false pass that catches the error now) and fails.

Observed on the IIC-OSIC-TOOLS nightly image of 2026-10-22 (digest `sha256:4d34e47a6121`) with KLayout 0.30.12, Magic 8.3.685 and Netgen 1.5.325, PDK open_pdks `1689ac3`. Line numbers refer to the files of that PDK version: the Magic tech file `libs.tech/magic/gf180mcuD.tech` and the KLayout rule decks under `libs.tech/klayout/tech/`.

The LVS entries are for a `sak-lvs.sh` that fails Magic + Netgen LVS on property errors. With the `sak-lvs.sh` of the image above, `magic-lvs` of the four small diode cells in [EXPECTED_FAILS.md](EXPECTED_FAILS.md) is a `FALSE PASS`. The `klayout-lvs` entries are for a `sak-lvs.sh` that sets the deck switches `combine` and `top_lvl_pins` ([iic-jku/IIC-OSIC-TOOLS#491](https://github.com/iic-jku/IIC-OSIC-TOOLS/pull/491)). With an older one `klayout-lvs` of `gf180_sc_diode`, `gf180_nfet_03v3_nf4` and `gf180_pfet_03v3_nf3` fails.

KLayout DRC and gdscheck DRC pass on every cell that is not broken on purpose. Every `magic-drc` entry is a cell both pass and Magic does not.

## KLayout LVS fails on `gf180_nfet_03v3_tap_nostrap`

`KNOWN_FAILS` entry: `gf180_nfet_03v3_tap_nostrap:klayout-lvs`

The `Bulk Tie` option of the `gf180mcu` `nfet` PCell butts the P+ tie against the source. COMP is silicided, so source and bulk are one net, and the schematic says so (bulk tied to the source, pins D, S and G). The cell leaves out the Metal1 strap between the source contact and the tie contact that `gf180_nfet_03v3_tap` has, so the butted junction is the only connection.

Magic + Netgen LVS joins the two and passes: its tech file connects butted N+ and P+ diffusion since [open_pdks#492](https://github.com/fossi-foundation/open-pdks/issues/492). The KLayout deck does not: it derives `nsd` and `ptap` as separate layers and connects each of them only to `contact` (`rule_decks/general_connections.lvs`), never to each other. The extracted transistor then has its bulk on `SUB` instead of on the source, and the netlists do not match.

The cell exists to show this. Once the deck connects butted diffusions, the step passes and the entry has to go.

## Magic + Netgen LVS fails on `gf180_nfet_03v3_tap_poly2pin`

`KNOWN_FAILS` entry: `gf180_nfet_03v3_tap_poly2pin:magic-lvs`

The cell is `gf180_nfet_03v3_tap` with the gate pin as a text on `Poly2_Label` (30/10) over the gate poly, instead of on `Metal1_Label`. The label layers of the design manual are meant for this (section 4.1, note 6), and KLayout LVS passes the cell. Magic's GDS import reads 30/10 into `POLYTXT` (line 2600) and keeps it with `labels POLYTXT text` (line 2025), while it reads the metal label layers as ports (`labels MET1TXT port`, line 2315). The gate net is named G but is no port, and Netgen reports `(no pin, node is G)` and `Top level cell failed pin matching.`

The PEX steps pass, but the three `magic-pex` netlists have no gate pin: they write `.subckt gf180_nfet_03v3_tap_poly2pin_pex D S`, where kpex writes `D G S`. `scripts/check_pex_ports.py` checks the ports a netlist declares, not the ones it should have, and `scripts/check_pex_modes.py` compares two netlists that both lack G.

`gf180_nfet_03v3_tap`, the same cell with the gate pin on Metal1, passes every step.

## Magic + Netgen LVS fails on `gf180_cap_pmos_03v3_b` and `gf180_cap_pmos_06v0_b`

`KNOWN_FAILS` entries: `gf180_cap_pmos_03v3_b:magic-lvs`, `gf180_cap_pmos_06v0_b:magic-lvs`

The p-type MOS varactor is a P+ gate area over a P+ substrate tap: the KLayout deck derives it as `pgate_lv_base.and(ptap)` (`rule_decks/moscap_derivations.lvs`), and Magic's own device line agrees, `device subcircuit cap_pmos_03v3_b pvaractor *ppdiff`, with the substrate diffusion `ppdiff` as its terminal.

Magic's GDS import does not produce that diffusion. The `import` style defines `pfetarea` as COMP and Poly2 without Nplus and then paints Nwell over it (`layer nwell pfetarea grow 310`, "Always force nwell under pfet"). The diffusion next to the gate therefore comes in as `pdiffc` (`mvpdiffc` at 6 V) instead of `psc`, the `pvaractor` has no `ppdiff` terminal, and the extracted subcircuit is empty. Netgen reports `has no elements and/or nodes. Not checked.`

KLayout LVS extracts both devices and passes.

## KLayout LVS fails on `gf180_cap_nmos_03v3_nofmt`

`KNOWN_FAILS` entry: `gf180_cap_nmos_03v3_nofmt:klayout-lvs`

The cell is `gf180_cap_nmos_03v3` without the `lvs_format` work-around on the instance (see [FINDINGS.md](FINDINGS.md), "Passive symbols and the KLayout deck"). The `gf180mcu_fd_pr` symbol then writes a subcircuit call into the CDL netlist:

```
XC1 C0 C1 cap_nmos_03v3 c_width=1u c_length=1u
```

The KLayout deck extracts the device as `C$1 C0 C1 4.4e-15 cap_nmos_03v3 A=1P P=4U` and reads schematic capacitors only as `C` elements with `W`/`L` (`SubcircuitModelsReader` in `rule_decks/custom_classes.lvs`), so the netlists do not match. Magic + Netgen LVS reads the SPICE netlist, which is the same with and without the work-around, and passes.

The cell exists to show this. Once the PDK symbols carry an `lvs_format`, or the deck reads the subcircuit form, the step passes and the entry has to go.

## Magic + Netgen LVS fails on `gf180_diode_nw2ps_03v3`, `gf180_diode_nw2ps_06v0`, `gf180_diode_dw2ps` and `gf180_diode_pw2dw`

`KNOWN_FAILS` entries: `gf180_diode_nw2ps_03v3:magic-lvs`, `gf180_diode_nw2ps_06v0:magic-lvs`, `gf180_diode_dw2ps:magic-lvs`, `gf180_diode_pw2dw:magic-lvs`

The extract section of the Magic tech file (`libs.tech/magic/gf180mcuD.tech`, lines 4174-4179) defines diodes only for `diode_pd2nw_03v3`, `diode_nd2ps_03v3`, `diode_pd2nw_06v0`, `diode_nd2ps_06v0`, `diode_nd2ps_06v0_nvt` and `sc_diode`. There is no device line for the Nwell-to-substrate diodes `diode_nw2ps_*` or for the deep Nwell diodes `diode_dw2ps` and `diode_pw2dw`. The extracted subcircuit is empty and Netgen reports `has no elements and/or nodes. Not checked.`

KLayout LVS extracts `diode_nw2ps_03v3`/`_06v0` and passes on those two cells.

## KLayout LVS fails on `gf180_diode_dw2ps` and `gf180_diode_pw2dw`

`KNOWN_FAILS` entries: `gf180_diode_dw2ps:klayout-lvs`, `gf180_diode_pw2dw:klayout-lvs`

The KLayout deck extracts these diodes under names with a voltage suffix, `diode_dw2ps_03v3`/`_06v0` and `diode_pw2dw_03v3`/`_06v0` (`rule_decks/diode_extraction.lvs`, lines 179, 187, 197 and 206). The ngspice models and the `gf180mcu_fd_pr` symbols have no suffix: `.model diode_dw2ps`, `.model diode_pw2dw`, `diode_dw2ps.sym`, `diode_pw2dw.sym`. The extracted device, for example `D$1 A C diode_dw2ps_03v3 A=3.23P P=7.2U`, matches the schematic device `D1 A C diode_dw2ps area='1.7u * 1.9u' ...` in terminals and area, but not in its device class, and LVS fails.

## Magic + Netgen LVS fails on `gf180_nplus_s`, `gf180_pplus_s` and `gf180_nwell`

`KNOWN_FAILS` entries: `gf180_nplus_s:magic-lvs`, `gf180_pplus_s:magic-lvs`, `gf180_nwell:magic-lvs`

The Magic tech file extracts these resistors from the tile types `rnds`, `rpds` and `rnw` (lines 4162, 4163 and 4166), but its GDS import (`cifinput` style `import`) has no rule that produces them: there is `layer ndiffres` and `layer pdiffres` for the salicide-blocked diffusion resistors (lines 1640 and 1801), but no `ndiffsilicide`, `pdiffsilicide` or `rnwell`. The resistor body imports as plain diffusion or Nwell, both ends end up on one net, the extracted cell has no device and one pin fewer, and Netgen reports `(no matching pin)` for `R0`.

KLayout LVS extracts all three and passes.

## Magic + Netgen LVS and Magic DRC fail on `gf180_sc_diode`

`KNOWN_FAILS` entries: `gf180_sc_diode:magic-lvs`, `gf180_sc_diode:magic-drc`

The cell is kept as a finding: the `gf180mcu` `sc_diode` PCell, the KLayout deck and Magic disagree on what the Schottky diode is. The PCell draws the anode, 0.62 x 1.0 um of COMP without implant, between two N+ cathode stripes with a 0.28 um gap on each side, all under the Schottky marker (241/0) in DNWELL. The schematic follows that geometry: one `sc_diode` with the anode area, `r_w=0.62u r_l=1u`.

- **KLayout** (`rule_decks/diode_extraction.lvs`, lines 209-224) takes the marker as the P terminal and each cathode stripe as an N terminal and extracts two diodes, `D$1 A C sc_diode A=0.36P P=2.72U` and `D$2` alike: the areas are those of the cathode stripes. Since [iic-jku/IIC-OSIC-TOOLS#491](https://github.com/iic-jku/IIC-OSIC-TOOLS/pull/491) `sak-lvs.sh` sets the deck's `combine` switch, which folds the two into one diode, and KLayout LVS passes because it does not compare the diode area (see below). The pass says nothing about the extracted area.
- **Magic** builds `schottky` as `SCHOTTKY and DIFF` without implants, then `grow 140` / `shrink 140` (`libs.tech/magic/gf180mcuD.tech`, line 1598), which closes exactly the 0.28 um gaps. It extracts three diodes: `D0 A C sc_diode area=0.18p` and two more, `area=0.28p` each, whose anodes are the gaps, on nets of their own.

The PDK has neither a Magic generator nor an LVS test case for this device.

The layout meets the Schottky rules SK.1 to SK.17 of the [design manual, section 10.14](https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_10_14.html), measured on the drawn geometry. The anode is 0.62 um wide (SK.16, minimum and maximum 0.62 um) and 0.28 um from each cathode COMP (SK.5, minimum and maximum 0.28 um). DNWELL encloses the anode by 1.40 um (SK.9, minimum 1.4 um), and the marker is 3.7 um from the nearest PCOMP (SK.10, minimum 0.8 um). The manual also defines the device: for LVS, the diode area is the COMP under the marker without N+ and P+ implant. The PCell and the schematic follow that definition and both extractions do not. The two Magic steps stay in `KNOWN_FAILS`, and KLayout LVS passes only because it compares no diode area.

Upstream: the open draft [gf180mcu_fd_pv#37](https://github.com/fossi-foundation/globalfoundries-pdk-libs-gf180mcu_fd_pv/pull/37) changes the KLayout extraction: the COMP without Nplus under the marker becomes the P terminal and, inside a DNWELL, the DNWELL the N terminal. Not tested on this cell.

KLayout DRC passes the cell, Magic DRC does not. It reports `Both LV and MV devices cannot be in the same deep N-well (DN.11)` over the whole DNWELL, although the cell has one device and no Dualgate, and `Diffusion spacing < 0.28um (DF.3a)` in a band 0.10 um wide at x = 1.04 to 1.14 um. That band lies inside the anode COMP (x = 0.64 to 1.26 um), where the layout has no diffusion edge. Why Magic reports either is not known.

## KLayout LVS does not extract a bipolar transistor under a MIM capacitor

`KNOWN_FAILS` entry: `gf180_combined_cmim_ontop:klayout-lvs`

`gf180_combined_cmim_ontop` is `gf180_combined` with its 46 x 46 um MIM capacitor over all devices instead of beside them, one of them the NPN of `gf180_npn_00p54x02p00`. The KLayout deck takes every BJT under the top plate of MIM option B (`FuseTop`, 75/0) out of the extraction: `bjt_exclude = dualgate.join(poly2).join(resistor).join(esd).join(sab).join(fusetop)` (`lvs/rule_decks/bjt_derivations.lvs`, lines 30-31), and emitter, base and collector are derived `.not(npn_exclude)` (lines 42-44, the PNP layers `.not(pnp_exclude)` at lines 82-84). The extracted netlist has 15 of the 16 devices, the NPN is missing. kpex has the same rule in its own copy of the deck, so its netlists of the cell lack the NPN too (kpex 0.16.3). A 20 x 20 um MIM over `gf180_npn_00p54x02p00`, `gf180_npn_05p00x05p00` or `gf180_pnp_10p00x00p42` alone drops the BJT in the same way (tested in cells outside the regression).

KLayout DRC has no rule against a BJT under a MIM capacitor and passes the cell. Magic + Netgen LVS extracts all 16 devices and passes. `gf180_combined`, with the same schematic and the MIM beside the devices, passes KLayout LVS.

## KLayout LVS, and kpex up to 0.15.0, cut Via2 and Via3 under a MIM capacitor

This is a second reason why `gf180_combined_cmim_ontop:klayout-lvs` fails, and up to kpex 0.15.0 it breaks the `klayout-pex` netlists of the cell. The deck derives `via2_n_cap` and `via3_n_cap` without the area under the top plate (`.not(fusetop)`, `lvs/rule_decks/general_derivations.lvs`, lines 75 and 81). With MIM option B nothing connects the vias left out, although only the Via4 belongs to the capacitor, so a net that changes between Metal2, Metal3 and Metal4 under the MIM is split. kpex had the same lines in its own copy of the deck up to 0.15.0, and its netlists of `gf180_combined_cmim_ontop` leave 16 device terminals alone on internal nets, for example both ends of the resistor `X$8 \$21 \$22 VSS ppolyf_u_1k` (kpex 0.15.0). kpex 0.16.3 keeps the lower vias under a MIM of option B ([iic-jku/kpex#803](https://github.com/iic-jku/kpex/pull/803)): its C-coupled netlist of the cell has the 9 nets of the schematic, against 29 with 0.15.0.

The three `klayout-pex` steps pass all the same, so they are in no list: every port still reaches a device, and up to kpex 0.15.0 the two netlists `scripts/check_pex_modes.py` compares have the same gaps. Do not simulate the kpex netlists of this cell with any kpex version: from 0.16.3 on the wiring is whole, but the NPN is still missing (section above). With Via2 and Via3 connected under the MIM, the KLayout deck of the PDK gives the same wiring without the NPN (tested on a copy of the deck outside the regression). Magic extracts the cell right with `magic-pex1` and `magic-pex2`.

Upstream: [gf180mcu_fd_pv#75](https://github.com/fossi-foundation/globalfoundries-pdk-libs-gf180mcu_fd_pv/issues/75) and [iic-jku/kpex#802](https://github.com/iic-jku/kpex/issues/802)

## Magic DRC measures PP.8a and NP.8a on an implant of its own

`KNOWN_FAILS` entries: `gf180_cap_nmos_03v3:magic-drc`, `gf180_cap_nmos_03v3_nofmt:magic-drc`, `gf180_cap_nmos_06v0:magic-drc`, `gf180_cap_pmos_03v3:magic-drc`, `gf180_cap_pmos_06v0:magic-drc`, `gf180_diode_dw2ps:magic-drc`, `gf180_diode_pw2dw:magic-drc`, `gf180_nfet_03v3_mintap:magic-drc`, `gf180_diode_nw2ps_03v3:magic-drc`, `gf180_diode_nw2ps_06v0:magic-drc`, `gf180_diode_pd2nw_03v3:magic-drc`, `gf180_diode_pd2nw_06v0:magic-drc`, `gf180_npolyf_u:magic-drc`, `gf180_ppolyf_u:magic-drc`, and `gf180_dnwell_inv:magic-drc` (together with the contact issue below)

Magic reports `Minimum PPLUS area >= 0.35um^2 (PP.8a)` or `Minimum NPLUS area >= 0.35um^2 (NP.8a)` at small taps. It does not check the drawn Nplus and Pplus. Its DRC rebuilds the implant from the diffusion types (`templayer check_pplus` and `check_nplus` in `style drc` of the cifoutput section, lines 1407-1419): device diffusion grows by 0.16 um, tap diffusion (`psd`, `nsd`) by only 0.02 um (`bloat-or *psd,*mvpsd * 20`). Then it checks the area (`cifarea check_pplus 350000`, lines 2811-2812). A 0.46 um tap thus counts as a 0.50 um square, 0.25 um^2. The drawn implant of every reported tap has 0.60 to 0.76 um^2. KLayout DRC checks PP.8a and NP.8a on the drawn layers and reports nothing.

`gf180_nfet_03v3_mintap` shows it on its own: the NMOS of `gf180_nfet_03v3_ring` with a single tap as B instead of the guard ring, as small as the rules allow, 0.46 um of COMP (`DF.9`) in a 0.78 um square of Pplus (0.61 um^2).

Upstream: [open-pdks#626](https://github.com/fossi-foundation/open-pdks/issues/626)

## Magic DRC merges contacts up to 0.29 um apart

`KNOWN_FAILS` entries: `gf180_dnwell_nmos:magic-drc`, `gf180_dnwell_inv:magic-drc`, `gf180_nfet_03v3_ring_cogap:magic-drc`

Magic reports `Diffusion contact width < 0.23um (CO.1 + 2 * CO.6)` at the corners of guard rings. Its GDS import builds the diffusion contact types from the contact cuts with `grow 145` and `shrink 140` (`nsc` at lines 2108-2116, `psc` alike), which merges cuts up to 0.29 um apart into one shape. Where the cuts of a ring column and a ring row sit offset at a corner, the merged shape has notches narrower than 0.23 um, and Magic reports them as contact width. The GF180MCU rule CO.2a asks for 0.25 um between contacts.

`gf180_nfet_03v3_ring_cogap` is `gf180_nfet_03v3_ring` with the end contacts of both side columns moved to 0.29 um from the corner contacts of the top and bottom rows. Magic reports 15 markers. With the end contacts 0.29 um from the corners, every ring type tested fails Magic DRC (the inner and the outer ring of the deep Nwell cells, the rings of `gf180_nfet_03v3_ring` and `gf180_pfet_03v3_ring`). At 0.30 or 0.37 um, or without the end contacts, none does. KLayout DRC passes all of them.

## Magic DRC reports DF.8 at every NPN

`KNOWN_FAILS` entries: `gf180_npn_00p54x02p00:magic-drc`, `gf180_npn_00p54x04p00:magic-drc`, `gf180_npn_00p54x08p00:magic-drc`, `gf180_npn_00p54x16p00:magic-drc`, `gf180_npn_05p00x05p00:magic-drc`, `gf180_npn_10p00x10p00:magic-drc`

The NPN cells are the fixed layouts of the PDK. Magic reports `P-well must surround N-diffusion inside deep N-well by 0.43um (DF.8)` once in each (`cifmaxwidth ndiff_missing_pwell 0`, lines 2806-2807). In every one of them the emitter lies 0.90 um inside the LVPWELL, more than the 0.43 um (3.3 V) or 0.60 um (5/6 V) the rule asks for. KLayout DRC passes all six. Why Magic misses the LVPWELL is not known.

## Magic DRC lists errors of a PCell only once it has checked that cell

`KNOWN_FAILS` entries: `gf180_combined:magic-drc`, `gf180_combined_cmim_ontop:magic-drc` (both cells also contain an NPN, a deep Nwell cell and a MOS capacitor of the sections above)

The combined cells place single cells of this directory as instances, so their PCells sit two levels below the top cell. There Magic reports errors that `sak-drc.sh -m` of the images up to `2026.12` did not report on the single cell, where the PCell is a direct child of the top cell:

| PCell | Magic DRC markers in the combined cells |
| --- | --- |
| `diode_nd2ps_03v3` | `CO.4` 8, `PP.8a` 3, `P-diffusion and N-ohmic must be over N-well or deep N-well` 1 |
| `diode_pd2nw_03v3` | `NP.8a` 3 |
| `npolyf_u`, `ppolyf_u` | `PP.8a` 3 each |
| `ppolyf_u_1k` | `PRES/LRES/HRES.7` 2 |
| `cap_nmos_03v3` | `CO.1 + 2 * CO.6` 2 |
| `dnwell_nmos` | `CO.1 + 2 * CO.6` 5 more than in the single cell |

The single cell was the odd case: the PCell loaded on its own as the top cell gets the same markers (12 for `diode_nd2ps_03v3`), and so do the single cell placed one level deeper and a copy flattened with KLayout, all without any wiring. A synthetic Metal1 width error is reported at every depth, so Magic does check the lower levels. KLayout DRC passes all of these. None of the markers is a real error, measured on the drawn geometry of `gf180_combined` against the rule texts of the KLayout deck and the GF180MCU design manual:

- `CO.4` and `P-diffusion and N-ohmic must be over N-well or deep N-well` at the P+ tap of `diode_nd2ps_03v3`: see "Magic DRC takes P+ taps in the P-well for P-diffusion" below.
- `PP.8a`, `NP.8a`: the drawn implant of every reported tap has 0.60 to 0.76 um^2 (0.35 um^2), see the PP.8a/NP.8a section above.
- `CO.1 + 2 * CO.6`: in `dnwell_nmos` at the ring corners, contacts 0.29 um apart (CO.2a: 0.25 um), see "Magic DRC merges contacts up to 0.29 um apart", and in `cap_nmos_03v3` at a single contact of 0.22 x 0.22 um (CO.1: 0.22 um).
- `PRES/LRES/HRES.7` at `ppolyf_u_1k`: see "Magic DRC wants the contacts of poly resistors at an exact position" below.

`drc check` only queues the subcells, so on a single cell, whose PCell holds all the shapes, `drc listall why` came back empty before Magic had checked the PCell. Since [iic-jku/IIC-OSIC-TOOLS#588](https://github.com/iic-jku/IIC-OSIC-TOOLS/pull/588) (tag `2027.01`), `sak-drc.sh -m` runs `drc catchup` when the first list is empty, and the 14 single cells with such a PCell fail like the combined cells. They are in the sections on PP.8a and NP.8a above and on P+ taps, CO.3 and poly resistor contacts below. With an image up to `2026.12` these 14 entries are an `UNEXPECTED PASS`. Why the first list of the combined cells already holds the errors of their PCells is not known.

## Magic DRC takes P+ taps in the P-well for P-diffusion

`KNOWN_FAILS` entries: `gf180_diode_nd2ps_03v3:magic-drc`, `gf180_diode_nd2ps_06v0:magic-drc`, `gf180_cap_pmos_03v3_b:magic-drc`, `gf180_cap_pmos_06v0_b:magic-drc`

The P+ COMP of these cells lies in the P-well, where it is a tap. When Magic reads the GDS (`libs.tech/magic/gf180mcuD-cifin.tech`), it gives the contacts on it the type of a contact on P-diffusion:

- `gf180_diode_nd2ps_*`: the tap is read as `psubdiff`, but its contact as `pdiodec`, since the layer `pdic` takes every contact on P+ COMP under the diode marker (115/5), also one on the tap. Magic then reports `CO.4` (8 markers), because `pdiodec` has no P-diode around it, and on the 3.3 V cell also `P-diffusion and N-ohmic must be over N-well or deep N-well`. The drawn COMP overlaps the contact by 0.07 um (CO.4: 0.07 um), and no rule asks for an Nwell at a substrate tap. The `PP.8a` markers are those of the PP.8a/NP.8a section above, the drawn Pplus has 0.60 um^2.
- `gf180_cap_pmos_*_b`: the contacts are read as `pdiffc` (`mvpdiffc` on the 6 V cell), and the COMP between them and the gate gets no type at all. On the 3.3 V cell Magic also paints an `nwell` that the layout does not have. The markers follow from the missing diffusion: `CO.4`, `PL.4`, `P-Ohmic overhang of Varactor < 0.32um (FIXME)`, `PP.8a`, `DF.3a`, `P-diffusion and N-ohmic must be over N-well or deep N-well`, and on the 3.3 V cell `DF.7`. The drawn layout has one COMP of 1.88 x 1.00 um (no spacing for `DF.3a`), which overlaps the contacts by 0.07 um (CO.4: 0.07 um) and extends 0.44 um beyond the gate on both sides. The gate extends 0.46 um beyond the COMP (PL.4: 0.22 um), and the Pplus has 3.21 um^2 (PP.8a: 0.35 um^2).

Observed with Magic 8.3.715 and the PDK of the image `2026.12`.

Upstream: [open-pdks#626](https://github.com/fossi-foundation/open-pdks/issues/626)

## Magic DRC does not count the resistor body as poly around a contact

`KNOWN_FAILS` entries: `gf180_npolyf_s:magic-drc`, `gf180_ppolyf_s:magic-drc`

Magic reports `Poly overlap of contact < 0.065um (CO.3)` 14 times, all at the edges of the two contacts that face the resistor. The body of these salicided resistors begins right at the contact (`RES_MK`, 110/5, from x = 0 to 1 um, contact edges at x = 0 and 1 um). Magic reads the poly under `RES_MK` as `npolysilicide` or `ppolysilicide`, and its rule `surround pc/a *poly 65` accepts no resistor type next to the contact. The drawn Poly2 is one box of 1.58 x 1.00 um that runs through from contact to contact, and overlaps them by 0.07 um at the ends (CO.3: 0.07 um) and 0.39 um at the sides.

Upstream: [open-pdks#626](https://github.com/fossi-foundation/open-pdks/issues/626)

## Magic DRC wants the contacts of poly resistors at an exact position

`KNOWN_FAILS` entries: `gf180_ppolyf_u_1k:magic-drc`, `gf180_ppolyf_u_1k_6p0:magic-drc`

Magic reports `Unsalicided resistor spacing to poly contact must be 0.22um (PRES/LRES/HRES.7)` twice, once per contact. The contacts are 0.25 um from the salicide block. The design manual has `HRES.8` "Space from salicide block to contact on Poly2 resistor" 0.22 um, without Min or Max, and section 3.7 says "All dimensions in this document are considered minimum unless otherwise stated." Magic checks the contact for an exact position, for HRES, LRES and PRES alike: since [open_pdks `6334365`](https://github.com/fossi-foundation/open-pdks/commit/6334365) (2026-11-14), `res_no_cont` (`libs.tech/magic/gf180mcuD-cifout.tech`) wants a contact that touches the line 0.22 um from the salicide block, and `res_cont_space_min` allows none closer. The marker covers the poly from the resistor to that line, 0.32 x 1.00 um, and the contact begins 0.03 um beyond it. The `ppolyf_u` and `npolyf_u` PCells put their contacts at exactly 0.22 um, the `ppolyf_u_high_Rs` PCell at 0.25 um. Observed with Magic 8.3.719 and open_pdks `18519922`.

Upstream: [open-pdks#626](https://github.com/fossi-foundation/open-pdks/issues/626)

## Magic full-RC PEX joins a P-well inside a deep Nwell to the substrate

`KNOWN_FAILS` entries: `gf180_dnwell_nmos:magic-pex3`, `gf180_dnwell_inv:magic-pex3`, `gf180_npn_00p54x02p00:magic-pex3`, `gf180_npn_00p54x08p00:magic-pex3`, `gf180_npn_00p54x16p00:magic-pex3`, `gf180_npn_05p00x05p00:magic-pex3`, `gf180_npn_00p54x04p00:magic-pex3`, `gf180_npn_10p00x10p00:magic-pex3`, `gf180_combined:magic-pex3`, `gf180_combined_cmim_ontop:magic-pex3`

In these cells a P-well lies isolated inside a DNWELL: the LVPWELL of the NMOS in the `gf180_dnwell_*` cells, tied to its source S, and the base of the NPN. `magic-pex2` keeps it on its own net, `X0 S G D S nfet_03v3` in `gf180_dnwell_nmos` and `X0 C B E S npn_00p54x02p00`. Full-RC extraction (`magic-pex3`) joins it to the substrate. In the six NPN cells the base lands on the substrate pin S and the substrate terminal on `VSUBS`, which is no port (`X0 C S E VSUBS npn_00p54x02p00`), and the netlist declares no port B. The netlist of `gf180_dnwell_nmos` declares no port VSS, and in `gf180_dnwell_inv` S and VSS are one net through resistors. `scripts/check_pex_modes.py`, which compares the full-RC netlist with the C-coupled one, fails the steps, for example with `port B of ... is missing`. `scripts/check_pex_ports.py` passes them, since it checks the ports a netlist declares. Observed with Magic 8.3.715. The kpex 2.5D engine (`klayout-pex3`) keeps the P-well on its own net and passes all ten cells, so the entries are Magic's alone.

In `gf180_combined` and `gf180_combined_cmim_ontop` seven device terminals share an internal net, the node `w_616_616#` of the C-coupled netlist (the base of the NPN, a source/drain terminal of `nfet_03v3`, `nfet_05v0`, `nfet_06v0_nvt` and `pfet_05v0`, and one terminal of each of the two diodes). In the full-RC netlist of `magic-pex3` this net reaches VSS through resistors. Every port keeps an element, so only `scripts/check_pex_modes.py` reports it. Both cells contain `gf180_dnwell_nmos` and `gf180_npn_00p54x02p00`. Whether the short runs through one of their isolated P-wells is not tested.

## Magic DRC does not check NAT.6

`KNOWN_FALSE_PASSES` entry: `gf180_nfet_06v0_nvt_ring_nat:magic-drc`

NAT.6 is "Two or more COMPs if connected to different potential are not allowed under same NAT layer". Magic keeps no NAT layer of its own: its GDS import reads NAT only to tell native transistors and diodes from regular ones (`and NAT` and `and-not NAT` in the `layer` rules of the import style), so it cannot see which COMPs share one NAT shape. Its NAT rules are a spacing from native diffusion to a tap (line 2822, labelled `NAT.5 + NAT.6`) and the poly overhang of a native transistor (line 2852). `gf180_nfet_06v0_nvt_ring_nat` has NAT over its guard ring (see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)): KLayout reports `NAT.6` twice, Magic nothing.

## KLayout and Magic check MIMTM.10 only at the top plate

`KNOWN_FALSE_PASSES` entries: `gf180_cap_mim_2f0fF_via3:klayout-drc`, `gf180_cap_mim_2f0fF_via3:magic-drc`

MIMTM.10 reads "(a) There cannot be any Vian-2 touching MIM bottom plate Metaln-1. (b) MIM bottom plate Metaln-1 can only be connected through the higher Via (Vian-1)." For MIM option B on Metal5 the bottom plate is Metal4, Vian-2 is Via3 and Vian-1 is Via4. KLayout and Magic check the rule only at the top plate:

- KLayout: `topmin1_via.and(topmin1_metal.and(fusetop))` (`drc/rule_decks/mim_b.rb`, line 122), a Via3 inside the top plate (`FuseTop`).
- Magic: `spacing via3 *mimcap 50 touching_illegal` (lines 3191-3192), a Via3 within 0.05 um of the capacitor.

`gf180_cap_mim_2f0fF_via3` connects the bottom plate from a Metal4 tab through a Via3 1.5 um outside the top plate, down to a Metal3 pin (see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)). Both steps pass it. The checks themselves work: with the Via3 under the top plate, KLayout reports `MIMTM.10` once and Magic `MIMTM.10` eight times. The same tab with a Via4 up to Metal5 passes every step (both tested in cells outside the regression).

gdscheck checked the same region as KLayout up to 0.2.1 and reports `MIMTM.10` on the cell since 0.2.2 ([gdscheck#65](https://github.com/aesc-silicon/gdscheck/issues/65)).

## `sak-lvs.sh` turns off the check of the top-level pin names in KLayout LVS

`KNOWN_FALSE_PASSES` entries: `gf180_balun_mres_swap:klayout-lvs`, `gf180_ind_mres_swap:klayout-lvs`

`sak-lvs.sh` runs the deck with `check_ports=false`: with the check on, the deck needs a labelled layout net for every schematic port and always names the substrate SUB (comment in `sak-lvs.sh`). Without it, `compare` pairs the top-level pins by the circuit around them, not by name, and passes `gf180_balun_mres_swap`, whose S1 and CT labels are swapped. Magic + Netgen LVS pairs the pins by name and catches it. Observed on the IIC-OSIC-TOOLS nightly of 2026-11-30 (KLayout 0.30.14, Magic 8.3.709, Netgen 1.5.334, PDK open_pdks `2fdf40d`). `gf180_ind_mres_swap`, whose LA and LB labels are swapped, passes the same way since [gf180mcu_fd_pv#63](https://github.com/fossi-foundation/globalfoundries-pdk-libs-gf180mcu_fd_pv/pull/63) connects Metal4 to the Via4 under the top metal. Before that the step failed, as on the good `gf180_ind_mres`. Observed with the LVS deck of gf180mcu_fd_pv `3bc745f` on the gf180mcuD of the nightly of 2026-12-07 (KLayout 0.30.14).

## KLayout LVS does not compare the diode area

`KNOWN_FALSE_PASSES` entries: `gf180_diode_nd2ps_03v3:klayout-lvs`, `gf180_diode_nd2ps_06v0:klayout-lvs`, `gf180_diode_pd2nw_03v3:klayout-lvs`, `gf180_diode_pd2nw_06v0:klayout-lvs`

The four small diode cells have a schematic area 36 % smaller than the drawn diode (see [EXPECTED_FAILS.md](EXPECTED_FAILS.md)), and Magic + Netgen LVS catches it. KLayout LVS passes them. The deck's reader turns the schematic line `D1 A C diode_nd2ps_03v3 area='0.36u * 0.36u ' pj='2*0.36u + 2*0.36u '` into a diode with `A=0 P=0`, the extraction has `A=0.2034 P=1.85`, and the comparison still matches, so area and perimeter of the diode are not compared. The deck (`gf180mcu.lvs` and its `rule_decks`) has no `tolerance` statement for any device.
