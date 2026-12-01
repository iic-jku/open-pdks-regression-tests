# FasterCap reference matrices for ihp-sg13g2

Produced by `scripts/make_fastercap_expected.sh`, not by a bench target, because the field solve is minutes to hours per cell. The bench reads these instead of solving, so the FasterCap column of tables F to I is only as current as the solves below.

The last run of the script:

| | |
|---|---|
| produced | 2026-11-30T20:21:50Z |
| wall time | 8130 s on 64 cores |
| amax | 2 50 |
| tolerance | 0.01 |
| delaunay_b | 0.5 |
| cells | capsub_m1 capsub_m2 capsub_m3 capsub_m4 capsub_m5 capsub_tm1 capsub_tm2 overlap_m1_m2 overlap_m2_m3 overlap_m3_m4 overlap_m4_m5 overlap_m5_tm1 overlap_tm1_tm2 overlap_m1_m3 overlap_m1_tm1  |
| IIC_OSIC_TOOLS_VERSION | nightly |
| kpex | kpex 0.12.0 |
| kpex binary | /usr/local/bin/kpex |
| magic | 8.3.709 |

## Filed solves

Every solve under `expected/fastercap/`, from this run or an earlier one. `compare_engines.py` quotes per cell the finest solve that has a matrix. asym is the raw-matrix asymmetry, kpex the version from the solve's done marker.

| solve | secs | asym | kpex |
|---|---|---|---|
| capsub_m1_a2_b0.5_t0.01 | 1360.59 | 0.12 % | kpex 0.12.0 |
| capsub_m1_a50_b0.5_t0.01 | 75.76 | 0.04 % | kpex 0.12.0 |
| capsub_m2_a2_b0.5_t0.01 | 1239.43 | 0.19 % | kpex 0.12.0 |
| capsub_m2_a50_b0.5_t0.01 | 66.79 | 0.02 % | kpex 0.12.0 |
| capsub_m3_a2_b0.5_t0.01 | 1307.24 | 0.27 % | kpex 0.12.0 |
| capsub_m3_a50_b0.5_t0.01 | 82.67 | 0.03 % | kpex 0.12.0 |
| capsub_m4_a2_b0.5_t0.01 | 1044.42 | 0.35 % | kpex 0.12.0 |
| capsub_m4_a50_b0.5_t0.01 | 71.43 | 0.04 % | kpex 0.12.0 |
| capsub_m5_a2_b0.5_t0.01 | 1497.21 | 0.42 % | kpex 0.12.0 |
| capsub_m5_a50_b0.5_t0.01 | 68.17 | 0.05 % | kpex 0.12.0 |
| capsub_tm1_a2_b0.5_t0.01 | 1014.90 | 0.44 % | kpex 0.12.0 |
| capsub_tm1_a50_b0.5_t0.01 | 72.67 | 0.06 % | kpex 0.12.0 |
| capsub_tm2_a2_b0.5_t0.01 | 1219.86 | 0.37 % | kpex 0.12.0 |
| capsub_tm2_a50_b0.5_t0.01 | 93.71 | 0.30 % | kpex 0.12.0 |
| overlap_m1_m2_a2_b0.5_t0.01 | 1935.45 | 0.09 % | kpex 0.12.0 |
| overlap_m1_m2_a50_b0.5_t0.01 | 77.22 | 0.02 % | kpex 0.12.0 |
| overlap_m1_m3_a2_b0.5_t0.01 | 1992.91 | 0.11 % | kpex 0.12.0 |
| overlap_m1_m3_a50_b0.5_t0.01 | 86.51 | 0.07 % | kpex 0.12.0 |
| overlap_m1_tm1_a2_b0.5_t0.01 | 1839.02 | 0.20 % | kpex 0.12.0 |
| overlap_m1_tm1_a50_b0.5_t0.01 | 31.63 | 0.07 % | kpex 0.12.0 |
| overlap_m2_m3_a2_b0.5_t0.01 | 151.75 | 0.15 % | kpex 0.12.0 |
| overlap_m2_m3_a50_b0.5_t0.01 | 63.34 | 0.41 % | kpex 0.12.0 |
| overlap_m3_m4_a2_b0.5_t0.01 | 177.13 | 0.18 % | kpex 0.12.0 |
| overlap_m3_m4_a50_b0.5_t0.01 | 54.72 | 0.37 % | kpex 0.12.0 |
| overlap_m4_m5_a2_b0.5_t0.01 | 157.71 | 0.19 % | kpex 0.12.0 |
| overlap_m4_m5_a50_b0.5_t0.01 | 48.26 | 0.33 % | kpex 0.12.0 |
| overlap_m5_tm1_a2_b0.5_t0.01 | 134.64 | 0.21 % | kpex 0.12.0 |
| overlap_m5_tm1_a50_b0.5_t0.01 | 76.41 | 0.02 % | kpex 0.12.0 |
| overlap_tm1_tm2_a2_b0.5_t0.01 | 134.39 | 0.40 % | kpex 0.12.0 |
| overlap_tm1_tm2_a50_b0.5_t0.01 | 28.78 | 0.28 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.1_b0.5_t0.01 | 5348.01 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.5_b0.5_t0.01 | 796.56 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a10_b0.5_t0.01 | 81.99 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a2_b0.5_t0.01 | 100.37 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a50_b0.5_t0.01 | 26.08 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.1_b0.5_t0.01 | 2702.04 | 0.15 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.5_b0.5_t0.01 | 333.55 | 0.06 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a10_b0.5_t0.01 | 62.19 | 0.01 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a2_b0.5_t0.01 | 88.67 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a50_b0.5_t0.01 | 49.56 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.1_b0.5_t0.01 | 2421.77 | 0.19 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.5_b0.5_t0.01 | 383.88 | 0.07 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a10_b0.5_t0.01 | 41.41 | 0.07 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a2_b0.5_t0.01 | 77.43 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a50_b0.5_t0.01 | 47.82 | 0.03 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.1_b0.5_t0.01 | 2516.99 | 0.22 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.5_b0.5_t0.01 | 318.67 | 0.07 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a10_b0.5_t0.01 | 44.71 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a2_b0.5_t0.01 | 74.62 | 0.03 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a50_b0.5_t0.01 | 45.04 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.1_b0.5_t0.01 | 3056.75 | 0.19 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.5_b0.5_t0.01 | 386.72 | 0.08 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a10_b0.5_t0.01 | 48.82 | 0.01 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a2_b0.5_t0.01 | 62.46 | 0.03 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a50_b0.5_t0.01 | 27.55 | 0.06 % | kpex 0.12.0 |

