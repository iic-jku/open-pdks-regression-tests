# FasterCap reference matrices for sky130A

Produced by `scripts/make_fastercap_expected.sh`, not by a bench target, because the field solve is minutes to hours per cell. The bench reads these instead of solving, so the FasterCap column of tables F to I is only as current as the solves below.

The last run of the script:

| | |
|---|---|
| produced | 2026-12-01T06:20:30Z |
| wall time | 0 s on 64 cores |
| amax | 0.1 0.5 2 10 50 |
| tolerance | 0.01 |
| delaunay_b | 0.5 |
| cells | sidewall_m1_s0p2 sidewall_m1_s0p4 sidewall_m1_s0p8 sidewall_m1_s1p6 sidewall_m1_s3p2  |
| IIC_OSIC_TOOLS_VERSION | nightly |
| kpex | kpex 0.12.0 |
| kpex binary | /usr/local/bin/kpex |
| magic | 8.3.709 |

## Filed solves

Every solve under `expected/fastercap/`, from this run or an earlier one. `compare_engines.py` quotes per cell the finest solve that has a matrix. asym is the raw-matrix asymmetry, kpex the version from the solve's done marker.

| solve | secs | asym | kpex |
|---|---|---|---|
| capsub_li1_a2_b0.5_t0.01 | 11411.29 | 3.58 % | kpex 0.12.0 |
| capsub_li1_a50_b0.5_t0.01 | 241.45 | 1.34 % | kpex 0.12.0 |
| capsub_m1_a2_b0.5_t0.01 | 21167.47 | 0.42 % | kpex 0.12.0 |
| capsub_m1_a50_b0.5_t0.01 | 332.77 | 0.42 % | kpex 0.12.0 |
| capsub_m2_a2_b0.5_t0.01 | 10942.16 | 0.85 % | kpex 0.12.0 |
| capsub_m2_a50_b0.5_t0.01 | 311.64 | 0.54 % | kpex 0.12.0 |
| capsub_m3_a2_b0.5_t0.01 | 16478.12 | 0.15 % | kpex 0.12.0 |
| capsub_m3_a50_b0.5_t0.01 | 155.36 | 0.01 % | kpex 0.12.0 |
| capsub_m4_a2_b0.5_t0.01 | 7949.08 | 0.20 % | kpex 0.12.0 |
| capsub_m4_a50_b0.5_t0.01 | 156.05 | 0.02 % | kpex 0.12.0 |
| capsub_m5_a2_b0.5_t0.01 | 7142.74 | 0.13 % | kpex 0.12.0 |
| capsub_m5_a50_b0.5_t0.01 | 167.68 | 0.14 % | kpex 0.12.0 |
| overlap_li1_m1_a2_b0.5_t0.01 | 1130.83 | 1.86 % | kpex 0.12.0 |
| overlap_li1_m1_a50_b0.5_t0.01 | 418.22 | 0.85 % | kpex 0.12.0 |
| overlap_m1_m2_a2_b0.5_t0.01 | 1243.10 | 0.22 % | kpex 0.12.0 |
| overlap_m1_m2_a50_b0.5_t0.01 | 183.93 | 0.40 % | kpex 0.12.0 |
| overlap_m1_m3_a2_b0.5_t0.01 | 1080.75 | 0.11 % | kpex 0.12.0 |
| overlap_m1_m3_a50_b0.5_t0.01 | 93.54 | 0.39 % | kpex 0.12.0 |
| overlap_m1_m5_a2_b0.5_t0.01 | 1060.64 | 0.16 % | kpex 0.12.0 |
| overlap_m1_m5_a50_b0.5_t0.01 | 87.86 | 0.40 % | kpex 0.12.0 |
| overlap_m2_m3_a2_b0.5_t0.01 | 4919.92 | 0.57 % | kpex 0.12.0 |
| overlap_m2_m3_a50_b0.5_t0.01 | 289.13 | 0.55 % | kpex 0.12.0 |
| overlap_m3_m4_a2_b0.5_t0.01 | 606.63 | 0.06 % | kpex 0.12.0 |
| overlap_m3_m4_a50_b0.5_t0.01 | 71.35 | 0.13 % | kpex 0.12.0 |
| overlap_m4_m5_a2_b0.5_t0.01 | 607.80 | 0.06 % | kpex 0.12.0 |
| overlap_m4_m5_a50_b0.5_t0.01 | 75.22 | 0.29 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.1_b0.5_t0.01 | 4768.95 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a0.5_b0.5_t0.01 | 5096.18 | 0.04 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a10_b0.5_t0.01 | 843.30 | 0.12 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a2_b0.5_t0.01 | 748.79 | 0.11 % | kpex 0.12.0 |
| sidewall_m1_s0p2_a50_b0.5_t0.01 | 247.61 | 0.13 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.1_b0.5_t0.01 | 5270.36 | 0.05 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a0.5_b0.5_t0.01 | 2393.45 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a10_b0.5_t0.01 | 1603.47 | 0.16 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a2_b0.5_t0.01 | 777.91 | 0.15 % | kpex 0.12.0 |
| sidewall_m1_s0p4_a50_b0.5_t0.01 | 209.66 | 0.15 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.1_b0.5_t0.01 | 6037.40 | 0.11 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a0.5_b0.5_t0.01 | 2902.49 | 0.03 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a10_b0.5_t0.01 | 196.36 | 0.19 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a2_b0.5_t0.01 | 648.24 | 0.18 % | kpex 0.12.0 |
| sidewall_m1_s0p8_a50_b0.5_t0.01 | 147.84 | 0.20 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.1_b0.5_t0.01 | 5532.87 | 0.20 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a0.5_b0.5_t0.01 | 3224.97 | 0.09 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a10_b0.5_t0.01 | 201.46 | 0.23 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a2_b0.5_t0.01 | 667.47 | 0.24 % | kpex 0.12.0 |
| sidewall_m1_s1p6_a50_b0.5_t0.01 | 159.53 | 0.27 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.1_b0.5_t0.01 | 6133.06 | 0.23 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a0.5_b0.5_t0.01 | 3397.67 | 0.06 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a10_b0.5_t0.01 | 183.29 | 0.29 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a2_b0.5_t0.01 | 858.47 | 0.25 % | kpex 0.12.0 |
| sidewall_m1_s3p2_a50_b0.5_t0.01 | 154.79 | 0.30 % | kpex 0.12.0 |

