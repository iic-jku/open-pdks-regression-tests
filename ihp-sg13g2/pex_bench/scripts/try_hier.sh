#!/bin/sh
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
#
# Extract hier_test with ext2spice hierarchy on and off. The 0.5 x 200 um Metal2 wire on the
# inverter's input net carries most of the cell's substrate capacitance, which has to show up
# on that net. defects.py runs the same extraction and judges it as defect 4.
cd "$(dirname "$0")/.." || exit 1
# the sweep reads $PDK and $PDKPATH from the shell, so they have to be those of this bench
want=$(basename "$(dirname "$PWD")")
[ "$PDK" = "$want" ] || { echo "[ERROR] PDK is '$PDK', this bench needs $want: source sak-pdk-script.sh $want first" >&2; exit 1; }
for mode in off on; do
	d=runs/try13/h$mode; rm -rf "$d"; mkdir -p "$d"
	cat > "$d/run.tcl" <<EOF
crashbackups stop
drc off
gds read layout/hier_test.gds
load hier_test
select top cell
flatten f
load f
cellname delete hier_test -noprompt
cellname rename f hier_test
select top cell
extract path $PWD/$d
extract all
ext2spice format ngspice
ext2spice hierarchy $mode
ext2spice cthresh 0.01
ext2spice -p $PWD/$d -o $PWD/$d/out.spice
quit -noprompt
EOF
	magic -dnull -noconsole -rcfile "$PDKPATH/libs.tech/magic/$PDK.magicrc" "$d/run.tcl" > "$d/log" 2>&1
	echo "--- hierarchy=$mode ---"
	grep -E "^C|^X|^\.subckt" "$d/out.spice"
done
