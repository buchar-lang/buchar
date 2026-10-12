<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/buchar/linear_solve.md","benchmark":"benchmarks/buchar/linear_solve"} -->
# Linear solve - every solver BUCHAR can reach

How fast BUCHAR solves a sparse linear system `A x = b`, and how accurately,
across every solver one program can reach: the iterative methods of the
standard library, the direct solver compiled into every BUCHAR program, and
the SuperLU and Intel oneMKL libraries, loaded at run time through BUCHAR's
direct-solver provider interface. Three questions, each answered by its own
mode:

| Mode | Question | Figure |
| --- | --- | --- |
| speed | how fast is one iteration, or one factorisation | time per iteration or per call |
| accuracy | how long does it take to reach a required accuracy | total time, and the iterations it took |
| quality | is the answer right | the residual reached |

The rules every benchmark in this set keeps are on
[How BUCHAR's own benchmarks are measured](method.md). The solvers themselves
are documented in [Linear algebra](../../reference/linear_algebra.md).

## The problems

Two operators on a `k x k` grid, so `n = k^2` unknowns, each with the same
five-point pattern of about `5n` stored entries:

| Problem | Operator |
| --- | --- |
| Laplacian | the five-point Laplacian: symmetric positive definite, so every method and every factorisation is admissible |
| convection-diffusion | the same pattern with a convection term, so each axis's two off-diagonals differ; it is nonsymmetric, and strictly diagonally dominant |

The right-hand side is computed from a chosen exact solution, so every system
has a known answer. The convection-diffusion problem does not run the methods
that require a symmetric operator - `cg`, `pcg`, `minres`, `iccg`, `icminres`,
the IC(0) factorisation and both Cholesky factorisations - because on it they
would return a number with no meaning.

## The solvers

| Lane | What it is |
| --- | --- |
| `cg`, `minres` | conjugate gradients and MINRES, for symmetric operators |
| `pcg` | conjugate gradients with the diagonal as a Jacobi preconditioner |
| `jacobi` | the Jacobi iteration |
| `bicgstab`, `tfqmr` | BiCGSTAB and TFQMR, for general operators |
| `gmres` | restarted GMRES |
| `lsqr`, `lsmr` | least-squares methods |
| `iccg`, `icminres` | `cg` and `minres` preconditioned by IC(0), an incomplete Cholesky factor |
| `ilubicgstab`, `pgmres` | `bicgstab` and `gmres` preconditioned by ILU(0), an incomplete LU factor |
| `fgmres` | flexible GMRES, preconditioned by a short ILU(0)-preconditioned BiCGSTAB solve |
| `ic0`, `ilu0` | building the IC(0) and ILU(0) factors alone |
| `lu`, `llt`, `ldlt` | sparse direct LU, Cholesky `L L^T` and `L D L^T`, each as an analysis of the pattern and as a factorisation and solve |

## The backends

| Backend | What it is |
| --- | --- |
| native | BUCHAR's own sparse direct solver, compiled into every program |
| SuperLU | SuperLU, sequential, shipped with BUCHAR as a provider pack. It offers LU only, so its Cholesky lanes are *unavailable* |
| oneMKL (optional) | Intel oneMKL PARDISO. BUCHAR ships the adapter but not Intel's runtime, so this backend is **optional**: a reader needs their own oneMKL to reproduce its rows. [How to enable the SuperLU and oneMKL direct solvers](../../../../howto/enable_external_direct_solvers.md) shows how |

The iterative methods are BUCHAR code and run the same whichever backend is
present, so they are measured once. A direct lane run against SuperLU or
oneMKL asks for an external solver and refuses to fall back to the native one,
so a backend that is absent can never be measured in its place.

## Speed

Speed pins the work instead of converging to an answer. Every iterative method
runs a fixed number of iterations against a tolerance no residual reaches, and
the figure is the time per iteration: a property of the implementation,
separated from how many iterations a method happens to need. A
preconditioner is built once, before the timing, as it would be by a program
solving many systems with one matrix; building it is timed on its own, as the
`ic0` and `ilu0` lanes. A GMRES iteration is a whole restart cycle, so the
three GMRES lanes are comparable with one another and not with the other
methods.

<!-- benchmark-figure {"file":"content/iterative.svg","caption":"Time per iteration against the number of unknowns for each iterative method, on shared logarithmic axes. Solid lines are the Laplacian, dashed the convection-diffusion problem."} -->

<!-- benchmark-figure {"file":"content/direct.svg","caption":"One factorisation and solve against the number of unknowns, for each backend, on shared logarithmic axes."} -->

<!-- benchmark-table {"file":"content/speed.md"} -->

The direct solvers are where the backends part. On the smallest problems the
native solver is as fast as either library, or faster, and its Cholesky
factorisations stay ahead of oneMKL's until the largest size. As the problem
grows its LU falls behind both libraries, until it is an order of magnitude
slower than SuperLU's: its factorisation time grows faster with the number of
unknowns than either library's.

## Accuracy

Accuracy times the whole path to an answer: each lane solves until its
relative residual reaches the tolerance, and the figure is the total time,
including the preconditioner or factorisation the method builds, beside the
number of iterations it took. A direct lane's time holds its analysis,
factorisation and solve. The iteration count is found by searching for the
smallest iteration limit at which the method succeeds, outside the timing.

<!-- benchmark-figure {"file":"content/accuracy.svg","caption":"Time to reach the tolerance at the largest problem size, for every solver, on a logarithmic axis, with the iterations each one took."} -->

<!-- benchmark-table {"file":"content/accuracy.md"} -->

Accuracy disagrees with speed often enough to be worth reading against it. On
the Laplacian, `iccg` needs well under half the iterations of `cg`, and `cg`
still reaches the tolerance first at every size: an IC(0) iteration costs more
than the iterations it saves. On the larger Laplacian problems `cg` is the
fastest route to the answer of all, the direct solvers included. On the
convection-diffusion problem, `ilubicgstab` needs seven iterations at every
size. `jacobi`, `lsqr` and `lsmr` do not reach the tolerance on the larger
Laplacian problems within the iteration cap, which is a property of those
methods on that operator and not a failure.

`lsqr` and `lsmr` stop on an estimate for the normal equations rather than on
`||b - A x||` itself, so the residual they reach can sit slightly outside the
tolerance while they correctly report success.

## Quality

Quality runs each lane once and reports the residual of the solution it
produced. For an iterative method that is the residual after the pinned
iterations of the speed mode, which shows how far each method gets in the same
number of steps; for a direct solver it is the residual of one solve.

<!-- benchmark-figure {"file":"content/quality.svg","caption":"The relative residual each solver reaches at the largest problem size, on a logarithmic axis."} -->

<!-- benchmark-table {"file":"content/quality.md"} -->

Every direct solver, on every backend, leaves a relative residual near
`1e-14` or below.

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **More than one thread.** Every backend runs sequentially, which is the
  common footing all three share.
- **Memory or fill.** Time and residual only; a factorisation that is faster
  because it allocates more is not told apart.
- **A tuned iteration count.** Speed pins every method to the same number of
  iterations, and accuracy to the same tolerance; neither chooses the best
  setting for a method.
