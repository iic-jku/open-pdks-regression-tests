#!/bin/bash
# SPDX-FileCopyrightText: 2026 Julian Schwarz, Simon Dorrer, and Harald Pretl
# Johannes Kepler University, Department for Integrated Circuits
# SPDX-License-Identifier: Apache-2.0
#
# Fail when the scripts every PEX bench carries as its own copy differ between the benches.
# Each <pdk>/pex_bench/ runs on its own (IIC-OSIC-TOOLS test 35 runs the bench folders one by
# one), so the shared scripts are copied rather than moved to scripts/, and a fix in one copy has
# to reach all of them. make_pex_report.py also imports read_kpex.py from whichever bench it
# writes.

set -u

SHARED="defects.py read_kpex.py check_results.py try_dbl.sh try_tee.sh try_hier.sh try_sw.sh"
REPO=$(cd "$(dirname "$0")/.." && pwd)
# a bench is a <pdk>/pex_bench/ with its own Makefile (doc/pex_bench/ is not one)
BENCHES=$(cd "$REPO" && for b in */pex_bench; do [ -f "$b/Makefile" ] && echo "$b"; done)
n_benches=$(echo "$BENCHES" | wc -w)

fail=0
for f in $SHARED; do
	sums=""
	missing=""
	for b in $BENCHES; do
		if [ -f "$REPO/$b/scripts/$f" ]; then
			# CR stripped, so a Windows checkout with CRLF compares like the repository
			sums="$sums$(tr -d '\r' < "$REPO/$b/scripts/$f" | md5sum | cut -c1-12) $b"$'\n'
		else
			missing="$missing ${b%/pex_bench}"
		fi
	done
	if [ -n "$missing" ]; then
		echo "[COPIES] MISSING $f in:$missing"
		fail=1
	elif [ "$(echo -n "$sums" | cut -d' ' -f1 | sort -u | wc -l)" -ne 1 ]; then
		echo "[COPIES] DIFFER $f:"
		echo -n "$sums" | sed 's/^/           /'
		fail=1
	else
		echo "[COPIES] $f identical in $n_benches benches"
	fi
done
exit $fail