## When to redo this

The other three columns are recomputed on every `make pex-bench`, this one is not. Rerun this script when any of the following changes, and commit the result together with a fresh `make pex-bench-expected`:

- the kpex version, or its process stack for this PDK
- the PDK's extraction deck, if the change touches a layer the bench solves
- the bench geometry, i.e. any `scripts/gen_*.py`
- FasterCap itself

If a `make pex-bench` reports drift in `kpex25` but not in `deck`, this file is the first thing to check: the 2.5D and the FasterCap column then disagree about which tool version they describe.

## Not settled

Raw-matrix asymmetry above 0.2 %, so the numerical error of these solves is at least that large. The bench reports mark them:

- capsub_m3_a2_b0.5_t0.01
- capsub_m4_a2_b0.5_t0.01
- capsub_m5_a2_b0.5_t0.01
- capsub_tm1_a2_b0.5_t0.01
- capsub_tm2_a2_b0.5_t0.01
- capsub_tm2_a50_b0.5_t0.01
- overlap_m2_m3_a50_b0.5_t0.01
- overlap_m3_m4_a50_b0.5_t0.01
- overlap_m4_m5_a50_b0.5_t0.01
- overlap_m5_tm1_a2_b0.5_t0.01
- overlap_tm1_tm2_a2_b0.5_t0.01
- overlap_tm1_tm2_a50_b0.5_t0.01
- sidewall_m1_s1p6_a0.1_b0.5_t0.01
