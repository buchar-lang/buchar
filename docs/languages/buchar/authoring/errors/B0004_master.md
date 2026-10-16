<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0004.md"} -->
# B0004: a collection conversion's source does not fit the target collection

A conversion copies every element of its source into a new collection, so
each element must fit the target's element type, and a fixed-size target
must hold exactly as many elements as the source.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0004_bad/main.bu","outcome":"compile-error","code":"B0004"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0004_bad/main.bu"} -->

## Why

`table` is a 2 by 3 array and holds six elements; `array[int, 5]` has room
for five. Both sizes are known while compiling, so the mismatch is refused
before the program runs. A source whose length is known only at run time
is checked when the conversion runs instead. The same code reports a source
whose element type does not fit, such as `int` elements converted to an
array of `string`.

## The repair

Give the target as many elements as the source holds:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0004_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
