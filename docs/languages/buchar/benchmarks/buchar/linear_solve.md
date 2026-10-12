<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

![Time per iteration against the number of unknowns for each iterative method, on shared logarithmic axes. Solid lines are the Laplacian, dashed the convection-diffusion problem.](../../../../../benchmarks/buchar/linear_solve/content/iterative.svg)

*Figure 1.* Time per iteration against the number of unknowns for each iterative method, on shared logarithmic axes. Solid lines are the Laplacian, dashed the convection-diffusion problem.

![One factorisation and solve against the number of unknowns, for each backend, on shared logarithmic axes.](../../../../../benchmarks/buchar/linear_solve/content/direct.svg)

*Figure 2.* One factorisation and solve against the number of unknowns, for each backend, on shared logarithmic axes.

| Problem | Solver | Backend | n = 400 | n = 1 600 | n = 6 400 | n = 25 600 |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| Laplacian | cg | native | 3.81 µs | 11.9 µs | 51.6 µs | 346 µs |
|  | jacobi | native | 3.43 µs | 11.9 µs | 53.1 µs | 329 µs |
|  | pcg | native | 4.18 µs | 15.6 µs | 66.9 µs | 399 µs |
|  | bicgstab | native | 10.1 µs | 30.5 µs | 139 µs | 1.02 ms |
|  | gmres | native | 349 µs | 1.34 ms | 6.57 ms | 27.1 ms |
|  | minres | native | 3.71 µs | 19.3 µs | 62.2 µs | 287 µs |
|  | tfqmr | native | 7.27 µs | 29.4 µs | 135 µs | 565 µs |
|  | lsqr | native | 7.00 µs | 27.3 µs | 114 µs | 502 µs |
|  | lsmr | native | 7.06 µs | 30.3 µs | 144 µs | 531 µs |
|  | iccg | native | 11.6 µs | 49.6 µs | 242 µs | 976 µs |
|  | icminres | native | 11.0 µs | 45.8 µs | 228 µs | 968 µs |
|  | ilubicgstab | native | 20.6 µs | 83.6 µs | 397 µs | 1.84 ms |
|  | pgmres | native | 559 µs | 2.50 ms | 11.1 ms | 46.8 ms |
|  | fgmres | native | 1.70 ms | 10.4 ms | 53.0 ms | 311 ms |
|  | ic0 factorisation | native | 49.5 µs | 349 µs | 1.59 ms | 6.25 ms |
|  | ilu0 factorisation | native | 27.9 µs | 270 µs | 1.34 ms | 4.86 ms |
|  | lu analyse | native | 103 µs | 393 µs | 1.64 ms | 6.17 ms |
|  | lu analyse | SuperLU | 1.96 ms | 3.54 ms | 8.83 ms | 32.9 ms |
|  | lu analyse | oneMKL (optional) | 1.89 ms | 2.37 ms | 2.41 ms | 5.26 ms |
|  | lu factor+solve | native | 1.26 ms | 13.5 ms | 158 ms | 2.25 s |
|  | lu factor+solve | SuperLU | 1.92 ms | 6.63 ms | 28.0 ms | 163 ms |
|  | lu factor+solve | oneMKL (optional) | 2.88 ms | 13.9 ms | 72.3 ms | 248 ms |
|  | llt analyse | native | 228 µs | 1.01 ms | 5.21 ms | 34.5 ms |
|  | llt analyse | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt analyse | oneMKL (optional) | 1.84 ms | 2.07 ms | 3.75 ms | 5.80 ms |
|  | llt factor+solve | native | 335 µs | 3.06 ms | 26.6 ms | 385 ms |
|  | llt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt factor+solve | oneMKL (optional) | 2.30 ms | 10.7 ms | 72.9 ms | 199 ms |
|  | ldlt analyse | native | 230 µs | 1.09 ms | 5.79 ms | 35.4 ms |
|  | ldlt analyse | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt analyse | oneMKL (optional) | 2.03 ms | 2.85 ms | 5.68 ms | 5.51 ms |
|  | ldlt factor+solve | native | 392 µs | 2.88 ms | 26.8 ms | 338 ms |
|  | ldlt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt factor+solve | oneMKL (optional) | 2.30 ms | 11.1 ms | 58.6 ms | 201 ms |
| convection-diffusion | jacobi | native | 2.91 µs | 11.9 µs | 57.9 µs | 233 µs |
|  | bicgstab | native | 7.38 µs | 30.7 µs | 149 µs | 636 µs |
|  | gmres | native | 324 µs | 1.32 ms | 7.14 ms | 26.8 ms |
|  | tfqmr | native | 6.84 µs | 29.1 µs | 145 µs | 521 µs |
|  | lsqr | native | 6.46 µs | 26.5 µs | 144 µs | 489 µs |
|  | lsmr | native | 6.69 µs | 27.2 µs | 136 µs | 474 µs |
|  | ilubicgstab | native | 19.4 µs | 83.3 µs | 436 µs | 1.73 ms |
|  | pgmres | native | 519 µs | 2.27 ms | 11.8 ms | 53.4 ms |
|  | fgmres | native | 1.02 ms | 4.26 ms | 17.8 ms | 129 ms |
|  | ilu0 factorisation | native | 28.0 µs | 305 µs | 1.06 ms | 4.42 ms |
|  | lu analyse | native | 106 µs | 400 µs | 1.35 ms | 6.79 ms |
|  | lu analyse | SuperLU | 1.40 ms | 3.82 ms | 8.32 ms | 30.9 ms |
|  | lu analyse | oneMKL (optional) | 1.62 ms | 2.20 ms | 4.43 ms | 6.15 ms |
|  | lu factor+solve | native | 1.23 ms | 16.0 ms | 146 ms | 2.32 s |
|  | lu factor+solve | SuperLU | 1.19 ms | 6.76 ms | 27.8 ms | 177 ms |
|  | lu factor+solve | oneMKL (optional) | 2.59 ms | 14.4 ms | 56.7 ms | 249 ms |

