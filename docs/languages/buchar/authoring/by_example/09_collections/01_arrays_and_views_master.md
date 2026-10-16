<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/09_collections/01_arrays_and_views.md"} -->
# Arrays, dynamic arrays and views

An `array` has extents fixed while compiling, a `dynarray` takes its extents
from any integer expression and can be resized, and a `view` is a window onto
part of either that reads and writes the original.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_09_arrays_and_views/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_09_arrays_and_views/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_09_arrays_and_views_activity/main.bu"} -->

## See also

- [Lists and sets](02_lists_and_sets.md)
- [Current limits](../../user/current_limits.md) - what views and slicing do
  not provide.
- [Linear algebra](../../reference/linear_algebra.md) - `vector` and
  `matrix`, the numerical arrays.
