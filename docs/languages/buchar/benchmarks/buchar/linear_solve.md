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
| Laplacian | cg | native | 1.18 µs | 4.84 µs | 20.7 µs | 93.0 µs |
|  | jacobi | native | 1.49 µs | 7.55 µs | 24.2 µs | 110 µs |
|  | pcg | native | 1.74 µs | 11.2 µs | 32.1 µs | 148 µs |
|  | bicgstab | native | 3.39 µs | 14.4 µs | 64.5 µs | 246 µs |
|  | gmres | native | 136 µs | 547 µs | 2.30 ms | 9.91 ms |
|  | minres | native | 1.56 µs | 7.32 µs | 30.7 µs | 132 µs |
|  | tfqmr | native | 3.65 µs | 14.6 µs | 63.8 µs | 263 µs |
|  | lsqr | native | 2.96 µs | 12.9 µs | 57.1 µs | 236 µs |
|  | lsmr | native | 3.09 µs | 13.8 µs | 57.1 µs | 236 µs |
|  | iccg | native | 5.54 µs | 24.2 µs | 101 µs | 452 µs |
|  | icminres | native | 5.09 µs | 23.9 µs | 98.4 µs | 456 µs |
|  | ilubicgstab | native | 9.25 µs | 43.6 µs | 179 µs | 808 µs |
|  | pgmres | native | 232 µs | 1.00 ms | 4.19 ms | 18.1 ms |
|  | fgmres | native | 709 µs | 4.32 ms | 23.3 ms | 117 ms |
|  | ic0 factorisation | native | 20.8 µs | 145 µs | 677 µs | 2.46 ms |
|  | ilu0 factorisation | native | 10.4 µs | 105 µs | 501 µs | 1.85 ms |
|  | lu analyse | native | 55.1 µs | 217 µs | 717 µs | 2.67 ms |
|  | lu analyse | SuperLU | 955 µs | 2.51 ms | 7.99 ms | 26.8 ms |
|  | lu analyse | oneMKL (optional) | 979 µs | 1.11 ms | 1.38 ms | 2.38 ms |
|  | lu factor+solve | native | 601 µs | 5.20 ms | 61.2 ms | 839 ms |
|  | lu factor+solve | SuperLU | 1.14 ms | 6.00 ms | 32.9 ms | 212 ms |
|  | lu factor+solve | oneMKL (optional) | 1.57 ms | 6.74 ms | 28.9 ms | 132 ms |
|  | llt analyse | native | 122 µs | 481 µs | 2.40 ms | 15.4 ms |
|  | llt analyse | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt analyse | oneMKL (optional) | 1.03 ms | 1.20 ms | 1.60 ms | 2.61 ms |
|  | llt factor+solve | native | 146 µs | 1.10 ms | 12.0 ms | 170 ms |
|  | llt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt factor+solve | oneMKL (optional) | 1.44 ms | 5.39 ms | 22.9 ms | 105 ms |
|  | ldlt analyse | native | 103 µs | 473 µs | 2.48 ms | 15.6 ms |
|  | ldlt analyse | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt analyse | oneMKL (optional) | 1.25 ms | 1.07 ms | 1.39 ms | 2.49 ms |
|  | ldlt factor+solve | native | 133 µs | 1.13 ms | 12.4 ms | 171 ms |
|  | ldlt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt factor+solve | oneMKL (optional) | 1.04 ms | 5.54 ms | 23.6 ms | 108 ms |
| convection-diffusion | jacobi | native | 1.49 µs | 5.99 µs | 25.0 µs | 113 µs |
|  | bicgstab | native | 3.60 µs | 14.6 µs | 58.3 µs | 259 µs |
|  | gmres | native | 141 µs | 563 µs | 2.29 ms | 9.79 ms |
|  | tfqmr | native | 3.47 µs | 14.3 µs | 58.2 µs | 261 µs |
|  | lsqr | native | 3.09 µs | 13.4 µs | 53.0 µs | 227 µs |
|  | lsmr | native | 3.04 µs | 13.5 µs | 56.4 µs | 239 µs |
|  | ilubicgstab | native | 9.32 µs | 41.7 µs | 177 µs | 810 µs |
|  | pgmres | native | 227 µs | 980 µs | 4.13 ms | 18.1 ms |
|  | fgmres | native | 456 µs | 1.93 ms | 8.12 ms | 50.3 ms |
|  | ilu0 factorisation | native | 10.4 µs | 105 µs | 606 µs | 1.94 ms |
|  | lu analyse | native | 54.2 µs | 245 µs | 743 µs | 2.82 ms |
|  | lu analyse | SuperLU | 941 µs | 2.56 ms | 8.10 ms | 27.0 ms |
|  | lu analyse | oneMKL (optional) | 977 µs | 1.06 ms | 1.40 ms | 2.50 ms |
|  | lu factor+solve | native | 756 µs | 5.20 ms | 63.7 ms | 851 ms |
|  | lu factor+solve | SuperLU | 1.16 ms | 5.91 ms | 33.8 ms | 210 ms |
|  | lu factor+solve | oneMKL (optional) | 1.35 ms | 6.61 ms | 29.6 ms | 130 ms |

Time per iteration for an iterative method, and per call for a factorisation or a direct solver's phase; the smallest of 7 trials. Every iterative method runs a pinned 50 iterations, and a GMRES iteration is a restart cycle of up to 30 inner steps. *unavailable* is a lane the backend does not offer.