Time per iteration for an iterative method, and per call for a factorisation or a direct solver's phase; the smallest of 7 trials. Every iterative method runs a pinned 50 iterations, and a GMRES iteration is a restart cycle of up to 30 inner steps. *unavailable* is a lane the backend does not offer.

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

![Time to reach the tolerance at the largest problem size, for every solver, on a logarithmic axis, with the iterations each one took.](../../../../../benchmarks/buchar/linear_solve/content/accuracy.svg)

*Figure 3.* Time to reach the tolerance at the largest problem size, for every solver, on a logarithmic axis, with the iterations each one took.

| Problem | Solver | Backend | n = 400 | n = 1 600 | n = 6 400 | n = 25 600 |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| Laplacian | cg | native | 223 µs, 56 it | 1.35 ms, 112 it | 13.0 ms, 221 it | 121 ms, 430 it |
|  | jacobi | native | 3.98 ms, 1416 it | no convergence (7.9e-5) | no convergence (2.1e-3) | no convergence (2.8e-3) |
|  | pcg | native | 216 µs, 56 it | 1.72 ms, 112 it | 18.5 ms, 221 it | 136 ms, 430 it |
|  | bicgstab | native | 342 µs, 43 it | 2.44 ms, 79 it | 22.3 ms, 156 it | 196 ms, 311 it |
|  | gmres | native | 1.09 ms, 3 it | 8.65 ms, 7 it | 156 ms, 24 it | 2.63 s, 79 it |
|  | minres | native | 194 µs, 55 it | 1.51 ms, 110 it | 13.3 ms, 215 it | 143 ms, 417 it |
|  | tfqmr | native | 330 µs, 45 it | 2.88 ms, 92 it | 27.0 ms, 187 it | 280 ms, 376 it |
|  | lsqr | native | 1.22 ms, 176 it | 19.4 ms, 666 it | no convergence (6.3e-3) | no convergence (6.4e-3) |
|  | lsmr | native | 1.31 ms, 178 it | 19.2 ms, 668 it | no convergence (6.9e-3) | no convergence (7.4e-3) |
|  | iccg | native | 335 µs, 23 it | 2.46 ms, 42 it | 18.7 ms, 79 it | 192 ms, 152 it |
|  | icminres | native | 315 µs, 22 it | 2.41 ms, 41 it | 19.2 ms, 77 it | 200 ms, 138 it |
|  | ilubicgstab | native | 354 µs, 15 it | 3.24 ms, 32 it | 21.4 ms, 54 it | 203 ms, 95 it |
|  | pgmres | native | 531 µs, 1 it | 3.71 ms, 2 it | 38.1 ms, 4 it | 597 ms, 10 it |
|  | fgmres | native | 647 µs, 1 it | 3.81 ms, 1 it | 26.5 ms, 1 it | 255 ms, 1 it |
|  | lu factor+solve | native | 1.36 ms | 14.5 ms | 162 ms | 2.44 s |
|  | lu factor+solve | SuperLU | 2.85 ms | 8.98 ms | 40.0 ms | 250 ms |
|  | lu factor+solve | oneMKL (optional) | 4.89 ms | 13.8 ms | 57.8 ms | 279 ms |
|  | llt factor+solve | native | 578 µs | 3.72 ms | 32.7 ms | 397 ms |
|  | llt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt factor+solve | oneMKL (optional) | 4.32 ms | 11.9 ms | 53.4 ms | 220 ms |
|  | ldlt factor+solve | native | 578 µs | 3.65 ms | 30.3 ms | 433 ms |
|  | ldlt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt factor+solve | oneMKL (optional) | 3.91 ms | 14.2 ms | 53.7 ms | 233 ms |
| convection-diffusion | jacobi | native | 686 µs, 127 it | 1.82 ms, 144 it | 8.92 ms, 151 it | 43.4 ms, 154 it |
|  | bicgstab | native | 359 µs, 26 it | 1.18 ms, 36 it | 4.38 ms, 31 it | 23.9 ms, 30 it |
|  | gmres | native | 739 µs, 2 it | 2.48 ms, 2 it | 9.59 ms, 2 it | 56.6 ms, 2 it |
|  | tfqmr | native | 254 µs, 31 it | 1.59 ms, 52 it | 5.48 ms, 43 it | 26.7 ms, 43 it |
|  | lsqr | native | 889 µs, 116 it | 4.18 ms, 146 it | 18.6 ms, 154 it | 129 ms, 155 it |
|  | lsmr | native | 944 µs, 117 it | 4.34 ms, 145 it | 18.4 ms, 153 it | 104 ms, 154 it |
|  | ilubicgstab | native | 221 µs, 7 it | 1.34 ms, 7 it | 3.83 ms, 7 it | 19.0 ms, 7 it |
|  | pgmres | native | 383 µs, 1 it | 1.76 ms, 1 it | 4.52 ms, 1 it | 19.8 ms, 1 it |
|  | fgmres | native | 487 µs, 1 it | 3.22 ms, 1 it | 6.48 ms, 1 it | 25.3 ms, 1 it |
|  | lu factor+solve | native | 1.41 ms | 25.5 ms | 164 ms | 2.21 s |
|  | lu factor+solve | SuperLU | 3.08 ms | 12.9 ms | 35.9 ms | 219 ms |
|  | lu factor+solve | oneMKL (optional) | 4.63 ms | 17.5 ms | 68.2 ms | 264 ms |

