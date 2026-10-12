<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR linear solve benchmark

How fast BUCHAR solves `A x = b`, measured across every solver it can reach:
the iterative methods written in `languages/buchar/stdlib/sparse.bu`, the
native direct solver built into the runtime, and each external provider pack
that has been built. The operators are sparse throughout - that is the
representation BUCHAR's solver surface is built on - but the question being
asked is about solving a linear system, not about sparse storage.

```powershell
python benchmarks/buchar/linear_solve/run.py --build dev
python benchmarks/buchar/linear_solve/run.py --build dev --mode accuracy
python benchmarks/buchar/linear_solve/run.py --build dev --mode quality
python benchmarks/buchar/linear_solve/run.py --build dev --onemkl --sizes 40,80
python benchmarks/buchar/linear_solve/run.py --build dev --mode accuracy --max-iterations 2000
```

## The clock is inside the program

`BUCLE/RUNTIME-10` gave BUCHAR `now()`, a monotonic clock whose measured step
on this toolchain is 100 ns. Each benchmark program therefore brackets the work
of its own lane and prints the seconds it measured; the driver reads that
number and invents none.

That replaces the original design, which had no clock in the language at all.
It timed whole processes and recovered a per-unit cost by running each lane at
`repeats` and again at `2 * repeats` and differencing - which did cancel
process startup, operator assembly, provider loading and symbolic analysis
without needing to know what they consisted of, but cost two calibrated process
runs per figure and could resolve nothing finer than the noise of a process
launch. Those costs are now simply outside the bracket, one process produces
one figure, and the resolution floor is the clock's own step.

**Every reported figure is the smallest of several brackets**, taken inside one
process. The minimum rather than the mean: on a clock every error source is
additive - scheduling, another process, a frequency change - so the smallest
sample is the least contaminated, and averaging folds contamination in rather
than out. Taking the trials in-process is what makes seven of them cost less
than the old design's two.

The wall time of the whole process is still recorded, as `seconds_process` in
the JSON. It is not the measurement. It is what makes the fixed cost visible
next to the measurement, which is the one thing the old estimator removed
without ever showing.

## Three modes, because they answer three questions

| Mode | Question | Figure |
| --- | --- | --- |
| `--mode speed` (default) | how fast is one iteration, or one call | time per iteration or call |
| `--mode accuracy` | how long to reach a required accuracy, and in how many iterations | total seconds and an iteration count |
| `--mode quality` | is the answer right | status and residual, no figure |

**Speed pins the work rather than converging to it.** Time-to-converge mixes
how fast an iteration is with how many iterations a method needs, and only the
first is a property of the implementation. So the iterative lanes set a
tolerance no residual reaches, run their full iteration count, and the figure
is time per iteration. A lane is expected to end at `ns_iteration_limit`; one
that ends early did not do the work its timing is divided by, so it is marked
`short` rather than tabulated. The tolerance is spelled `1.0e-300` rather than
zero because the standard library rejects a non-positive tolerance as
`ns_invalid_input`.

**Accuracy measures the whole path to the answer.** `--tolerance` is a
*relative* residual target; each program scales it by `||b||` before calling
the solver, because every stdlib convergence test compares an absolute residual
norm. That is what makes one `--tolerance` mean the same accuracy at every
problem size. For a preconditioned lane the factorisation is inside the
bracket, unlike in speed mode: a caller who needs a preconditioner pays for
building it, and this figure is what they pay in total. For a direct lane the
bracket holds the ordering, the numeric factorisation and the triangular
solves, for the same reason.

A lane that does not reach the tolerance within `--max-iterations` (or
`--iterations`, when that is not given) is reported as
`unconverged` with the residual it did reach. That is a finding about the
method - jacobi on a Laplacian is the textbook case - not a defect, and it does
not fail the run.

## Where the iteration count comes from

