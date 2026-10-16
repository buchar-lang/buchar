<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0061.md"} -->
# B0061: a range is used outside the source of a `for` loop

`range(...)` describes how a `for` loop counts. It is not a value, so it
may appear only as the source of a `for`, right after `in`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0061_bad/main.bu","outcome":"compile-error","code":"B0061"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0061_bad/main.bu"} -->

## Why

`range(1, 4)` produces no list of numbers that `rows` could hold, so there
is nothing to store. The same code reports `range` passed as an argument,
as in `print(range(3))`, and used anywhere else that expects a value,
including inside a loop's body. A program that needs the numbers
themselves stores them in a `list`.

## The repair

Write `range` directly as the loop's source:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0061_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
