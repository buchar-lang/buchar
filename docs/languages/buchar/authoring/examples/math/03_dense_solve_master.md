<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../examples/math/03_dense_solve.md","example":"examples/buchar/math/03_dense_solve"} -->
# A dense Cholesky solve, measured rather than trusted

A symmetric positive-definite system is solved by Cholesky factorisation, for
two right-hand sides from one factorisation, and then the answer is measured
instead of trusted: four numbers say how nearly it satisfies the system and how
far it is from the true solution. Three sizes pull those numbers apart, and show
that a small residual and a small error are different things.

## What it demonstrates

- `import math.linalg;` and its `relresidual` and `residual` as external checks
  on a solution.
- One factorisation reused across two right-hand sides.
- A rank-only signature, which lets one function take a matrix of any size -
  here a size read from a file at run time.
- A matrix assembled as `sparsearray`, three entries per row, then made dense
  with `to_dense` for the dense factorisation.

## The problem

```text
A x = b,   A = tridiag(-1, 2, -1),  n by n

b = (1, 1, ..., 1)   x_i = i (n + 1 - i) / 2
b = e_m              x = column m of A^-1,  m = (n + 1) // 2
```

This is the second-difference operator, the matrix that appears whenever a
second derivative is discretised on a uniform grid with fixed ends. It is
symmetric, and positive definite because `x^T A x` is a sum of squared
differences, so `A = L L^T` with `L` lower triangular, at half the work of a
general LU and with no pivoting. For n = 5 the two solutions are
`(2.5, 4, 4.5, 4, 2.5)` - the discrete parabola a constant load bends the grid
into - and `(0.5, 1, 1.5, 1, 0.5)`, what a unit load at the middle node produces
everywhere.

## A residual is not an error

The residual `r = b - A x` says how nearly `x` satisfies the system; the error
`||x - x*|| / ||x*||` says how far it is from the answer `x*`. The program
prints four measurements:

```text
relresidual   ||r|| / ||b||               what math.linalg reports
backward      ||r|| / (||A|| ||x||)       the residual scaled by what the
                                          arithmetic could achieve
error         ||x - x*|| / ||x*||         against the closed form
bound         ||A^-1|| ||r|| / ||x*||     how large the error could be
```

A stable method keeps the backward error at rounding level however large n is.
The error is tied to it by the condition number, and for this `A` the extreme
eigenvalues are known, `2 - 2 cos(k pi / (n + 1))` for k = 1 and k = n, so
`cond(A)` is exact and grows like `0.4 (n + 1)^2`.

## A signature states a rank, not a size

`math.linalg` writes its signatures with no length where one might be expected:

```text
def relresidual(a: sparsematrix[float, 1, 1], x: vector[float],
                b: vector[float]) -> float
```

Collection compatibility is decided by rank, because an extent is run-time
state, so `vector[float]` in a parameter reads as "some rank-one vector of
float", and the real length is `b.dimensions(0)`. `sparsematrix` has no
rank-only spelling, so its `1, 1` gives the rank in the same way. The
program's own `cholesky_factor` is written with `matrix[float]`.

## The program

<!-- example-source {} -->

## Running it

Copy the example folder somewhere you can write to, and run it from there:

```powershell
buchar run main.bu -- configs/config_001_baseline.txt results/config_001_baseline.solution.txt results/config_001_baseline
```

The settings file holds one number, the size n. The second argument names the
table to write - both solutions beside their closed forms - and the third the
prefix the figures are named from. With no arguments the program solves the
5 by 5 system and writes no files. The baseline run prints:

<!-- example-console {"file":"results/config_001_baseline.console.txt"} -->

Both solutions are the closed forms to every digit printed, and the errors are
one or two units in the last place. The determinant is 6 = n + 1, which holds for
a second-difference matrix of any size and is the cheapest check there is that
the factorisation is the right one. At n = 5 all four measurements sit at the
rounding floor, because `cond(A)` is only 14.

## Results

<!-- example-figure {"file":"results/config_001_baseline.solution.svg","caption":"The solution for b = ones against its closed form, the discrete parabola, n = 5."} -->

<!-- example-figure {"file":"results/config_001_baseline.influence.svg","caption":"The solution for a unit load at the middle node against its closed form: column 3 of the inverse, symmetric and peaked under the load."} -->

## Larger systems

The other two settings files pull the four measurements apart. For b = ones:

| n | cond(A) | relresidual | backward | error | bound |
| --- | --- | --- | --- | --- | --- |
| 5 | 1.4e+01 | 1.05e-15 | 7.8e-17 | 1.9e-16 | 1.1e-15 |
| 50 | 1.05e+03 | 4.25e-14 | 4.4e-17 | 4.3e-15 | 4.7e-14 |
| 500 | 1.02e+05 | 4.44e-12 | 4.8e-17 | 1.7e-13 | 4.9e-12 |

The backward error stays at rounding level: the solve is as good as a double
allows at every size. The condition number grows ten-thousandfold, and the error
grows with it, always under its bound. `relresidual` grows too, only because the
solution grows like `n^2` while `b` stays a vector of ones - at n = 500 it is
larger than the error it is so often taken for. It is still the check that
generalises: it needs only the operator, while the error needs an answer known
in advance.

<!-- example-figure {"file":"results/config_003_size_500.residual.svg","caption":"The residual per node at n = 500, scaled by its solution's size: noise at rounding level, every 10th node drawn."} -->

<!-- example-figure {"file":"results/config_003_size_500.error.svg","caption":"The error per node at n = 500, scaled likewise: a smooth curve, a thousand times the n = 5 error and still a good answer."} -->

At n = 500 dense storage stops being sensible: 250,000 stored numbers for 1,498
non-zeros, and `n^3/6` multiply-adds for a matrix a sparse solver finishes in
O(n). [Sparse assembly and conjugate gradients](04_sparse_laplacian_cg.md)
solves the same operator in two dimensions and never makes it dense.

The figures on this page are the example program's own results, licensed
CC-BY-4.0; each file states its terms.
