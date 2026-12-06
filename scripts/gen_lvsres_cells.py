# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
# Description: Generate the metal resistor LVS test layouts: a two-turn spiral inductor and a
# stacked transformer balun for ihp-sg13g2, ihp-sg13cmos5l, sky130A and gf180mcuD, a straight
# line with two resistors of one layer for the two IHP PDKs, and copies of them broken on purpose.
#
# Run with KLayout in the IIC-OSIC-TOOLS container:
#     klayout -b -r scripts/gen_lvsres_cells.py [-rd out=<repo root>] [-rd pdks="<pdk> ..."]
# pdks selects the PDKs whose cells are written, all four by default. Only the IHP cells need
# the lvsres PCell, so pdks="sky130A gf180mcuD" runs on a PDK without it.
#
# Metal resistors break the coil into nets, so LVS can see which pin sits on which lead. On the
# IHP PDKs they are instances of the lvsres PCell of the SG13_dev library, as a designer would
# place them: IHP-Open-PDK#1121 adds it to ihp-sg13g2, iic-jku/IHP-Open-PDK#81 to ihp-sg13cmos5l.
# sky130A and gf180mcuD have no PCell for their metal resistors (sky130_fd_pr__res_generic_m*, rm*
# and tm*), so their markers are drawn, the way the single resistor cells of those PDKs in this
# repository draw them.

import math
import os
import sys

import pya

OUT = globals().get("out") or os.path.join(os.path.dirname(os.path.realpath(__file__)), "..")

UM = 1000  # dbu per um, dbu = 1 nm
GRID = 5   # manufacturing grid in dbu


# Per PDK: the metals the cells use, with their drawing, pin and label layers, the marker layers
# of a metal resistor on them and its length, and the via between the two metals.
#   draw, pin, label  (gds layer, datatype), pin is None where the PDK labels without pin shapes
#   res               marker layers drawn over the resistor body, all the same rectangle, for the
#                     PDKs without a resistor PCell
#   res_length        resistor length along the trace, in um
# pcells is (technology, PCell package) of a PDK whose resistors are lvsres PCells of SG13_dev.
# A via is (layer, cut size, cut space in um, n for an n x n array that keeps the enclosure rules
# inside the end of a 4 um trace).
def _ihp_metal(layer, res_length):
    return {"draw": (layer, 0), "pin": (layer, 2), "label": (layer, 25), "res_length": res_length}


PDKS = {
    # IHP: Metal4 and TopMetal1 have the same numbers in both PDKs. The lvsres lengths are the
    # ones IHP-Open-PDK#1121 fixes per layer.
    "ihp-sg13g2": {
        "metals": {"TopMetal2": _ihp_metal(134, 2.0), "TopMetal1": _ihp_metal(126, 1.64)},
        "vias": {"TopVia2": ((133, 0), 0.90, 1.06, 2)},
        "stack": ("TopMetal2", "TopMetal1", "TopVia2"),
        "names": ("sg13", "lvsres"),
        "pcells": ("sg13g2", "sg13g2_pycell_lib"),
    },
    "ihp-sg13cmos5l": {
        "metals": {"TopMetal1": _ihp_metal(126, 1.64), "Metal4": _ihp_metal(50, 1.0)},
        "vias": {"TopVia1": ((125, 0), 0.42, 0.42, 4)},
        "stack": ("TopMetal1", "Metal4", "TopVia1"),
        "names": ("sg13", "lvsres"),
        "pcells": ("sg13cmos5l", "sg13cmos5l_pycell_lib"),
    },
    # sky130A: met5 and met4 with their resistor markers <metal>/13, which both LVS flows extract
    # as sky130_fd_pr__res_generic_m5 and _m4 (Magic from its layers rm5 and rm4).
    "sky130A": {
        "metals": {
            "met5": {"draw": (72, 20), "pin": (72, 16), "label": (72, 5), "res": [(72, 13)], "res_length": 2.0},
            "met4": {"draw": (71, 20), "pin": (71, 16), "label": (71, 5), "res": [(71, 13)], "res_length": 2.0},
        },
        "vias": {"via4": ((71, 44), 0.80, 0.80, 2)},
        "stack": ("met5", "met4", "via4"),
        "names": ("sky130", "mres"),
    },
    # gf180mcuD (5 metals, 11 kA top metal): Metal5 and Metal4 with their resistor markers
    # 110/15 and 110/14 plus res_mk 110/5, as gf180_rm3 draws them. The KLayout deck extracts
    # tm11k on the top metal and rm4, Magic the same names.
    "gf180mcuD": {
        "metals": {
            "Metal5": {"draw": (81, 0), "pin": None, "label": (81, 10), "res": [(110, 15), (110, 5)], "res_length": 2.0},
            "Metal4": {"draw": (46, 0), "pin": None, "label": (46, 10), "res": [(110, 14), (110, 5)], "res_length": 2.0},
        },
        "vias": {"Via4": ((41, 0), 0.26, 0.36, 4)},
        "stack": ("Metal5", "Metal4", "Via4"),
        "names": ("gf180", "mres"),
    },
}


