# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
# Description: Generate the layouts of the device cells of ihp-sg13g2 and ihp-sg13cmos5l that
# hold a single PCell with its pins: MOS capacitors, HV varactor, ESD diodes and clamps, pnpMPA,
# and the copies of them that are broken on purpose.
#
# Run with KLayout in the IIC-OSIC-TOOLS container, once per PDK:
#     klayout -b -r scripts/gen_ihp_device_cells.py -rd pdk=<ihp-sg13g2|ihp-sg13cmos5l> [-rd out=<repo root>]
# Both PDKs register their PCells as library SG13_dev, so one KLayout process can load only one.

import os
import sys

import pya

OUT = globals().get("out") or os.path.join(os.path.dirname(os.path.realpath(__file__)), "..")
PDK = globals().get("pdk")
TECH = {"ihp-sg13g2": "sg13g2", "ihp-sg13cmos5l": "sg13cmos5l"}
assert PDK in TECH, f"set the PDK with -rd pdk=<{'|'.join(TECH)}>"

# GDS layer numbers, the same in both PDKs. Drawing is datatype 0, pin 2, label 25.
M1, M2, M3, TM1, TV2 = 8, 10, 30, 126, 133
PIN = 0.1  # edge of a pin shape in um, it lies inside the metal of the PCell

# PCell, parameters, and its pins as (layer, x, y, name) in um
MOSCAP = {"w": "1u", "l": "1u"}
DEVICES = {
    "moscap_n": ("moscap_n", MOSCAP, [(M1, 0.5, 1.22, "G"), (M1, 0.5, -0.85, "B")]),
    "moscap_p": ("moscap_p", MOSCAP, [(M1, 0.5, -0.22, "G"), (M1, 0.5, 1.7, "B")]),
    "svaricap": ("SVaricap", {"w": "3.74u", "l": "0.3u", "Nx": 1},
                 [(M1, 1.15, 0.14, "G1"), (M1, 0.39, 2.4, "W"), (M1, 1.15, 4.63, "G2"), (M1, 4.4, 0.4, "B")]),
    "pnpMPA": ("pnpMPA", {"w": "0.7u", "l": "2.0u"}, [(M1, 0.0, 0.0, "E"), (M1, -0.915, 0.0, "B"), (M1, 0.0, 2.835, "C")]),
    "diodevdd_2kv": ("esd", {"model": "diodevdd_2kv"}, [(M2, -0.32, 18.5, "PAD"), (M2, 9.15, 19.0, "VDD"), (M1, 4.8, 0.6, "VSS")]),
    "diodevdd_4kv": ("esd", {"model": "diodevdd_4kv"}, [(M2, -0.32, 18.5, "PAD"), (M2, 13.5, 19.0, "VDD"), (M1, 4.8, 0.6, "VSS")]),
    "diodevss_2kv": ("esd", {"model": "diodevss_2kv"}, [(M2, -0.2, 18.5, "PAD"), (M2, 9.15, 19.0, "VSS"), (M1, 4.8, 36.4, "VDD")]),
    "diodevss_4kv": ("esd", {"model": "diodevss_4kv"}, [(M2, -0.2, 18.5, "PAD"), (M2, 13.5, 19.0, "VSS"), (M1, 4.8, 36.4, "VDD")]),
    "nmoscl_2": ("esd", {"model": "nmoscl_2"}, [(M3, 1.8, -1.2, "VSS"), (M3, 1.6, 19.2, "VDD")]),
    "nmoscl_4": ("esd", {"model": "nmoscl_4"}, [(M3, 1.8, -1.2, "VSS"), (M3, 1.6, 19.2, "VDD")]),
}
if PDK == "ihp-sg13g2":  # ihp-sg13cmos5l has no PCell for an inductor
    DEVICES["inductor2"] = ("inductor2", {"w": "4u", "s": "4u", "d": "52u", "nr_r": 2},
                            [(TM1, -4.0, 0.0, "LA"), (TM1, 4.0, 0.0, "LB"), (M1, 70.4, 0.4, "B")])

# Devices with the substrate as a pin need a substrate tap. x in um
TAPS = {"svaricap": 4.0, "inductor2": 70.0}


def load_pcells():
    base = os.path.join(os.environ.get("PDK_ROOT", "/foss/pdks"), PDK, "libs.tech", "klayout", "python")
    # klayout -b runs no autorun macros, so the SG13_dev library has to be registered here
    sys.path[:0] = [base, os.path.join(base, "pycell4klayout-api", "source", "python")]
    __import__(f"{TECH[PDK]}_pycell_lib")