## When to redo this

The other three columns are recomputed on every `make pex-bench`, this one is not. Rerun this script when any of the following changes, and commit the result together with a fresh `make pex-bench-expected`:

- the kpex version, or its process stack for this PDK
- the PDK's extraction deck, if the change touches a layer the bench solves
- the bench geometry, i.e. any `scripts/gen_*.py`
- FasterCap itself

If a `make pex-bench` reports drift in `kpex25` but not in `deck`, this file is the first thing to check: the 2.5D and the FasterCap column then disagree about which tool version they describe.

## Not settled

Raw-matrix asymmetry above 0.2 %, so the numerical error of these solves is at least that large. The bench reports mark them:

- capsub_li1_a2_b0.5_t0.01
- capsub_li1_a50_b0.5_t0.01
- capsub_m1_a2_b0.5_t0.01
- capsub_m1_a50_b0.5_t0.01
- capsub_m2_a2_b0.5_t0.01
- capsub_m2_a50_b0.5_t0.01
- overlap_li1_m1_a2_b0.5_t0.01
- overlap_li1_m1_a50_b0.5_t0.01
- overlap_m1_m2_a2_b0.5_t0.01
- overlap_m1_m2_a50_b0.5_t0.01
- overlap_m1_m3_a50_b0.5_t0.01
- overlap_m1_m5_a50_b0.5_t0.01
- overlap_m2_m3_a2_b0.5_t0.01
- overlap_m2_m3_a50_b0.5_t0.01
- overlap_m4_m5_a50_b0.5_t0.01
- sidewall_m1_s1p6_a10_b0.5_t0.01
- sidewall_m1_s1p6_a2_b0.5_t0.01
- sidewall_m1_s1p6_a50_b0.5_t0.01
- sidewall_m1_s3p2_a0.1_b0.5_t0.01
- sidewall_m1_s3p2_a10_b0.5_t0.01
- sidewall_m1_s3p2_a2_b0.5_t0.01
- sidewall_m1_s3p2_a50_b0.5_t0.01