def cell_name(pdk, kind):
    prefix, suffix = PDKS[pdk]["names"]
    return f"{prefix}_{kind}_{suffix}"


def snap(v):
    return int(round(v / GRID)) * GRID


def dbu(v_um):
    return snap(v_um * UM)


# ---------------------------------------------------------------------------------------------
# Octilinear path to polygon
#
# Every segment runs in one of the 8 directions. Each segment contributes two offset lines
# n.q = c +- s, with s = w/2 for axis segments and s = w/sqrt(2) (snapped) for diagonals. A
# vertex is the intersection of the offset lines of two consecutive segments, and since every
# turn pairs an axis line with a diagonal one (or two axis lines), it lands on the grid with
# exact 45 degree edges.
# ---------------------------------------------------------------------------------------------
def _seg_dir(p, q):
    dx, dy = q[0] - p[0], q[1] - p[1]
    sx = (dx > 0) - (dx < 0)
    sy = (dy > 0) - (dy < 0)
    assert dx == 0 or dy == 0 or abs(dx) == abs(dy), f"segment {p}->{q} is not octilinear"
    return sx, sy


def _line(p, d, side, w):
    # left normal n = (-dy, dx), the line constant moves by side * s along it
    n = (-d[1], d[0])
    diag = d[0] != 0 and d[1] != 0
    s = snap(w / math.sqrt(2)) if diag else w // 2
    return n, n[0] * p[0] + n[1] * p[1] + side * s


def _cross(l1, l2):
    (a1, b1), c1 = l1
    (a2, b2), c2 = l2
    det = a1 * b2 - a2 * b1
    assert abs(det) == 1, "turn between two diagonals or collinear segments"
    x = (c1 * b2 - c2 * b1) // det
    y = (a1 * c2 - a2 * c1) // det
    return x, y


