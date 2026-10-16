<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/05_conversions/03_collections.md"} -->
# Converting between collections

One collection becomes another by calling the target type as a constructor,
such as `list[int](table)`; nothing converts between collections by itself.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_05_collections/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_05_collections/main.bu"} -->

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

<!-- activity {"source":"tests/buchar/cases/compile/rbe_05_collections_activity/main.bu"} -->

## See also

- [Converting between numbers](01_numeric.md)
- [BUCHAR AI Guide](../../overview/buchar_ai_guide.md) - lists, sets, arrays
  and their members.
