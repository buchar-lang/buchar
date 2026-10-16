<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0085.md"} -->
# B0085: a value cannot be transferred through a file

A file holds values that own their contents, so a `view`, a `ref`, a
`file`, an `expr`, or a function value cannot pass through one.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0085_bad/main.bu","outcome":"compile-error","code":"B0085"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0085_bad/main.bu"} -->

## Why

`row` owns no elements: it is a window onto the second row of `grid`, so
there is no value of its own for `savebin` to write. The same code reports
every other value a file cannot carry, and the message names what it
refused.

## The repair

Copy the row into an `array` of its own, and save the copy:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0085_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
