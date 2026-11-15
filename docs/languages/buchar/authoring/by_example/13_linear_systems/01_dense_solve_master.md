<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/13_linear_systems/01_dense_solve.md"} -->
# A dense linear system

A small system `a x = b` is solved by Gaussian elimination written as an
ordinary function over a `matrix` and a `vector`, and the answer is checked
by its residual `b - a * x`.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_13_dense_solve/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_13_dense_solve/main.bu"} -->

## How it works

- In a parameter type, `matrix[float, 1, 1]` and `vector[float, 1]` mean a
  matrix and a vector of any size: the `1`s give the rank, not the length.
  The function reads the real size with `b.dimensions(0)`. The same two types
  can be written `matrix[float]` and `vector[float]`, which state the rank
  and no length at all.
- `own` gives `gauss_solve` its own copies of `a` and `b`, which it is then
  free to overwrite. The last line shows that the caller's `a` and `b` still
  hold their original values.
- The first loop subtracts a multiple of row `k` from every row below it, so
  `a` becomes upper triangular. This short version never exchanges rows, so
  it needs every `a[k, k]` it divides by to be non-zero, as it is for this
  matrix.
- The second loop is back substitution: `step` counts up while `i` counts
  down from the last row, and each `x[i]` uses the values already found below
  it.
- `b - a * x` is the residual. Rather than print a number at rounding level,
  the program prints whether its `norm` is below `1.e-12`.

## Activity

Solve a second system with the same `a` and `b = [3., 2., 3.]`. Work out by
hand what `x` should be before you run it.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_13_dense_solve_activity/main.bu"} -->

## See also

- [Sparse matrices](02_sparse_matrices.md)
- [A linear system solved while compiling](04_solve_while_compiling.md) -
  the same system solved by `@solve`.
- [Matrices](../10_vectors_and_matrices/02_matrices.md) - `*`, `transpose`
  and matrix literals.
- [Linear algebra](../../reference/linear_algebra.md)
