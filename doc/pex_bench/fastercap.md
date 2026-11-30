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

## Running kpex FasterCap correctly

`--mesh` has no effect: kpex calls FasterCap in auto mode (`-a<tolerance>`), and FasterCap prints "Auto option overrides all other Manual settings". kpex 0.12.0 marks the option deprecated for that reason. The knobs that matter are `--delaunay_amax` and `--tolerance`.

Judge convergence from the raw-matrix asymmetry, which `read_kpex.py` reports weighted by magnitude and thresholded at 0.1 fF. Below about 0.2 % the answer has settled. The bench reports grey out rows above 5 %, which must not be quoted.

`--threads` becomes `OMP_NUM_THREADS` for FasterCap, and kpex's default is the core count times four, so set it explicitly on a shared machine. Threading a single cell scales poorly, because the KLayout triangulation and the LVS ahead of FasterCap are single-threaded. Solve many cells at once instead (`make_fastercap_expected.sh --jobs`).

kpex reports the far-field residual (`Cext_i_i`, flux leaving the simulation box) tied to the substrate net (VSUBS up to kpex 0.5.x, `sub!` since 0.6.1). It is a boundary artifact, not substrate capacitance, and belongs in its own column. And on a layout with devices the totals are not comparable to Magic at all: Magic excludes the device region because the compact models cover it, FasterCap treats gate and diffusion as plain conductors. Only device-less structures give an apples-to-apples capacitance comparison, which is why the benches are metal-only.

Never `pkill -f` a pattern that appears in your own command line. Use `pkill -x FasterCap`.
