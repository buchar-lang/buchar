<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/10_vectors_and_matrices/02_matrices.md"} -->
# Matrices

A `matrix` has rows and columns, an element is read as `a[row, column]`, and
`*` multiplies a matrix by a vector or by another matrix; `><` builds a matrix
from two vectors.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_10_matrices/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_10_matrices/main.bu"} -->

## How it works

- `matrix[float, 2, 3]` has 2 rows and 3 columns. Its literal lists the
  elements row by row; the line break inside the brackets only lays them out.
- `.dimensions(0)` is the number of rows and `.dimensions(1)` the number of
  columns. `a[1, 0]` is row 1, column 0, both counted from 0.
- `for value at row, column in a` visits every element with its two indices,
  row after row.
- `*` contracts the last axis of its left operand with the first axis of its
  right one. `a * x` is a matrix times a vector, and gives one value per row:
  1 - 3 and 4 - 6.
- `transpose(a)` swaps rows and columns, and `a * a_t` is a matrix product,
  2 by 2. `at` is a keyword, so the transpose is named `a_t`.
- `u >< v` is the outer product: element `[i, j]` is `u[i] * v[j]`, so
  `dyad[1, 2]` is 2 times 5.

## Activity

Compute `x * a_t`, a vector times a matrix, into a `vector[float, 2]` and
print its two elements. Compare them with `ax`.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_10_matrices_activity/main.bu"} -->

## See also

- [Vectors](01_vectors.md)
- [Updating vectors in place](03_in_place.md)
- [Linear algebra](../../reference/linear_algebra.md) - the shape rules of
  `*`, `+`, `-` and `><`.
