<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0025.md"} -->
# B0025: a value's dimension differs from its declared dimension

A value given to a declared quantity must carry the declaration's dimension.
A source unit written with `in` may scale the value, but it must measure the
same kind of thing.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0025_bad/main.bu","outcome":"compile-error","code":"B0025"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0025_bad/main.bu"} -->

## Why

`speed` is declared as `meter / second`, a length per time. `in kilometer`
says that `90.` is a length, so the compiler has no factor that turns it
into a speed. A source unit converts between units of one dimension, such as
kilometres per hour and metres per second, and never between dimensions.
The same code reports a symbolic expression whose result has a different
dimension than the declaration it initializes, and an elementwise function
given a destination of the wrong dimension.

## The repair

Write the whole source unit, with its time part:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0025_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
