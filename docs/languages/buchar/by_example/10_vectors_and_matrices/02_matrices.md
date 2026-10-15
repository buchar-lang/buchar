<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Matrices

A `matrix` has rows and columns, an element is read as `a[row, column]`, and
`*` multiplies a matrix by a vector or by another matrix; `><` builds a matrix
from two vectors.

## The program

```buchar
# A matrix literal lists its elements row by row.
let a: matrix[float, 2, 3] = [1., 2., 3.,
                              4., 5., 6.];
print(a.dimensions(0), a.dimensions(1));      # rows, columns
print(a[1, 0]);                               # row 1, column 0

# `at` names the row and the column of every element it visits.
for value at row, column in a:
    print(row, column, value);
::

# * contracts the left operand's last axis with the right one's first.
let x: vector[float, 3] = [1., 0., -1.];
let ax: vector[float, 2] = a * x;              # matrix times vector
print(ax[0], ax[1]);

let a_t: matrix[float, 3, 2] = transpose(a);
let gram: matrix[float, 2, 2] = a * a_t;      # matrix times matrix
print(gram[0, 0], gram[0, 1]);
print(gram[1, 0], gram[1, 1]);

# >< is the outer product of two vectors.
let u: vector[float, 2] = [1., 2.];
let v: vector[float, 3] = [3., 4., 5.];
let dyad: matrix[float, 2, 3] = u >< v;
print(dyad[1, 2]);
```

It prints:

```text
2 3
4
0 0 1
0 1 2
0 2 3
1 0 4
1 1 5
1 2 6
-2 -2
14 32
32 77
10
```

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

## See also

- [Vectors](01_vectors.md)
- [Updating vectors in place](03_in_place.md)
- [Linear algebra](../../reference/linear_algebra.md) - the shape rules of
  `*`, `+`, `-` and `><`.
