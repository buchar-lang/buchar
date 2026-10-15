<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Converting between collections

One collection becomes another by calling the target type as a constructor,
such as `list[int](table)`; nothing converts between collections by itself.

## The program

```buchar
# A collection converts by calling the target type as a constructor.
let table: array[int, 3, 2] = [[1, 2], [3, 4], [5, 6]];

# A list takes the elements row by row.
let flat: list[int] = list[int](table);
print(flat.len, flat[0], flat[1], flat[2], flat[5]);

# A set keeps each value once.
let readings: list[int] = [3, 1, 3, 2, 1];
let distinct: set[int] = set[int](readings);
print(readings.len, distinct.len, distinct.contains(2));

# A list fills an array of the same element count, in row order.
let reshaped: array[int, 2, 3] = array[int, 2, 3](flat);
print(reshaped[0, 2], reshaped[1, 0]);

# A dynarray converts the same way.
let grown: dynarray[int, 6] = dynarray[int, 6](flat);
print(grown.dimensions(0), grown[5]);
```

It prints:

```text
6 1 2 3 6
5 3 true
3 4
6 6
```

## How it works

- `list[int](table)` takes the six elements of a 3 by 2 array row by row:
  `1, 2, 3, 4, 5, 6`.
- `set[int](readings)` keeps each value once, so five readings give three
  distinct values.
- `array[int, 2, 3](flat)` fills a 2 by 3 array from the list in the same row
  order, so `reshaped[1, 0]` is the fourth element, `4`.
- `dynarray[int, 6](flat)` converts to a `dynarray` the same way.
- The element type stays the same in every conversion: each one here goes
  from `int` to `int`.

## Activity

Change both `array[int, 2, 3]` to `array[int, 2, 2]`, which has room for four
elements, not six, and run the program to see what it reports.

## See also

- [Converting between numbers](01_numeric.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - lists, sets, arrays
  and their members.