The stdlib solvers return a `numerical_status` and not a count, so the count is
**recovered rather than reported**: the program bisects `max_iterations` for
the smallest value that still returns `ns_success`. Every solver clears the
solution on entry, so a solve at `m` iterations is the same computation
whatever `m` was tried before it, and success is monotone in `m` - which is
what makes the search well defined. A probe at or above the answer converges
and returns early, so the whole search costs about `log2(cap)` solves. It runs
outside every timed region and before it, so the timed solve is the last thing
to touch the solution and the reported residual belongs to it.

Reporting the count from inside the solvers instead would change the signature
of every `linsolve_*` in `sparse.bu`, which is a language-surface decision and
not a benchmark's to take.

Two cautions on reading the count:

- **A GMRES "iteration" is an outer restart cycle**, not an inner Arnoldi step.
  `linsolve_gmres` treats `max_iterations` as the number of restart cycles,
  each running up to `restart` inner steps, so lanes 5, 13 and 14 count cycles
  and are comparable with each other rather than with lanes 1-4.
- **`lsqr` and `lsmr` test a normal-equation estimate**, not `||b - A x||`, so
  their achieved relative residual can land slightly outside `--tolerance`
  while the solver correctly reports success. The residual column shows what
  was actually reached, which is why it is printed beside every figure.

## What every row carries

| Column | Meaning |
| --- | --- |
| `dofs` | degrees of freedom - the length of the right-hand side |
| `nnz` | stored nonzeros of `A`, after duplicates are summed and zeros dropped |
| figure | time per iteration or call (speed), or total time to the tolerance (accuracy) |
| `it` | iterations the accuracy took, absent where the notion does not apply |
| `res` | `||A x - b|| / ||b||` of the solution the timed run produced |

`dofs` and `nnz` are read from the program (`b.dimensions(0)` and `a.nnz`)
rather than computed by the driver from `k`, so they describe the operator that
was actually assembled.

## Layout

| File | What it is |
| --- | --- |
| `bench.bu` | the iterative and preconditioner lanes, shared by both problems |
| `laplacian2d.bu` | 2-D five-point Laplacian, symmetric positive definite |
| `convdiff2d.bu` | 2-D convection-diffusion, nonsymmetric |
| `run.py` | the driver: builds, sweeps, tabulates |

The direct lanes are duplicated in the two problem files rather than shared,
because `direct_analysis` and `direct_factor` cannot cross a module boundary.

Each program reads `k`, `solver_id`, `repeats`, `iterations`, `restart`,
`trials`, `tolerance` and `mode` from stdin and prints `dofs`, `nnz`, `status`,
`residual`, `seconds` and `iterations`. One compiled executable therefore
serves the whole sweep.

## Lanes

| id | lane | id | lane |
| --- | --- | --- | --- |
| 0 | setup only | 15, 16 | `ic0`, `ilu0` factorisation |
| 1-9 | cg, jacobi, pcg, bicgstab, gmres, minres, tfqmr, lsqr, lsmr | 20-25 | native lu / llt / ldlt, analyse and factor+solve |
| 10-14 | iccg, icminres, ilubicgstab, pgmres, fgmres | 30-35 | the same six against an external provider |

Lane 0 now reports the assembly time of the operator and its right-hand side.
Nothing is subtracted from anything any more, so it is no longer a term in a
result - it is the one fixed cost every lane pays before its bracket opens, and
naming it is better than leaving a reader to infer it.

The analyse-only lanes and the two factorisation lanes are skipped in accuracy
mode: an analysis produces no solution and a factorisation on its own is not a
solve, so neither has a time-to-accuracy to report.

`convdiff2d` declines the lanes that require symmetry - cg, pcg, minres, iccg,
icminres, `ic0`, and the Cholesky factorisations. They would return a number,
and that number would be meaningless in a speed table; an inadmissible lane is
not a slow lane.

## Backends

Native is compiled in and always present. An external pack is used only if
built, and one that is not is skipped **visibly**, with the command that would
enable it - never silently replaced by the native solver, because the external
lanes ask for `dfp_external_required`, which refuses rather than falls back.

