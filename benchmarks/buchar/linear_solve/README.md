# BUCHAR linear solve benchmark

How fast BUCHAR solves `A x = b`, measured across every solver it can reach:
the iterative methods written in `languages/buchar/stdlib/sparse.bu`, the
native direct solver built into the runtime, and each external provider pack
that has been built. The operators are sparse throughout - that is the
representation BUCHAR's solver surface is built on - but the question being
asked is about solving a linear system, not about sparse storage.

```powershell
python benchmarks/buchar/linear_solve/run.py --build dev
python benchmarks/buchar/linear_solve/run.py --build dev --mode quality
python benchmarks/buchar/linear_solve/run.py --build dev --onemkl --sizes 40,80
```

## The constraint that shapes everything here

**BUCHAR has no clock.** None of its builtins reads a monotonic time, so a
BUCHAR program cannot time itself. The only clock available is the one around a
whole process, and the design below is what that fact forces.

**Which external provider answers is not spellable in BUCHAR either.** The
language has `dfp_native`, `dfp_dense_reference`, `dfp_auto` and
`dfp_external_required`, and deliberately no way to name a vendor - so no
BUCHAR program can depend on one being installed. A pack is chosen at run time
by `BUCHAR_DIRECT_PROVIDER`. Comparing SuperLU against oneMKL is therefore the
*same executable run twice under different environments*, never one program
choosing between them.

## How a number is produced

**Fixed cost is cancelled, not subtracted.** Each lane is timed at `repeats`
and again at `2 * repeats`; the difference divided by `repeats` is the marginal
cost of one unit of work. Process startup, operator assembly, right-hand-side
formation, provider library loading and symbolic analysis are identical in both
runs and drop out exactly, whatever they consist of.

This replaced an earlier design that subtracted a setup-only lane, and the
replacement was not cosmetic. A setup lane never loads a provider, so it could
not subtract one: the first oneMKL figures were dominated by mapping several
hundred megabytes of Intel runtime and read **66 ms per call** where the true
marginal cost is **2.4 ms**. A slope removes fixed cost without needing to know
what the fixed cost is.

**Work is pinned, not converged to.** Time-to-converge mixes how fast an
iteration is with how many iterations a method needs; only the first is a
property of the implementation. So the iterative lanes set a tolerance no
residual reaches and run their full iteration count, and the figure reported is
time per iteration. A lane is expected to end at `ns_iteration_limit`, and a
lane that ends early did not do the work its timing is divided by - so it is
marked `short` rather than tabulated.

The tolerance is spelled `1.0e-300` rather than zero because the standard
library rejects a non-positive tolerance as `ns_invalid_input`.

**The minimum of several trials is reported.** On a wall clock every error
source is additive, so the smallest sample is the least contaminated; averaging
folds contamination in rather than out.

## Correctness is a separate lane

`--mode quality` runs each lane once and reports only status and relative
residual. It is deterministic and makes no timing claim, which is why it is
separate: a timing run is never the thing that decides whether a solver is
right.

## Layout

| File | What it is |
| --- | --- |
| `bench.bu` | the iterative and preconditioner lanes, shared by both problems |
| `laplacian2d.bu` | 2-D five-point Laplacian, symmetric positive definite |
| `convdiff2d.bu` | 2-D convection-diffusion, nonsymmetric |
| `run.py` | the driver: builds, sweeps, times, reports |

The direct lanes are duplicated in the two problem files rather than shared,
because `direct_analysis` and `direct_factor` cannot cross a module boundary.

Each program reads `k`, `solver_id`, `repeats`, `iterations`, `restart` from
stdin and prints `n`, `stored`, `status`, `residual`. One compiled executable
therefore serves the whole sweep.

## Lanes

| id | lane | id | lane |
| --- | --- | --- | --- |
| 0 | setup only | 15, 16 | `ic0`, `ilu0` factorisation |
| 1-9 | cg, jacobi, pcg, bicgstab, gmres, minres, tfqmr, lsqr, lsmr | 20-25 | native lu / llt / ldlt, analyse and factor+solve |
| 10-14 | iccg, icminres, ilubicgstab, pgmres, fgmres | 30-35 | the same six against an external provider |

`convdiff2d` declines the lanes that require symmetry - cg, pcg, minres, iccg,
icminres, `ic0`, and the Cholesky factorisations. They would return a number,
and that number would be meaningless in a speed table; an inadmissible lane is
not a slow lane.

**A GMRES "iteration" is an outer restart cycle**, not an inner Arnoldi step.
`linsolve_gmres` treats `max_iterations` as the number of restart cycles, each
running up to `restart` inner steps, so lanes 5, 13 and 14 report time per
cycle and are perhaps thirty times a CG iteration by construction. They are
comparable with each other, not with lanes 1-4.

## Backends

Native is compiled in and always present. An external pack is used only if
built, and one that is not is skipped **visibly**, with the command that would
enable it - never silently replaced by the native solver, because the external
lanes ask for `dfp_external_required`, which refuses rather than falls back.

```powershell
cmake --preset llvm-mingw-release-dev `
  -DBUCHAR_SUPERLU_ROOT="<devel tree of a built sequential SuperLU>" `
  -DBUCHAR_ONEMKL_ROOT="<oneMKL root holding include/ and lib/>"
cmake --build --preset build-llvm-mingw-release-dev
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
- **Memory or fill.** Time only. A factorisation that wins on time by
  allocating far more is not distinguished here.
- **Convergence rate.** `--mode quality` reports residual after a fixed
  iteration count; it does not measure iterations-to-tolerance.
- **Anything about a machine other than the one it ran on.** No figure here is
  a portable claim.

## Reading the results

The interesting comparison is not one number but how a number scales. On the
Laplacian, going from n=1600 to n=6400 - four times the unknowns - LU
factor-and-solve grew about 12x on the native solver and about 4x on both
external providers. That gap is the fill-reducing ordering the native solver
does not yet have, and it is the kind of thing this benchmark exists to make
visible: at n=1600 the native LU looks competitive, and at n=6400 it is five
times slower than SuperLU.
