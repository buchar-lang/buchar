<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Arrays, dynamic arrays and views

An `array` has extents fixed while compiling, a `dynarray` takes its extents
from any integer expression and can be resized, and a `view` is a window onto
part of either that reads and writes the original.

## The program

```buchar
# An `array` has extents fixed while compiling; a literal fills it row by row.
var grid: array[int, 3, 4] = [[1, 2, 3, 4],
                               [5, 6, 7, 8],
                               [9, 10, 11, 12]];
print(grid.rank, grid.dimensions(0), grid.dimensions(1));
print(grid[1, 2]);

# A `dynarray` takes its extent from any integer expression, and starts at zero.
let n: int = grid.dimensions(1);
var column_sums: dynarray[int, n];
for v at i, j in grid:
    column_sums[j] += v;
::
for s at j in column_sums:
    print("column", j, "sums to", s);
::

# A `view` is a window onto an array: it copies nothing, and writes through.
var middle_row: view[int, 4] = view[int, 1, ..](grid);
var last_column: view[int, 3] = view[int, .., 3](grid);
for ref x in middle_row:
    x = 0;
::
print(grid[1, 0], grid[1, 3]);
print(last_column[0], last_column[1], last_column[2]);

# A dynarray can change its extents.
column_sums.resize(2);
print(column_sums.dimensions(0), column_sums[0], column_sums[1]);
```

It prints:

```text
2 3 4
7
column 0 sums to 15
column 1 sums to 18
column 2 sums to 21
column 3 sums to 24
0 0
4 0 12
2 15 18
```

## How it works

- `array[int, 3, 4]` has 3 rows of 4 columns. The literal is nested one level
  per dimension; `grid[1, 2]` takes row 1, column 2, both counted from 0.
- `.rank` is the number of dimensions and `.dimensions(k)` the extent of
  dimension `k`.
- `dynarray[int, n]` takes its extent from `n`, and its elements start at 0.
- `for v at i, j in grid:` visits every element with one index name per
  dimension, so `column_sums[j] += v` adds each element to its column.
- `view[int, 1, ..](grid)` fixes row 1 and keeps the whole column axis: a view
  of 4 elements. `view[int, .., 3](grid)` keeps every row of column 3.
- `for ref x in middle_row:` makes `x` writable, and `x = 0` writes through
  the view into `grid`, as `grid[1, 0]` and `grid[1, 3]` show. The view of
  column 3 sees the change too: its middle element is now 0.
- `column_sums.resize(2)` gives the `dynarray` two elements; the first two
  values remain.

## Activity

Add a view `view[int, .., 0](grid)` of the first column after the `for ref`
loop, sum it with a loop, and work out the total before you run it.

## See also

- [Lists and sets](02_lists_and_sets.md)
- [Current limits](../../user/current_limits.md) - what views and slicing do
  not provide.
- [Linear algebra](../../reference/linear_algebra.md) - `vector` and
  `matrix`, the numerical arrays.
