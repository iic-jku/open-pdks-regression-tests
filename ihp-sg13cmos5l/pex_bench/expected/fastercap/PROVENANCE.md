# FasterCap reference matrices for ihp-sg13cmos5l

Produced by `scripts/make_fastercap_expected.sh`, not by a bench target, because the field solve is minutes to hours per cell. The bench reads these instead of solving, so the FasterCap column of tables F to I is only as current as the solves below.

The last run of the script:

| | |
|---|---|
| produced | 2026-11-30T20:51:48Z |
| wall time | 9243 s on 64 cores |
| amax | 2 50 |
| tolerance | 0.01 |
| delaunay_b | 0.5 |
| cells | capsub_m1 capsub_m2 capsub_m3 capsub_m4 capsub_tm1 overlap_m1_m2 overlap_m2_m3 overlap_m3_m4 overlap_m4_tm1 overlap_m1_m3 overlap_m1_tm1  |
| IIC_OSIC_TOOLS_VERSION | nightly |
| kpex | kpex 0.12.0 |
| kpex binary | /usr/local/bin/kpex |
| magic | 8.3.709 |

## Filed solves

Every solve under `expected/fastercap/`, from this run or an earlier one. `compare_engines.py` quotes per cell the finest solve that has a matrix. asym is the raw-matrix asymmetry, kpex the version from the solve's done marker.

| solve | secs | asym | kpex |
|---|---|---|---|
| capsub_m1_a2_b0.5_t0.01 | 2221.77 | 0.11 % | kpex 0.12.0 |
| capsub_m1_a50_b0.5_t0.01 | 78.64 | 0.04 % | kpex 0.12.0 |
| capsub_m2_a2_b0.5_t0.01 | 1962.23 | 0.16 % | kpex 0.12.0 |
| capsub_m2_a50_b0.5_t0.01 | 72.40 | 0.03 % | kpex 0.12.0 |
| capsub_m3_a2_b0.5_t0.01 | 2496.72 | 0.22 % | kpex 0.12.0 |
| capsub_m3_a50_b0.5_t0.01 | 86.23 | 0.05 % | kpex 0.12.0 |
| capsub_m4_a2_b0.5_t0.01 | 1700.94 | 0.31 % | kpex 0.12.0 |
| capsub_m4_a50_b0.5_t0.01 | 75.28 | 0.07 % | kpex 0.12.0 |
| capsub_tm1_a2_b0.5_t0.01 | 1649.10 | 0.38 % | kpex 0.12.0 |
| capsub_tm1_a50_b0.5_t0.01 | 74.40 | 0.14 % | kpex 0.12.0 |
| overlap_m1_m2_a2_b0.5_t0.01 | 2468.60 | 0.12 % | kpex 0.12.0 |
| overlap_m1_m2_a50_b0.5_t0.01 | 77.38 | 0.06 % | kpex 0.12.0 |
| overlap_m1_m3_a2_b0.5_t0.01 | 2182.01 | 0.07 % | kpex 0.12.0 |
| overlap_m1_m3_a50_b0.5_t0.01 | 85.25 | 0.09 % | kpex 0.12.0 |
| overlap_m1_tm1_a2_b0.5_t0.01 | 2314.84 | 0.08 % | kpex 0.12.0 |
| overlap_m1_tm1_a50_b0.5_t0.01 | 35.75 | 0.05 % | kpex 0.12.0 |
| overlap_m2_m3_a2_b0.5_t0.01 | 215.35 | 0.15 % | kpex 0.12.0 |
| overlap_m2_m3_a50_b0.5_t0.01 | 67.00 | 0.38 % | kpex 0.12.0 |
| overlap_m3_m4_a2_b0.5_t0.01 | 207.64 | 0.21 % | kpex 0.12.0 |
| overlap_m3_m4_a50_b0.5_t0.01 | 52.85 | 0.34 % | kpex 0.12.0 |
| overlap_m4_tm1_a2_b0.5_t0.01 | 206.28 | 0.23 % | kpex 0.12.0 |
| overlap_m4_tm1_a50_b0.5_t0.01 | 77.97 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.1_b0.5_t0.01 | 6189.04 | 0.11 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.5_b0.5_t0.01 | 656.38 | 0.07 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a10_b0.5_t0.01 | 103.38 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a2_b0.5_t0.01 | 89.35 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a50_b0.5_t0.01 | 32.45 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.1_b0.5_t0.01 | 3798.08 | 0.17 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.5_b0.5_t0.01 | 314.98 | 0.10 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a10_b0.5_t0.01 | 62.99 | 0.01 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a2_b0.5_t0.01 | 81.97 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a50_b0.5_t0.01 | 54.56 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.1_b0.5_t0.01 | 3039.43 | 0.22 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.5_b0.5_t0.01 | 347.38 | 0.11 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a10_b0.5_t0.01 | 41.48 | 0.07 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a2_b0.5_t0.01 | 79.54 | 0.06 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a50_b0.5_t0.01 | 47.64 | 0.03 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.1_b0.5_t0.01 | 3280.70 | 0.24 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.5_b0.5_t0.01 | 317.09 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a10_b0.5_t0.01 | 41.88 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a2_b0.5_t0.01 | 77.24 | 0.04 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a50_b0.5_t0.01 | 45.57 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.1_b0.5_t0.01 | 3543.48 | 0.23 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.5_b0.5_t0.01 | 353.33 | 0.13 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a10_b0.5_t0.01 | 21.86 | 0.17 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a2_b0.5_t0.01 | 90.62 | 0.04 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a50_b0.5_t0.01 | 30.69 | 0.06 % | kpex 0.12.0 |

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
- capsub_tm1_a2_b0.5_t0.01
- overlap_m2_m3_a50_b0.5_t0.01
- overlap_m3_m4_a2_b0.5_t0.01
- overlap_m3_m4_a50_b0.5_t0.01
- overlap_m4_tm1_a2_b0.5_t0.01
- sidewall_m1_s0p8_a0.1_b0.5_t0.01
- sidewall_m1_s1p6_a0.1_b0.5_t0.01
- sidewall_m1_s3p2_a0.1_b0.5_t0.01
