# FasterCap references of the PEX benches

Every bench (`<pdk>/pex_bench/`) files the FasterCap solves of its comparison cells under `expected/fastercap/`, so the FasterCap column of tables F to I needs no field solve on every run. `scripts/make_fastercap_expected.sh` in the repository root produces them, and each bench's `expected/fastercap/PROVENANCE.md` records when, with which tools and at which settings its set was solved. This page holds what is the same for all four benches.

## Where the numbers come from

Two knobs, because there are two independent discretisations:

- `--delaunay_amax` is the **KLayout-side** triangulation: the largest triangle, in um^2, that KLayout may hand to FasterCap as a panel. kpex's default of 50 is far too coarse for sub-micron gaps. `make pex-bench FASTERCAP=1` uses 2 (`KPEX_AMAX`), the committed sets go down to 0.1.
- `--tolerance` is **FasterCap's own** stopping criterion. FasterCap runs in auto mode (`-a<tolerance>`): it solves the panels, prints a capacitance matrix, reports "Automatically increasing the refinement parameters", solves again, and repeats until two successive matrices agree within the tolerance. So the tolerance moves the answer as much as the triangulation does: at `amax 0.5` the `ihp-sg13g2` sidewall coupling shifted 2 % across tolerance 0.05, 0.01 and 0.005 in the 2026-09 study.

The chain from geometry to the number in tables F to I:

1. KLayout triangulates and kpex writes a FasterCap `.lst` file.
2. FasterCap iterates as above and writes everything to `<cell>_FasterCap_Output.txt`. Its early iterations are routinely unphysical and it says so: iteration 0 of a 0.2 um sidewall run at `amax 2` produced a positive off-diagonal element, which a Maxwell capacitance matrix cannot have, and FasterCap printed `Warning: capacitance matrix has a non-negative off-diagonal element` and `is not diagonally dominant`. From iteration 1 on it is well formed. **These warnings live only in that log, which is not filed, so nothing downstream can see them.** Read the log before trusting a new setting.
3. kpex takes the **last** matrix in the log, divides every entry by 1e6 (the `.lst` geometry is in um), and writes it verbatim as `<cell>_FasterCap_Result_Matrix_Raw.csv`.
4. kpex replaces each off-diagonal pair by its mean, `(C_ij + C_ji) / 2`, leaves the diagonal alone, and writes `<cell>_FasterCap_Result_Matrix_Avg.csv`.

Neither CSV is FasterCap's own format. Both are kpex's.

**Raw and Avg differ only in symmetry, and each has one job.** The capacitance matrix must be symmetric (`C_ij = C_ji` follows from reciprocity), so every asymmetry in Raw is numerical error from the panelisation and the iterative solve. That makes it a free error estimate that needs no reference value. `read_kpex.py` in each bench therefore takes the **values** from Avg and the **error bar** from Raw:

```
coupling  C_ij = -M[i][j]                        from Avg
residual  M[i][i] - sum over j != i of -M[i][j]  from Avg
asymmetry sum |Raw_ij - Raw_ji| / sum max(...)   from Raw, weighted by magnitude,
                                                 entries below 0.1 fF ignored
```

Both files are needed, which is why `expected/fastercap/` keeps both.

A worked example from the 2026-09 `ihp-sg13g2` study, `sidewall_m1_s0p2` at `amax 0.1`, `tolerance 0.01`. Raw:

```
             g1_VSUBS      g2_$2         g3_$3
g1_VSUBS   1.21158e-14  -3.23667e-15  -3.22906e-15
g2_$2     -3.23082e-15   9.6119e-15   -6.21943e-15
g3_$2     -3.24395e-15  -6.2196e-15    9.62465e-15
```

`C(1,2)` and `C(2,1)` differ by 0.18 %, and the weighted asymmetry over the whole matrix is 0.16 %. Avg replaces both by -3.233745e-15. The wire-to-wire coupling reported in table H is `-(-6.219515e-15) = 6.2195 fF`, and net 2's far-field residual is `9.6119 - (3.2337 + 6.2195) = 0.159 fF`.

