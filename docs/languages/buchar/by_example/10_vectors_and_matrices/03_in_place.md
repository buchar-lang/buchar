<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Updating vectors in place

The builtins `axpy`, `scale_into`, `copy_into` and `fill_into` write their
result into a vector you already have, named with `ref` at the call, and a
`view` lets them work on one row or column of a matrix.

## The program

```buchar
# A builtin that writes into a vector takes it with `ref`, at the call.
let direction: vector[float, 3] = [1., 2., 3.];
var position: vector[float, 3] = [10., 10., 10.];

axpy(0.5, direction, ref position);          # position += 0.5 * direction
print(position[0], position[1], position[2]);

var work: vector[float, 3];
scale_into(2., direction, ref work);         # work = 2 * direction
print(work[0], work[1], work[2]);
copy_into(position, ref work);               # work takes position's elements
print(work[0], work[1], work[2]);
fill_into(0., ref work);                     # every element becomes 0
print(work[0], work[1], work[2]);

# A rank-1 view is one row or column of a matrix, worked on where it lies.
var grid: matrix[float, 2, 3] = [1., 2., 3.,
                                 4., 5., 6.];
var row: view[float, 3] = view[float, 1, ..](grid);   # row 1
var column: view[float, 2] = view[float, .., 2](grid); # column 2
print(sum(row), dot(column, column));
fill_into(-1., ref column);                  # writes through to grid
print(grid[0, 2], grid[1, 2]);
```

It prints:

```text
10.5 11 11.5
2 4 6
10.5 11 11.5
0 0 0
15 45
-1 -1
```

## How it works

- `axpy(0.5, direction, ref position)` adds `0.5 * direction` to `position`.
  `ref` marks the argument the call writes.
- `scale_into(2., direction, ref work)` writes `2. * direction` into `work`.
  The destination is reused, so it must already have the right length:
  `var work: vector[float, 3];` gives it three elements.
- `copy_into(position, ref work)` copies a vector element by element, and
  `fill_into(0., ref work)` writes one number into every element.
- `view[float, 1, ..](grid)` is row 1 of `grid`: the `1` fixes the first index
  and `..` keeps the second axis. `view[float, .., 2](grid)` is column 2. A
  rank-1 view goes wherever a vector goes, so `sum(row)` is 4 + 5 + 6 and
  `dot(column, column)` is 9 + 36.
- A view is not a copy. `fill_into(-1., ref column)` writes into `grid`
  itself, as the last line shows.

## What the compiler refuses

A call that writes a vector without saying `ref` does not compile:

```buchar
let direction: vector[float, 3] = [1., 2., 3.];
var position: vector[float, 3] = [10., 10., 10.];
axpy(0.5, direction, position);   # error: 'axpy' takes vector argument(s); its destination must use 'ref'
```

## Activity

Replace the `axpy` call with
`axpby_into(position, 0.5, direction, ref position)`, which writes
`position + 0.5 * direction` into its last argument, and check that the first
line of output does not change.

## See also

- [Matrices](02_matrices.md)
- [Linear algebra](../../reference/linear_algebra.md) - every destination
  builtin and what it requires of its arguments.
- [BUCHAR style contract](../../buchar_style_contract.md) - why a mutating
  call always shows `ref`.