def path_polygon(pts, w):
    dirs = [_seg_dir(pts[i], pts[i + 1]) for i in range(len(pts) - 1)]
    assert 0 in dirs[0] and 0 in dirs[-1], "first and last segment must be axis aligned"
    sides = []
    for side in (1, -1):
        lines = [_line(pts[i], dirs[i], side, w) for i in range(len(dirs))]
        d0, dn = dirs[0], dirs[-1]
        start = (pts[0][0] - d0[1] * side * w // 2, pts[0][1] + d0[0] * side * w // 2)
        end = (pts[-1][0] - dn[1] * side * w // 2, pts[-1][1] + dn[0] * side * w // 2)
        sides.append([start] + [_cross(lines[i], lines[i + 1]) for i in range(len(lines) - 1)] + [end])
    ring = sides[0] + sides[1][::-1]
    return pya.Polygon([pya.Point(x, y) for x, y in ring])


def octagon(r, k):
    # centerline vertices of an octagon with side lines |x| = r, |y| = r and |x| + |y| = k,
    # counterclockwise, starting where the bottom side meets the bottom-right diagonal
    return [(k - r, -r), (r, r - k), (r, k - r), (k - r, r), (r - k, r), (-r, k - r), (-r, r - k), (r - k, -r)]


# ---------------------------------------------------------------------------------------------
# Layout helpers
# ---------------------------------------------------------------------------------------------
class Cell:
    def __init__(self, ly, name, pdk):
        self.ly = ly
        self.cell = ly.create_cell(name)
        self.pdk = pdk
        self.metals = PDKS[pdk]["metals"]

    def shape(self, layer, dt, shape):
        self.cell.shapes(self.ly.layer(layer, dt)).insert(shape)

    def box(self, layer, dt, x1, y1, x2, y2):
        self.shape(layer, dt, pya.Box(dbu(x1), dbu(y1), dbu(x2), dbu(y2)))

    def metal(self, metal, shape):
        self.shape(*self.metals[metal]["draw"], shape)

    def metal_box(self, metal, x1, y1, x2, y2):
        self.box(*self.metals[metal]["draw"], x1, y1, x2, y2)

    def pin(self, metal, name, x, y, w, h):
        # pin shape and label, on the layers the other regression cells of the PDK use
        m = self.metals[metal]
        if m["pin"] is not None:
            self.box(*m["pin"], x - w / 2, y - h / 2, x + w / 2, y + h / 2)
        self.shape(*m["label"], pya.Text(name, pya.Trans(pya.Point(dbu(x), dbu(y)))))

    def via_array(self, via, x, y):
        (layer, dt), size, space, n = PDKS[self.pdk]["vias"][via]
        pitch = size + space
        for i in range(n):
            for j in range(n):
                cx = x + (i - (n - 1) / 2) * pitch
                cy = y + (j - (n - 1) / 2) * pitch
                self.box(layer, dt, cx - size / 2, cy - size / 2, cx + size / 2, cy + size / 2)

    def lvsres(self, metal, x, y, w, vertical):
        # metal resistor of width w (across the trace) centred on (x, y), its length along y
        # for a vertical trace and along x for a horizontal one. Call it after the trace is drawn.
        m = self.metals[metal]
        length = m["res_length"]
        hl, hw = length / 2, w / 2
        if vertical:
            body = pya.Box(dbu(x - hw), dbu(y - hl), dbu(x + hw), dbu(y + hl))
        else:
            body = pya.Box(dbu(x - hl), dbu(y - hw), dbu(x + hl), dbu(y + hw))
        if "pcells" not in PDKS[self.pdk]:
            for layer, dt in m["res"]:
                self.shape(layer, dt, body)
            return
        pc = self.ly.create_cell("lvsres", "SG13_dev", {"layer": metal, "width": f"{w}u", "length": f"{length}u"})
        assert pc is not None, f"SG13_dev of {self.pdk} has no lvsres PCell, is iic-jku/IHP-Open-PDK#81 installed?"
        assert not pc.bbox().empty(), f"the lvsres PCell of {self.pdk} drew nothing for {metal}"
        # the PCell body spans x in [-l/2, l/2] and y in [0, w]
        if vertical:
            t = pya.Trans(dbu(x + w / 2), dbu(y)) * pya.Trans.R90
        else:
            t = pya.Trans(dbu(x), dbu(y - w / 2))
        self.cell.insert(pya.CellInstArray(pc.cell_index(), t))
        # Cut the trace under the resistor body, the PCell's own metal bridges the gap. Magic DRC
        # rejects trace metal that overlaps the resistor of a subcell ("Can't overlap those layers").
        shapes = self.cell.shapes(self.ly.layer(*m["draw"]))
        rest = pya.Region(shapes) - pya.Region(body)
        shapes.clear()
        shapes.insert(rest)


def new_layout(pdk):
    ly = pya.Layout()
    ly.dbu = 1.0 / UM
    if "pcells" in PDKS[pdk]:
        ly.technology_name = PDKS[pdk]["pcells"][0]  # the technology SG13_dev is registered for
    return ly


def write(ly, pdk, name):
    opts = pya.SaveLayoutOptions()
    opts.gds2_write_timestamps = False  # keep regenerated layouts byte-identical
    opts.write_context_info = False     # plain shapes, every tool reads the layout as drawn
    path = os.path.join(OUT, pdk, "layout", f"{name}.gds")
    ly.write(path, opts)
    print(f"wrote {path}")


# ---------------------------------------------------------------------------------------------
# Inductor: two-turn octagonal spiral on the coil metal, inner end taken out on the underpass
# metal. LA is the outer lead (coil metal), LB the underpass lead. One resistor on each lead.
# ---------------------------------------------------------------------------------------------
W = 4.0       # trace width
S = 4.0       # turn spacing
R1 = 50.0     # outer turn centerline half width
Y_PIN = -65.0


def inductor(pdk, name, swap_pins=False, no_res=False):
    coil, under, via = PDKS[pdk]["stack"]
    ly = new_layout(pdk)
    c = Cell(ly, name, pdk)

    r1, r2 = dbu(R1), dbu(R1 - W - S)
    k1, k2 = snap(r1 * math.sqrt(2)), snap(r2 * math.sqrt(2))
    xa, xj, xv = dbu(8.0), dbu(-6.0), dbu(-10.5)  # LA lead, outer-to-inner jog, inner via
    w = dbu(W)

    o1, o2 = octagon(r1, k1), octagon(r2, k2)
    pts = [(xa, dbu(Y_PIN)), (xa, -r1)] + o1 + [(xj, -r1), (xj + (r1 - r2), -r2)] + o2 + [(xv + w // 2, -r2)]
    c.metal(coil, path_polygon(pts, w))

    # inner end: via array onto the underpass, which runs down below the outer turn
    vx, vy = xv / UM, -r2 / UM
    c.via_array(via, vx, vy)
    c.metal_box(under, vx - W / 2, Y_PIN, vx + W / 2, vy + W / 2)

    if not no_res:
        c.lvsres(coil, xa / UM, Y_PIN + 6.0, W, vertical=True)
        c.lvsres(under, vx, Y_PIN + 5.0, W, vertical=True)

    la, lb = ("LB", "LA") if swap_pins else ("LA", "LB")
    c.pin(coil, la, xa / UM, Y_PIN + 0.5, W, 1.0)
    c.pin(under, lb, vx, Y_PIN + 0.5, W, 1.0)
    write(ly, pdk, name)


# ---------------------------------------------------------------------------------------------
# Balun: stacked transformer. Primary P1/P2 is one octagonal turn on the coil metal, open at
# the bottom. Secondary S1/S2 is one turn on the metal below, open at the top, with its centre
# tap CT taken out at the bottom. A resistor on the P1 lead and on both sides of the secondary
# ring, so the secondary reads S1 - CT - S2.
# ---------------------------------------------------------------------------------------------
RB = 40.0     # centerline half width of both turns
G = 6.0       # lead offset from the centre line
Y_TOP = 60.0
Y_BOT = -60.0


def balun(pdk, name, swap_pins=False):
    top, low, _ = PDKS[pdk]["stack"]
    ly = new_layout(pdk)
    c = Cell(ly, name, pdk)

    r = dbu(RB)
    k = snap(r * math.sqrt(2))
    g, w = dbu(G), dbu(W)
    oc = octagon(r, k)

    # primary, clockwise from P1: up the left lead, around, down the right lead
    prim = [(-g, dbu(Y_BOT)), (-g, -r)] + oc[::-1] + [(g, -r), (g, dbu(Y_BOT))]
    c.metal(top, path_polygon(prim, w))
    # secondary, counterclockwise from S1: down the left lead, around, up the right lead
    sec = [(-g, dbu(Y_TOP)), (-g, r)] + oc[4:] + oc[:4] + [(g, r), (g, dbu(Y_TOP))]
    c.metal(low, path_polygon(sec, w))
    # centre tap: stub down from the middle of the bottom side
    c.metal_box(low, -W / 2, Y_BOT, W / 2, -RB)

    c.lvsres(top, -G, Y_BOT + 7.0, W, vertical=True)
    c.lvsres(low, -RB, 0.0, W, vertical=True)
    c.lvsres(low, RB, 0.0, W, vertical=True)

    s1, s2 = ("CT", "S1") if swap_pins else ("S1", "CT")
    c.pin(top, "P1", -G, Y_BOT + 0.5, W, 1.0)
    c.pin(top, "P2", G, Y_BOT + 0.5, W, 1.0)
    c.pin(low, s1, -G, Y_TOP - 0.5, W, 1.0)
    c.pin(low, s2, 0.0, Y_BOT + 0.5, W, 1.0)
    c.pin(low, "S2", G, Y_TOP - 0.5, W, 1.0)
    write(ly, pdk, name)


# ---------------------------------------------------------------------------------------------
# Line: a straight line on the coil metal from LA to LB, W_LA wide on the LA half and W_LB on the
# LB half, with an lvsres of the trace width in each half. Both resistors are on one layer, so
# only their widths tell the ends apart.
# ---------------------------------------------------------------------------------------------
LINE = 20.0   # length from pin to pin
W_LA = 4.0
W_LB = 3.0


def line(pdk, name, swap_pins=False):
    coil = PDKS[pdk]["stack"][0]
    ly = new_layout(pdk)
    c = Cell(ly, name, pdk)

    c.metal_box(coil, -W_LA / 2, 0.0, W_LA / 2, LINE / 2)
    c.metal_box(coil, -W_LB / 2, LINE / 2, W_LB / 2, LINE)
    c.lvsres(coil, 0.0, LINE / 4, W_LA, vertical=True)
    c.lvsres(coil, 0.0, 3 * LINE / 4, W_LB, vertical=True)

    la, lb = ("LB", "LA") if swap_pins else ("LA", "LB")
    c.pin(coil, la, 0.0, 0.5, W_LA, 1.0)
    c.pin(coil, lb, 0.0, LINE - 0.5, W_LB, 1.0)
    write(ly, pdk, name)


def load_pcells(pdk):
    base = os.path.join(os.environ.get("PDK_ROOT", "/foss/pdks"), pdk, "libs.tech", "klayout", "python")
    # klayout -b runs no autorun macros, so the SG13_dev library has to be registered here
    sys.path[:0] = [base, os.path.join(base, "pycell4klayout-api", "source", "python")]
    __import__(PDKS[pdk]["pcells"][1])


SELECTED = (globals().get("pdks") or " ".join(PDKS)).split()
assert set(SELECTED) <= set(PDKS), f"unknown PDK in pdks={SELECTED}, known are {list(PDKS)}"

for pdk in SELECTED:
    if "pcells" in PDKS[pdk]:
        load_pcells(pdk)

for pdk in SELECTED:
    inductor(pdk, cell_name(pdk, "ind"))
    balun(pdk, cell_name(pdk, "balun"))
    # the copies broken on purpose
    inductor(pdk, cell_name(pdk, "ind") + "_swap", swap_pins=True)
    inductor(pdk, cell_name(pdk, "ind") + "_short", no_res=True)
    balun(pdk, cell_name(pdk, "balun") + "_swap", swap_pins=True)
# The line needs a KLayout LVS deck that does not merge lvsres of different W in series, like the
# IHP decks of iic-jku/IHP-Open-PDK#81, see the "Symmetric leads" paragraph of
# ihp-sg13g2/FINDINGS.md. sky130A and gf180mcuD have no lvsres, so they get no line.
for pdk in SELECTED:
    if pdk.startswith("ihp-"):
        line(pdk, cell_name(pdk, "line"))
        line(pdk, cell_name(pdk, "line") + "_swap", swap_pins=True)
