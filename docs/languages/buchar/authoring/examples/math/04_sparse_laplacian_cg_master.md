<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/math/04_sparse_laplacian_cg.md","example":"examples/buchar/math/04_sparse_laplacian_cg"} -->
# Sparse assembly and conjugate gradients

The Poisson equation on the unit square is discretised by the five-point
stencil, assembled as a sparse matrix, and solved by conjugate gradients. The
number the example is about is the iteration count: how it grows with the grid,
and why a preconditioner that does nothing on one operator cuts the count
sevenfold on another.

## What it demonstrates

- `sparsearray` assembly, converted to a `sparsematrix` and never made dense:
  at n = 32 a dense copy would be a million entries of which 5000 are non-zero.
- The allocation-free kernels `spmv_into`, `axpy`, `axpby_into` and
  `hadamard_into`.
- `jacobi_precondition` from `math.sparse`, and `relresidual` from
  `math.linalg` as the measurement no solver's own estimate can replace.
- A residual history recorded into a `ref` list.
- The library's `linsolve_pcg` run on the same system, agreeing with the loop
  written out by hand.

## The problem

```text
-(u_xx + u_yy) = f   on an n by n interior grid,  u = 0 on the boundary
```

The five-point stencil puts 4 on the diagonal and -1 for each neighbour inside
the grid, so the matrix has n^2 rows and under 5 n^2 entries however large n is.
With `b` a vector of ones, `h^2 x` approximates the solution of
`-(u_xx + u_yy) = 1`, `h = 1/(n + 1)`, which has a series solution to check
against.

The conjugate-gradient loop is written out rather than calling the library
solver, because the iteration count is what the example is about and a solver
that returns a status has nowhere to report it.

## Why the count grows like n

Conjugate gradients converges in a number of steps governed by
`sqrt(cond(A))`, and for this operator `cond(A) = cot^2(pi / (2 (n + 1)))`
exactly, which grows like n^2. So doubling the grid should roughly double the
count, while the work per step grows fourfold with the unknowns. The classical
bound,

```text
k = sqrt(cond(A)) / 2 * ln(2 / tol)
```

grows at the same rate and is pessimistic by a factor of about four here.

## A preconditioner is chosen for an operator

Jacobi preconditioning replaces `A` by `M^-1 A` with `M` the diagonal of `A`.
Every row of the uniform operator has diagonal 4, so `M` is `4I`, `M^-1 A` is
`A/4`, and conjugate gradients is invariant under that scaling: the
preconditioner costs one multiply per element and buys nothing.

The second operator is the same problem with a coefficient that jumps by a
factor read from the settings file - a thousand by default - across the middle
of the grid: a layered material, the ordinary case in practice. Now the
diagonal varies by that factor, and the same preconditioner is worth having.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds the side n of the grid the preconditioner study and the
solution profile use, and the factor the coefficient jumps by. The doubling
table is a fixed study at n = 8 to 64 whatever the settings. The second argument
names the middle column to write, the third the prefix the figures are named
from. The baseline, n = 16 with a thousandfold jump, prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

The count about doubles with n from side 16 onwards. The side-8 row is off the
trend because 64 unknowns is few enough for conjugate gradients' other property
to show: in exact arithmetic it terminates in at most as many steps as there are
unknowns, and its residual falls off a cliff near the end.

On the uniform operator the preconditioner turns 31 steps into 31 steps. On the
operator with the jump, whose diagonal runs from 4 to 4000, plain conjugate
gradients needs 365 steps and grows faster than n, while the same preconditioner
takes 53 and doubles with n as the uniform count does. Nothing about the method
changed between those runs; only the operator did.

`h^2 x` along the middle column sits 2e-4 below the continuous series, which is
0.057 `h^2` - the discretisation error, a check on the whole chain from stencil
to solver.

## Results

<!-- example-figure {"file":"results/config_001_baseline.residual.svg","caption":"Residual histories on a decade axis, n = 16: plain CG on the operator with the jump wandering for hundreds of steps, Jacobi-PCG on it falling almost as fast as plain CG on the uniform operator."} -->

<!-- example-figure {"file":"results/config_001_baseline.steps.svg","caption":"The step counts of the doubling table against n on log-log axes, with the classical bound and a slope-1 guide."} -->

<!-- example-figure {"file":"results/config_001_baseline.profile.svg","caption":"The middle column of the solution: the uniform problem against its series, and the problem with the jump, where the stiff upper half is held almost flat."} -->

## Changing the jump and the grid

With no jump at all, the graded operator is the uniform one and every count in
the jump columns equals the uniform count.

A millionfold jump spreads the diagonal over six decades. Plain conjugate
gradients then needs 712 steps for 256 unknowns, as rounding keeps undoing what
exact arithmetic would finish, and at n = 64 it stops at the 4000-step limit
without converging. Jacobi-PCG takes 51 steps at n = 16, barely more than with
the thousandfold jump: the jump it removes is the whole of what made plain
conjugate gradients slow.

<!-- example-figure {"file":"results/config_003_strong_jump.residual.svg","caption":"Residual histories with a millionfold jump, n = 16."} -->

On a 64 by 64 grid, 4096 unknowns, plain conjugate gradients on the operator
with the jump needs 3080 steps and Jacobi-PCG 195. The middle column lies
1.37e-5 from the series, 0.058 `h^2`: the same constant as at n = 16, so the
difference is the `O(h^2)` discretisation error and not the solver's.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
