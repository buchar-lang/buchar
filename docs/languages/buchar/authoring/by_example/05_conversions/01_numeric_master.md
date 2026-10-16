<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../by_example/05_conversions/01_numeric.md"} -->
# Converting between numbers

A number widens to a wider type by itself, while narrowing a variable is
written as a call, so the places a value may lose its fraction or its range
are visible in the source.

## The program

<!-- case-source {"source":"tests/buchar/cases/compile/rbe_05_numeric/main.bu"} -->

It prints:

<!-- case-output {"source":"tests/buchar/cases/compile/rbe_05_numeric/main.bu"} -->

## How it works

- An `int` fills a `float`, a narrow integer such as `int8` fills an `int`,
  and a `float` fills a `complex`, all without a call.
- `int(x)` and `trunc(x)` drop the fraction, so -2.7 becomes -2. `round(x)`
  goes to the nearest integer, -3. All three give an `int`.
- `floor(x)` and `ceil(x)` round down and up, and give a `float`.
- `int` turns `true` and `false` into 1 and 0, and `bool` turns 1 and 0
  back.
- `uint8(measured)` converts to `uint8` and checks that the value fits, and
  `int16(...)` does the same for `int16`.

## What the compiler refuses

An `int` variable does not fill a `uint8` by itself, even when its value
would fit:

<!-- snippet {"source":"tests/buchar/cases/compile/rbe_05_narrowing_bad/main.bu","outcome":"compile-error"} -->

## Activity

Set `measured` to `300`, which does not fit in a `uint8`, and run the program
to see where it stops and what it reports.

<!-- activity {"source":"tests/buchar/cases/compile/rbe_05_numeric_activity/main.bu"} -->

## See also

- [Integers and floats](../02_primitives/01_numbers.md)
- [Converting to and from text](02_strings.md)
- [Builtin lookup](../../reference/builtins.md) - every conversion function
  and how it fails.