def place(ly, top, pcell, params, x, y):
    cell = ly.create_cell(pcell, "SG13_dev", params)
    assert cell is not None and not cell.bbox().empty(), f"PCell {pcell} {params} of {PDK} drew nothing"
    top.insert(pya.DCellInstArray(cell.cell_index(), pya.DTrans(x, y)))


def write(ly, name):
    opts = pya.SaveLayoutOptions()
    opts.gds2_write_timestamps = False  # keep regenerated layouts byte-identical
    opts.write_context_info = False     # plain shapes, every tool reads the layout as drawn
    path = os.path.join(OUT, PDK, "layout", f"{name}.gds")
    ly.write(path, opts)
    print(f"wrote {path}")


def device_cell(name, device, second_at=None, metal=(), open_pin=None, flat_r90=False, without=None):
    """Write layout/<name>.gds with one device and its pins.

    second_at   x of a second device of the same kind in um
    metal       extra metal boxes (layer, x1, y1, x2, y2) in um
    open_pin    (name, x, y): this pin moves there, away from its device
    flat_r90    rotate the whole layout by 90 degrees and flatten it
    without     a layer to remove from the device
    """
    pcell, params, pins = DEVICES[device]
    ly = pya.Layout()
    ly.dbu = 0.001
    ly.technology_name = TECH[PDK]  # the technology SG13_dev is registered for
    top = ly.create_cell(name)
    place(ly, top, pcell, params, 0.0, 0.0)
    if second_at is not None:
        place(ly, top, pcell, params, second_at, 0.0)
    if without is not None:
        ly.clear_layer(ly.layer(without, 0))
    if device in TAPS:
        place(ly, top, "ptap1", {"w": "0.78u", "l": "0.78u"}, TAPS[device], 0.0)
    for layer, x1, y1, x2, y2 in metal:
        top.shapes(ly.layer(layer, 0)).insert(pya.DBox(x1, y1, x2, y2))
    for layer, x, y, net in pins:
        if open_pin and net == open_pin[0]:
            x, y = open_pin[1:]
        top.shapes(ly.layer(layer, 2)).insert(pya.DBox(x - PIN / 2, y - PIN / 2, x + PIN / 2, y + PIN / 2))
        top.shapes(ly.layer(layer, 25)).insert(pya.DText(net, x, y))
    if flat_r90:
        top.flatten(True)
        top.transform(pya.Trans(pya.Trans.R90))
    write(ly, name)


load_pcells()

for dev in DEVICES:
    if dev == "pnpMPA" and PDK == "ihp-sg13g2":
        continue  # sg13_pnpMPA of ihp-sg13g2 is drawn by hand
    device_cell(f"sg13_{dev}", dev)

# Right as well: two MOS capacitors in parallel for a schematic with m=2, and a varactor whose
# gates the KLayout extractor sees in another order, since the layout is flat and rotated.
M1_PAIR = [(M1, 0.4, 1.1, 5.6, 1.3), (M1, 0.4, -0.95, 5.6, -0.75)]
device_cell("sg13_moscap_n_m2", "moscap_n", second_at=5.0, metal=M1_PAIR)
device_cell("sg13_svaricap_r90", "svaricap", flat_r90=True)

# Broken on purpose, error in the layout
device_cell("sg13_moscap_p_short_gb", "moscap_p", metal=[(M1, 0.35, -0.3, 0.65, 1.8)])
device_cell("sg13_diodevdd_2kv_open_pad", "diodevdd_2kv", open_pin=("PAD", -8.0, 18.5), metal=[(M2, -8.3, 18.2, -7.7, 18.8)])

if PDK == "ihp-sg13g2":
    device_cell("sg13_inductor2_open", "inductor2", without=TV2)  # the crossing of the two turns is open

# Broken on purpose, error in the schematic: the layout is the one of the right cell
for name, dev in (
    ("sg13_pnpMPA_w_mismatch", "pnpMPA"),
    ("sg13_moscap_n_w_mismatch", "moscap_n"),
    ("sg13_moscap_n_m_mismatch", "moscap_n"),
    ("sg13_svaricap_nx_mismatch", "svaricap"),
    ("sg13_diodevdd_2kv_model", "diodevdd_2kv"),
    ("sg13_diodevss_2kv_swap", "diodevss_2kv"),
    ("sg13_nmoscl_2_model", "nmoscl_2"),
):
    device_cell(name, dev)

# The layout of the NMOS cell as it is, for a schematic that has a bond pad at the drain as well
nmos = pya.Layout()
nmos.read(os.path.join(OUT, PDK, "layout", "sg13_lv_nmos_tap.gds"))
nmos.top_cell().name = "sg13_lv_nmos_tap_no_bondpad"
write(nmos, "sg13_lv_nmos_tap_no_bondpad")