## Which solve a column shows

`expected/fastercap/<cell>_a<amax>_b<delaunay_b>_t<tolerance>/` encodes its settings in the directory name. `fc_finest(cell)` in `compare_engines.py` walks `FINE` from fine to coarse and takes the first setting that has a result, so the column is per cell the finest solve that exists. A run left in `netlist/pex/kpex/fastercap/` takes precedence over the filed one, which is why `make_fastercap_expected.sh --refresh` and a re-bless belong after a complete sweep only. The bench reports read `expected/` alone.

`make_fastercap_expected.sh --calibrate <cell>` sweeps one cell over a ladder of `amax` and tolerance and files nothing. Run it per PDK on the tightest gap and on a plate before producing a set. Neither "two successive `amax` agree" nor "the asymmetry is small" is a safe stopping rule on its own: the sequence is not monotone, and in the 2026-09 `ihp-sg13g2` study `amax 50` gave the tightest gap the *best* asymmetry of all the coarse runs while sitting 9.6 % below the converged value.

Aim for a reference an order tighter than the 5 % that `check_results.py` allows the FasterCap column to drift. A reference that is itself only good to 5 % makes the check unable to tell a real change from its own noise.

The calibrate table prints two values per point: the coupling between the two signal nets (tables G to I) and the largest coupling to the substrate (table F). Read the first for a sidewall cell and the second for a plate, whose pair is only the stray to the wire 60 um away. When the two classes need different settings, produce the set in two runs with `--cells`. `PROVENANCE.md` lists every filed solve, whichever run made it.

## The committed sets

All four sets were solved on 2026-11-30 and 2026-12-01 with kpex 0.12.0 in the IIC-OSIC-TOOLS nightly of 2026-11-30, at `--tolerance 0.01` and `--delaunay_b 0.5`, in two runs per bench: the five sidewall cells at `--amax "0.1 0.5 2 10 50"`, which table I shows in full, and the plates (`capsub_*`, `overlap_*`) at `--amax "2 50"`. Each bench's `PROVENANCE.md` lists every solve with its wall time and asymmetry.

The settings come from `--calibrate` on the tightest gap, `sidewall_m1_s0p2`, and on the plate `capsub_m1`, at `--threads 8` and `--timeout 3600` on a 64-thread host shared with other jobs. Coupling of the tightest gap in fF:

| amax, tolerance | ihp-sg13g2 | ihp-sg13cmos5l | gf180mcuD | sky130A |
|---|---|---|---|---|
| 50, 0.01 | 5.8973 | 5.9026 | 6.9499 | 5.6314 |
| 10, 0.01 | 5.8916 | 5.8971 | 6.9493 | 5.6282 |
| 2, 0.01 | 5.8876 | 5.8933 | 6.9516 | 5.6503 |
| 0.5, 0.05 | 6.0354 | 6.0413 | 7.1400 | 5.7471 |
| 0.5, 0.01 | 6.0898 | 6.0957 | 7.1741 | 5.7788 |
| 0.5, 0.005 | 6.1739 | 6.1798 | 7.1741 | 5.7788 |
| 0.1, 0.05 | 6.1879 | 6.1939 | 7.2417 | timeout |
| 0.1, 0.01 | 6.2196 | 6.2256 | 7.2417 | stopped |
| 0.1, 0.005 | timeout | timeout | 7.2417 | not run |

Plate to substrate of `capsub_m1` in fF, at tolerance 0.01 (0.05 changes it by less than 0.001 %). The `sky130A` plate was not calibrated.

| amax | ihp-sg13g2 | ihp-sg13cmos5l | gf180mcuD |
|---|---|---|---|
| 50 | 98.8726 | 98.5053 | 84.0358 |
| 10 | 98.7489 | 98.3976 | 83.7935 |
| 2 | 96.6750 | 96.2854 | 82.2062 |
| 0.5 | stopped | stopped | timeout at tolerance 0.05 |

