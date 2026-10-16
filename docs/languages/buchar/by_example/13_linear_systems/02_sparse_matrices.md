<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Sparse matrices

A `sparsematrix` stores only the entries that are not zero: it is assembled
entry by entry in a `sparsearray`, then converted, and it multiplies a vector
with `*` like a dense matrix.

## The program

```buchar
# A sparse matrix is assembled entry by entry in a `sparsearray`.
let n: int = 5;
var build: sparsearray[float, n, n];
for i in range(n):
    build.add(i, i, 2.);
    if i > 0:
        build.add(i, i - 1, -1.);
    ::
    if i < n - 1:
        build.add(i, i + 1, -1.);
    ::
::
build.add(0, 0, 1.);                  # a second entry at (0, 0) is summed
print(build.nnz);

# Converting sorts the entries and sums duplicates.
var a: sparsematrix[float, n, n] = sparsematrix[float, n, n](build);
print(a.nnz);
print(a[0, 0], a[0, 1], a[0, 4]);     # an entry never added reads as 0

# `at` visits only the stored entries.
for value at row, column in a:
    if row == 1:
        print(row, column, value);
    ::
::

# .update changes a stored entry; a sparse matrix times a vector is a vector.
a.update(0, 0, 2.);
let ones: vector[float, n] = [1., 1., 1., 1., 1.];
let y: vector[float, n] = a * ones;
print(y[0], y[1], y[2], y[3], y[4]);
```

It prints:

```text
14
13
3 -1 0
1 0 -1
1 1 2
1 2 -1
1 0 0 0 1
```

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

## See also

- [A dense linear system](01_dense_solve.md)
- [Iterative solvers](03_iterative_solvers.md)
- [Linear algebra](../../reference/linear_algebra.md) - sparse assembly,
  conversion and the sparse operators.