Time to a relative residual of 1e-8, the smallest of 7 trials, with the iterations it took. It includes every preconditioner or factorisation the method builds, and a direct solver's analysis, factorisation and solve. A method that does not converge within 2 000 iterations shows the residual it reached.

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

![The relative residual each solver reaches at the largest problem size, on a logarithmic axis.](../../../../../benchmarks/buchar/linear_solve/content/quality.svg)

*Figure 4.* The relative residual each solver reaches at the largest problem size, on a logarithmic axis.

| Problem | Solver | Backend | n = 400 | n = 1 600 | n = 6 400 | n = 25 600 |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| Laplacian | cg | native | 2.5e-7 | 7.5e-3 | 2.9e-2 | 3.1e-2 |
|  | jacobi | native | 4.7e-2 | 4.6e-2 | 4.6e-2 | 4.7e-2 |
|  | pcg | native | 2.5e-7 | 7.5e-3 | 2.9e-2 | 3.1e-2 |
|  | bicgstab | native | 3.5e-12 | 7.1e-4 | 5.7e-3 | 4.9e-3 |
|  | gmres | native | 1.4e-15 | 2.4e-15 | 5.0e-15 | 1.1e-6 |
|  | minres | native | 2.0e-7 | 2.8e-3 | 7.1e-3 | 7.4e-3 |
|  | tfqmr | native | 3.2e-12 | 3.8e-3 | 1.6e-1 | 1.9e-1 |
|  | lsqr | native | 8.0e-2 | 9.6e-2 | 1.0e-1 | 1.0e-1 |
|  | lsmr | native | 8.4e-2 | 1.1e-1 | 1.1e-1 | 1.1e-1 |
|  | iccg | native | 3.1e-15 | 2.2e-11 | 6.9e-6 | 4.3e-3 |
|  | icminres | native | 3.4e-15 | 1.6e-11 | 3.5e-6 | 9.3e-4 |
|  | ilubicgstab | native | 3.5e-15 | 6.1e-15 | 2.8e-8 | 2.1e-4 |
|  | pgmres | native | 6.8e-16 | 8.3e-16 | 1.0e-15 | 1.4e-15 |
|  | fgmres | native | 9.5e-16 | 2.1e-15 | 1.4e-15 | 2.1e-15 |
|  | lu factor+solve | native | 1.6e-15 | 3.0e-15 | 5.7e-15 | 1.1e-14 |
|  | lu factor+solve | SuperLU | 1.2e-15 | 1.6e-15 | 2.1e-15 | 3.1e-15 |
|  | lu factor+solve | oneMKL (optional) | 6.6e-16 | 8.4e-16 | 1.0e-15 | 1.5e-15 |
|  | llt factor+solve | native | 1.5e-15 | 2.5e-15 | 4.4e-15 | 8.2e-15 |
|  | llt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt factor+solve | oneMKL (optional) | 7.5e-16 | 9.9e-16 | 1.2e-15 | 1.8e-15 |
|  | ldlt factor+solve | native | 1.4e-15 | 2.3e-15 | 4.3e-15 | 8.1e-15 |
|  | ldlt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt factor+solve | oneMKL (optional) | 7.3e-16 | 9.9e-16 | 1.3e-15 | 1.8e-15 |
| convection-diffusion | jacobi | native | 7.5e-4 | 1.4e-3 | 1.9e-3 | 2.3e-3 |
|  | bicgstab | native | 2.7e-15 | 2.5e-13 | 6.4e-14 | 1.1e-13 |
|  | gmres | native | 1.4e-16 | 3.4e-16 | 4.4e-16 | 4.0e-16 |
|  | tfqmr | native | 3.7e-15 | 3.6e-9 | 9.1e-11 | 6.9e-12 |
|  | lsqr | native | 5.2e-4 | 2.3e-3 | 2.6e-3 | 2.2e-3 |
|  | lsmr | native | 6.2e-4 | 3.4e-3 | 3.5e-3 | 2.9e-3 |
|  | ilubicgstab | native | 1.5e-15 | 2.0e-15 | 2.0e-15 | 2.0e-15 |
|  | pgmres | native | 9.0e-17 | 3.3e-16 | 3.9e-16 | 3.3e-16 |
|  | fgmres | native | 7.5e-16 | 6.4e-16 | 9.8e-16 | 1.3e-15 |
|  | lu factor+solve | native | 1.3e-15 | 1.8e-15 | 2.4e-15 | 3.1e-15 |
|  | lu factor+solve | SuperLU | 1.0e-15 | 1.3e-15 | 1.5e-15 | 1.7e-15 |
|  | lu factor+solve | oneMKL (optional) | 5.1e-16 | 6.5e-16 | 7.2e-16 | 7.1e-16 |

