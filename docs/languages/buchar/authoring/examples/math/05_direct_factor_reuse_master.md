<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/math/05_direct_factor_reuse.md","example":"examples/buchar/math/05_direct_factor_reuse"} -->
# One analysis, three factorisations, seventy solves

A direct sparse solver works in three stages, and a reader used to a single
`solve(A, b)` call will not guess why. This program steps the heat equation
through time at three step sizes and counts what each stage cost: the sparsity
pattern was analysed once, the matrix factorised three times, and seventy
right-hand sides solved. A `solve(A, b)` per step would have factorised seventy
times.

## What it demonstrates

- `direct_analysis` and `direct_factor`, with `direct_analyze_into`,
  `direct_factor_into` and `direct_solve_into` from `math.sparse`.
- `sparse_status_from_native` to read each stage's status, and `direct_release`
  to free the factor.
- `.update` on a stored entry of a `sparsematrix`, which stops the program at an
  entry that is not stored - so the matrix can only ever be refilled with the
  pattern the analysis was made for.
- `relresidual` as the measure of every solve.
- A time evolution drawn as figures and as a film.

## The three stages

| Stage | Depends on | Must be redone when |
| --- | --- | --- |
| analysis | the sparsity pattern only | an entry appears or disappears |
| factorisation | the values | any number in the matrix changes |
| solve | one right-hand side | every time; two triangular sweeps, the cheapest stage |

A `solve(A, b)` that takes a matrix and a vector has to do all three every time,
and there is no way to tell it that only the third is needed. That is the whole
reason the interface is split.

## The problem

```text
u_t = u_xx   on 0 < x < 1,  u = 0 at both ends,  u(x, 0) = sin(pi x)

backward Euler:   (I + dt L) u_next = u_now,   L = tridiag(-1, 2, -1) / h^2
```

There are 9 interior nodes at spacing `h = 0.1`. The matrix depends on `dt` and
not on the step number, so a run at fixed `dt` factorises once and solves once
per step. Changing `dt` changes every value in the matrix while moving no entry,
which is exactly the case the analysis can be reused across.

## The numbers to check

The initial condition `sin(pi x)` is an eigenvector of `L` exactly, with
eigenvalue

```text
lambda = 4 sin^2(pi h / 2) / h^2 = 9.7887
```

- the discrete stand-in for `pi^2 = 9.8696`, low by the usual `O(h^2)`. The
solution therefore stays proportional to `sin(pi x)` and its midpoint value is
the amplitude. Backward Euler multiplies it by `1 / (1 + dt lambda)` per step,
while continuous time decays it to `exp(-lambda t)`. The computed amplitude has
to equal the first to rounding, because a direct solve is exact up to rounding,
and its distance from the second has to halve as `dt` halves, backward Euler
being first order.

The program prints counts rather than timings. A clock reading changes from run
to run; a count is the same on every machine.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- results/main
```

The argument is the prefix the figures and the film are named from; without it
the program prints its tables and draws nothing. It prints:

<!-- example-console {"file":"results/main.console.txt"} -->

The error column halves as `dt` halves - 1.73e-2, 8.82e-3, 4.45e-3, with `p`
reading 0.97 and 0.99 - which is backward Euler's first order, measured. The
difference column is the other check: the computed amplitude is
`(1 + dt lambda)^-m` to within a few units in the last place, so every digit of
the error belongs to the time discretisation and none to the linear algebra.

`relresidual` under 6e-16 for all seventy solves is what a direct method is for:
an answer exact to rounding in one pass, with no tolerance to choose and no
iteration count to grow with the grid. [Sparse assembly and conjugate
gradients](04_sparse_laplacian_cg.md) pays those in exchange for never forming a
factor at all.

## Results

<!-- example-figure {"file":"results/main.decay.svg","caption":"The midpoint amplitude against time for the three step sizes, beside exp(-lambda t)."} -->

<!-- example-figure {"file":"results/main.order.svg","caption":"The error at t = 0.1 against the step size on log-log axes, beside a slope-1 guide: first order in dt."} -->

<!-- example-figure {"file":"results/main.residual.svg","caption":"The relative residual of every one of the seventy solves on a decade axis, all at rounding level."} -->

<!-- example-figure {"file":"results/main.profiles.svg","caption":"The profiles u(x, t) of the finest run at five times: one shape, sin(pi x), decaying."} -->

<!-- example-figure {"file":"results/main.film.html","caption":"The finest run as a film, one frame per time step."} -->

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
