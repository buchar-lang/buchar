<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0048.md"} -->
# B0048: a reference is taken into an element of a reallocating collection

A `ref` may alias an element only where that element stays in place. The
elements of a `list` or a `dynarray` can move, so no `ref` reaches into
them, directly or through a record or array stored there.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0048_bad/main.bu","outcome":"compile-error","code":"B0048"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0048_bad/main.bu"} -->

## Why

A `list` may move its elements to a new buffer when it grows, and a
`dynarray` when it is resized. A `ref` to `prices[1]` would then point
into the old buffer, so the compiler refuses it whether or not the
program ever changes the size.

## The repair

The prices never change in number, so keep them in an `array`, whose
elements stay where they are:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0048_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