"stopped" marks a point ended by hand once the timeouts next to it had settled the question.

What that means for the committed values:

- The sidewall coupling still rises from amax 0.5 to 0.1, by 2.1 % on the IHP stacks and 0.9 % on `gf180mcuD`, and at amax 0.1 the tolerance still moves the IHP value by 0.5 %. The quoted sidewall values are within about 1 % of converged, not the 0.5 % aimed for.
- The plate falls by about 2 % from amax 10 to 2 on every stack measured and does not solve at amax 0.5: the `gf180mcuD` plate there has 290898 panels, its first iteration took 10455 CPU seconds, and the solve timed out after an hour. The plate values are the amax 2 solve, with an error of the order of that last step, about 2 %.
- `sky130A` costs about 3.7 times the other stacks at the same amax, because its stack has more dielectric interfaces: at amax 50 the tightest gap has 11534 panels, 10644 of them dielectric, against 4333 and 3635 on `ihp-sg13g2`. Its sidewall solves at amax 0.1 (261444 panels, 13801 CPU seconds in the first iteration) did not finish within an hour, so its set solved them last, alone, with a longer timeout. They took 79 to 102 min each on 6 threads.
- Those five `sky130A` solves completed, but kpex exited with status 2 on each: its log file handle went stale on the host's shared NFS home about an hour before the end (`OSError: [Errno 116] Stale file handle` on closing the log), while FasterCap ran on and kpex still wrote both matrices and the netlist. The script records such a solve as failed and files nothing, so the five were filed by hand in its layout, and a run of the script that found every solve finished rewrote `PROVENANCE.md`. That is why the last-run table of `sky130A` shows 0 s.
- Producing the four sets took 4.9 h (`ihp-sg13g2`), 5.7 h (`ihp-sg13cmos5l`), 6.0 h (`gf180mcuD`) and 9.1 h (`sky130A`) of wall time on the shared host, with 33 FasterCap threads in all.
- The `Iteration time` in FasterCap's log is CPU time summed over the threads, not wall time.
- The `ihp-sg13g2` set of 2026-09 (kpex 0.3.15) gave the same tightest-gap coupling at amax 0.1 and tolerance 0.01 (6.2195 against 6.2196 fF). At the same tolerance kpex 0.12.0 reads 1.1 % lower at amax 2 and 0.5 % higher at amax 0.5, and the filed 2026-09 plate `capsub_m1` at amax 2 read 90.19 against 96.68 fF (7.2 %). Never mix kpex versions in one set.

## Running kpex FasterCap correctly

`--mesh` has no effect: kpex calls FasterCap in auto mode (`-a<tolerance>`), and FasterCap prints "Auto option overrides all other Manual settings". kpex 0.12.0 marks the option deprecated for that reason. The knobs that matter are `--delaunay_amax` and `--tolerance`.

Judge convergence from the raw-matrix asymmetry, which `read_kpex.py` reports weighted by magnitude and thresholded at 0.1 fF. Below about 0.2 % the answer has settled. The bench reports grey out rows above 5 %, which must not be quoted.

`--threads` becomes `OMP_NUM_THREADS` for FasterCap, and kpex's default is the core count times four, so set it explicitly on a shared machine. Threading a single cell scales poorly, because the KLayout triangulation and the LVS ahead of FasterCap are single-threaded. Solve many cells at once instead (`make_fastercap_expected.sh --jobs`).

kpex reports the far-field residual (`Cext_i_i`, flux leaving the simulation box) tied to the substrate net (VSUBS up to kpex 0.5.x, `sub!` since 0.6.1). It is a boundary artifact, not substrate capacitance, and belongs in its own column. And on a layout with devices the totals are not comparable to Magic at all: Magic excludes the device region because the compact models cover it, FasterCap treats gate and diffusion as plain conductors. Only device-less structures give an apples-to-apples capacitance comparison, which is why the benches are metal-only.

Never `pkill -f` a pattern that appears in your own command line. Use `pkill -x FasterCap`.
