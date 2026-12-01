# FasterCap reference matrices for gf180mcuD

Produced by `scripts/make_fastercap_expected.sh`, not by a bench target, because the field solve is minutes to hours per cell. The bench reads these instead of solving, so the FasterCap column of tables F to I is only as current as the solves below.

The last run of the script:

| | |
|---|---|
| produced | 2026-11-30T21:44:13Z |
| wall time | 7141 s on 64 cores |
| amax | 2 50 |
| tolerance | 0.01 |
| delaunay_b | 0.5 |
| cells | capsub_m1 capsub_m2 capsub_m3 capsub_m4 capsub_m5 overlap_m1_m2 overlap_m2_m3 overlap_m3_m4 overlap_m4_m5 overlap_m1_m3 overlap_m1_m5  |
| IIC_OSIC_TOOLS_VERSION | nightly |
| kpex | kpex 0.12.0 |
| kpex binary | /usr/local/bin/kpex |
| magic | 8.3.709 |

## Filed solves

Every solve under `expected/fastercap/`, from this run or an earlier one. `compare_engines.py` quotes per cell the finest solve that has a matrix. asym is the raw-matrix asymmetry, kpex the version from the solve's done marker.

| solve | secs | asym | kpex |
|---|---|---|---|
| capsub_m1_a2_b0.5_t0.01 | 1417.92 | 0.16 % | kpex 0.12.0 |
| capsub_m1_a50_b0.5_t0.01 | 69.20 | 0.05 % | kpex 0.12.0 |
| capsub_m2_a2_b0.5_t0.01 | 1234.73 | 0.34 % | kpex 0.12.0 |
| capsub_m2_a50_b0.5_t0.01 | 54.81 | 0.05 % | kpex 0.12.0 |
| capsub_m3_a2_b0.5_t0.01 | 1046.04 | 0.53 % | kpex 0.12.0 |
| capsub_m3_a50_b0.5_t0.01 | 60.11 | 0.07 % | kpex 0.12.0 |
| capsub_m4_a2_b0.5_t0.01 | 918.32 | 0.73 % | kpex 0.12.0 |
| capsub_m4_a50_b0.5_t0.01 | 56.12 | 0.09 % | kpex 0.12.0 |
| capsub_m5_a2_b0.5_t0.01 | 1018.40 | 0.85 % | kpex 0.12.0 |
| capsub_m5_a50_b0.5_t0.01 | 56.38 | 0.12 % | kpex 0.12.0 |
| overlap_m1_m2_a2_b0.5_t0.01 | 137.03 | 0.19 % | kpex 0.12.0 |
| overlap_m1_m2_a50_b0.5_t0.01 | 81.72 | 0.27 % | kpex 0.12.0 |
| overlap_m1_m3_a2_b0.5_t0.01 | 142.91 | 0.14 % | kpex 0.12.0 |
| overlap_m1_m3_a50_b0.5_t0.01 | 69.14 | 0.04 % | kpex 0.12.0 |
| overlap_m1_m5_a2_b0.5_t0.01 | 149.73 | 0.21 % | kpex 0.12.0 |
| overlap_m1_m5_a50_b0.5_t0.01 | 30.99 | 0.11 % | kpex 0.12.0 |
| overlap_m2_m3_a2_b0.5_t0.01 | 135.49 | 0.23 % | kpex 0.12.0 |
| overlap_m2_m3_a50_b0.5_t0.01 | 47.82 | 0.27 % | kpex 0.12.0 |
| overlap_m3_m4_a2_b0.5_t0.01 | 142.96 | 0.32 % | kpex 0.12.0 |
| overlap_m3_m4_a50_b0.5_t0.01 | 79.25 | 0.25 % | kpex 0.12.0 |
| overlap_m4_m5_a2_b0.5_t0.01 | 121.89 | 0.41 % | kpex 0.12.0 |
| overlap_m4_m5_a50_b0.5_t0.01 | 68.44 | 0.04 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.1_b0.5_t0.01 | 3182.18 | 0.22 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.5_b0.5_t0.01 | 497.48 | 0.10 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a10_b0.5_t0.01 | 99.45 | 0.14 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a2_b0.5_t0.01 | 66.72 | 0.21 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a50_b0.5_t0.01 | 33.62 | 0.18 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.1_b0.5_t0.01 | 2696.14 | 0.30 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.5_b0.5_t0.01 | 241.69 | 0.17 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a10_b0.5_t0.01 | 67.30 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a2_b0.5_t0.01 | 73.99 | 0.14 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a50_b0.5_t0.01 | 27.52 | 0.14 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.1_b0.5_t0.01 | 2540.49 | 0.39 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.5_b0.5_t0.01 | 260.21 | 0.19 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a10_b0.5_t0.01 | 32.14 | 0.06 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a2_b0.5_t0.01 | 55.01 | 0.16 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a50_b0.5_t0.01 | 30.04 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.1_b0.5_t0.01 | 2114.15 | 0.43 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.5_b0.5_t0.01 | 251.65 | 0.23 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a10_b0.5_t0.01 | 24.71 | 0.03 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a2_b0.5_t0.01 | 58.78 | 0.16 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a50_b0.5_t0.01 | 26.01 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.1_b0.5_t0.01 | 1745.61 | 0.52 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.5_b0.5_t0.01 | 263.93 | 0.26 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a10_b0.5_t0.01 | 25.83 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a2_b0.5_t0.01 | 73.83 | 0.17 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a50_b0.5_t0.01 | 28.55 | 0.09 % | kpex 0.12.0 |

## When to redo this

The other three columns are recomputed on every `make pex-bench`, this one is not. Rerun this script when any of the following changes, and commit the result together with a fresh `make pex-bench-expected`:

- the kpex version, or its process stack for this PDK
- the PDK's extraction deck, if the change touches a layer the bench solves
- the bench geometry, i.e. any `scripts/gen_*.py`
- FasterCap itself

If a `make pex-bench` reports drift in `kpex25` but not in `deck`, this file is the first thing to check: the 2.5D and the FasterCap column then disagree about which tool version they describe.

## Not settled

Raw-matrix asymmetry above 0.2 %, so the numerical error of these solves is at least that large. The bench reports mark them:

- capsub_m2_a2_b0.5_t0.01
- capsub_m3_a2_b0.5_t0.01
- capsub_m4_a2_b0.5_t0.01
- capsub_m5_a2_b0.5_t0.01
- overlap_m1_m2_a50_b0.5_t0.01
- overlap_m1_m5_a2_b0.5_t0.01
- overlap_m2_m3_a2_b0.5_t0.01
- overlap_m2_m3_a50_b0.5_t0.01
- overlap_m3_m4_a2_b0.5_t0.01
- overlap_m3_m4_a50_b0.5_t0.01
- overlap_m4_m5_a2_b0.5_t0.01
- sidewall_m1_s0p2_a0.1_b0.5_t0.01
- sidewall_m1_s0p2_a2_b0.5_t0.01
- sidewall_m1_s0p4_a0.1_b0.5_t0.01
- sidewall_m1_s0p8_a0.1_b0.5_t0.01
- sidewall_m1_s1p6_a0.1_b0.5_t0.01
- sidewall_m1_s1p6_a0.5_b0.5_t0.01
- sidewall_m1_s3p2_a0.1_b0.5_t0.01
- sidewall_m1_s3p2_a0.5_b0.5_t0.01
