<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/13_linear_systems/02_sparse_matrices.md"} -->
# Sparse matrices

A `sparsematrix` stores only the entries that are not zero: it is assembled
entry by entry in a `sparsearray`, then converted, and it multiplies a vector
with `*` like a dense matrix.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_13_sparse_matrices/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_13_sparse_matrices/main.bu"} -->

## How it works

- `sparsearray[float, n, n]` collects entries.
  `build.add(row, column, value)` records one, and a second entry at the same
  place is kept beside the first: `.nnz` counts 14 entries for 13 places.
- `sparsematrix[float, n, n](build)` converts the collection. Entries at the
  same place are summed, so `.nnz` is 13 and `a[0, 0]` is 2 + 1.
- `a[i, j]` reads an entry, and a place that was never added reads as 0.
- `for value at row, column in a` visits only the stored entries; the `if`
  keeps those of row 1.
- `a.update(0, 0, 2.)` replaces the value of an entry that is stored.
- `a * ones` multiplies by a dense vector and gives a dense vector: each
  element is the sum of one row of `a`.

## Activity

Add `build.add(n - 1, 0, 5.);` beside the other `build.add` calls, before
the first `.nnz` is printed. Predict how the two `.nnz` lines and the last element of `y` change, then run it.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_13_sparse_matrices_activity/main.bu"} -->

## See also

- [A dense linear system](01_dense_solve.md)
- [Iterative solvers](03_iterative_solvers.md)
- [Linear algebra](../../reference/linear_algebra.md) - sparse assembly,
  conversion and the sparse operators.