The relative residual ||A x - b|| / ||b|| of one run: after 50 pinned iterations for an iterative method, and after one solve for a direct one.

Every direct solver, on every backend, leaves a relative residual near
`1e-14` or below.

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i5-8350u: Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-12, at commit `179a7d6a`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win); its native direct solver is compiled into every program |
| SuperLU | SuperLU (sequential), 7.0.1; BSD-3-Clause (Lawrence Berkeley National Laboratory) |
| oneMKL | Intel oneMKL PARDISO, Intel(R) oneAPI Math Kernel Library Version 2026.1-Product Build 20260612 for Intel(R) 64 architecture applications; Intel Simplified Software License; optional - BUCHAR does not ship this library, and a reader needs their own copy to reproduce its rows |
| Python | Python 3.13.15, driving the runs |
| Trials | the smallest of 7, each timed inside the program; one run in quality mode |
| Iterations | 50 pinned in speed and quality modes; at most 2 000 to reach 1e-8 in accuracy mode; GMRES restarts every 30 |
| Sizes | k = 20, 40, 80, 160, so n = 400, 1 600, 6 400, 25 600 unknowns |

## What this does not measure

- **More than one thread.** Every backend runs sequentially, which is the
  common footing all three share.
- **Memory or fill.** Time and residual only; a factorisation that is faster
  because it allocates more is not told apart.
- **A tuned iteration count.** Speed pins every method to the same number of
  iterations, and accuracy to the same tolerance; neither chooses the best
  setting for a method.