Which pack answers is not spellable in BUCHAR: the language has `dfp_native`,
`dfp_dense_reference`, `dfp_auto` and `dfp_external_required` and deliberately
no way to name a vendor, so a pack is chosen at run time by
**The benchmark never names a backend, and cannot.** Lanes 30-35 ask for
`dfp_external_required`; which library answers is decided outside the program
by `BUCHAR_DIRECT_PROVIDER` or by a `providers/direct_v1.index` beside the
running executable. That is why one source file benchmarks both backends, and
why a lane reports `provider unavailable` rather than "oneMKL missing" - the
program has no way to know which vendor it was denied. The reader's version of
this is `docs/howto/enable_external_direct_solvers.md`.

`BUCHAR_DIRECT_PROVIDER`. Comparing SuperLU against oneMKL is therefore the
*same executable run twice under different environments*.

```powershell
cmake --preset llvm-mingw-release-dev `
  -DBUCHAR_SUPERLU_ROOT="<devel tree of a built sequential SuperLU>" `
  -DBUCHAR_ONEMKL_ROOT="<oneMKL root holding include/ and lib/>"
cmake --build --preset build-llvm-mingw-release-dev
```

SuperLU's whole path from nothing installed to a built adapter is one script,
which also reconfigures the preset for you:

```powershell
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build dev
```

oneMKL additionally needs its pack staged, because the adapter imports Intel's
`mkl_rt` dispatcher and the loader resolves a provider's dependencies from the
provider's own directory only - never `%PATH%`, never the working directory.
`--onemkl` stages it into `local/tmp/benchmarks/linear_solve/` and reuses it
afterwards; it is several hundred megabytes of Intel runtime, which is why it
is opt-in.

**SuperLU offers LU only.** Its Cholesky lanes report
`ns_provider_capability_missing` and are shown as `unavailable` with no figure.
That is the capability negotiation working, not a failure.

## What this does not measure

- **Anything multi-threaded.** The provider ABI pins `thread_count` to 1, so
  every backend is compared sequentially. That is the honest common footing,
  and it is also the only one BUCHAR can currently ask for.
- **Memory or fill.** Time and nonzero count only. A factorisation that wins on
  time by allocating far more is not distinguished here; `nnz` describes the
  operator, never the factor.
- **Anything about a machine other than the one it ran on.** No figure here is
  a portable claim.

## Recorded results and their page

The published results are kept only as a record, and the page
[Linear solve](../../../docs/languages/buchar/benchmarks/buchar/linear_solve.md)
is drawn from it, beside the set's
[method page](../../../docs/languages/buchar/benchmarks/buchar/method.md).
`--record <machine>` runs all three modes and writes `results/<machine>.json`
in the format the cross-language records use - the rows of every mode, with the
commit and whether the tree was dirty, the BUCHAR tree with its version and
flags, the CPU, the OS, the date, the trials, the iteration budgets and the
sizes - and refuses a run in which any lane failed. Each external backend adds
its provider's name and version, read from the table of the library the run
loaded, and its licence; oneMKL is marked optional, because BUCHAR does not
ship Intel's runtime (DG-WEB-4-A). It takes no `--mode`, `--lanes` or
`--repeats`, because a page shows every mode and lane.

```powershell
python benchmarks/buchar/linear_solve/run.py --build stable --onemkl `
  --sizes 20,40,80,160 --max-iterations 2000 --record <machine>
python benchmarks/generate_content.py           # draw content/ from the record
python tests/docs/render_snippet_docs.py        # render the pages
```

`benchmarks/generate_content.py` draws `content/` from the record: a table per
mode, the provenance, the iterative and direct speed figures, and the accuracy
and quality figures at the largest size. The page's master is
`docs/languages/buchar/authoring/benchmarks/buchar/01_linear_solve_master.md`.
One reference machine records it, again for each release (DG-WEB-3-C).