The direct solvers are where the backends part. On the smallest problems the
native solver is as fast as either library, or faster, and its Cholesky
factorisations stay ahead of oneMKL's until the largest size. As the problem
grows its LU falls behind both libraries, until it is about four times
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
| Laplacian | cg | native | 66.3 µs, 56 it | 546 µs, 112 it | 4.57 ms, 221 it | 40.2 ms, 430 it |
|  | jacobi | native | 1.85 ms, 1416 it | no convergence (7.9e-5) | no convergence (2.1e-3) | no convergence (2.8e-3) |
|  | pcg | native | 96.0 µs, 56 it | 783 µs, 112 it | 6.52 ms, 221 it | 54.2 ms, 430 it |
|  | bicgstab | native | 145 µs, 43 it | 1.10 ms, 79 it | 8.91 ms, 156 it | 76.5 ms, 311 it |
|  | gmres | native | 431 µs, 3 it | 3.56 ms, 7 it | 54.3 ms, 24 it | 767 ms, 79 it |
|  | minres | native | 93.9 µs, 55 it | 745 µs, 110 it | 5.97 ms, 215 it | 51.0 ms, 417 it |
|  | tfqmr | native | 149 µs, 45 it | 1.35 ms, 92 it | 10.6 ms, 187 it | 94.1 ms, 376 it |
|  | lsqr | native | 517 µs, 176 it | 8.37 ms, 666 it | no convergence (6.3e-3) | no convergence (6.4e-3) |
|  | lsmr | native | 537 µs, 178 it | 8.47 ms, 668 it | no convergence (6.9e-3) | no convergence (7.4e-3) |
|  | iccg | native | 145 µs, 23 it | 1.14 ms, 42 it | 8.59 ms, 79 it | 70.0 ms, 152 it |
|  | icminres | native | 137 µs, 22 it | 1.13 ms, 41 it | 8.22 ms, 77 it | 63.0 ms, 138 it |
|  | ilubicgstab | native | 149 µs, 15 it | 1.45 ms, 32 it | 10.1 ms, 54 it | 76.1 ms, 95 it |
|  | pgmres | native | 208 µs, 1 it | 1.56 ms, 2 it | 15.9 ms, 4 it | 175 ms, 10 it |
|  | fgmres | native | 281 µs, 1 it | 1.71 ms, 1 it | 12.3 ms, 1 it | 88.8 ms, 1 it |
|  | lu factor+solve | native | 518 µs | 5.24 ms | 62.9 ms | 858 ms |
|  | lu factor+solve | SuperLU | 2.18 ms | 8.82 ms | 41.3 ms | 237 ms |
|  | lu factor+solve | oneMKL (optional) | 2.37 ms | 7.97 ms | 30.3 ms | 134 ms |
|  | llt factor+solve | native | 241 µs | 1.58 ms | 14.1 ms | 185 ms |
|  | llt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | llt factor+solve | oneMKL (optional) | 2.16 ms | 6.41 ms | 24.5 ms | 106 ms |
|  | ldlt factor+solve | native | 234 µs | 1.62 ms | 14.4 ms | 185 ms |
|  | ldlt factor+solve | SuperLU | unavailable | unavailable | unavailable | unavailable |
|  | ldlt factor+solve | oneMKL (optional) | 2.15 ms | 6.59 ms | 25.3 ms | 109 ms |
| convection-diffusion | jacobi | native | 179 µs, 127 it | 823 µs, 144 it | 3.71 ms, 151 it | 16.9 ms, 154 it |
|  | bicgstab | native | 89.0 µs, 26 it | 514 µs, 36 it | 1.86 ms, 31 it | 7.62 ms, 30 it |
|  | gmres | native | 205 µs, 2 it | 997 µs, 2 it | 3.93 ms, 2 it | 16.0 ms, 2 it |
|  | tfqmr | native | 106 µs, 31 it | 753 µs, 52 it | 2.55 ms, 43 it | 11.2 ms, 43 it |
|  | lsqr | native | 340 µs, 116 it | 1.83 ms, 146 it | 8.02 ms, 154 it | 34.0 ms, 155 it |
|  | lsmr | native | 351 µs, 117 it | 1.90 ms, 145 it | 8.35 ms, 153 it | 35.0 ms, 154 it |
|  | ilubicgstab | native | 70.6 µs, 7 it | 422 µs, 7 it | 1.86 ms, 7 it | 7.79 ms, 7 it |
|  | pgmres | native | 125 µs, 1 it | 601 µs, 1 it | 2.51 ms, 1 it | 8.64 ms, 1 it |
|  | fgmres | native | 181 µs, 1 it | 815 µs, 1 it | 3.41 ms, 1 it | 12.2 ms, 1 it |
|  | lu factor+solve | native | 530 µs | 5.08 ms | 63.9 ms | 845 ms |
|  | lu factor+solve | SuperLU | 2.19 ms | 8.97 ms | 40.9 ms | 239 ms |
|  | lu factor+solve | oneMKL (optional) | 2.34 ms | 7.77 ms | 30.5 ms | 131 ms |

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
| Machine | ultra5-238v: Intel(R) Core(TM) Ultra 5 238V |
| Operating system | Windows-11-10.0.26300-SP0 |
| Recorded | 2026-11-11, at commit `79f16b7b`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-stable-win); its native direct solver is compiled into every program |
| SuperLU | SuperLU (sequential), 7.0.1; BSD-3-Clause (Lawrence Berkeley National Laboratory) |
| oneMKL | Intel oneMKL PARDISO, Intel(R) oneAPI Math Kernel Library Version 2026.1-Product Build 20260612 for Intel(R) 64 architecture applications; Intel Simplified Software License; optional - BUCHAR does not ship this library, and a reader needs their own copy to reproduce its rows |
| Python | Python 3.15.0, driving the runs |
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
