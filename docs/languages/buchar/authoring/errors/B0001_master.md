<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0001.md"} -->
# B0001: a function declared to return `void` returns a value

A function whose declared result is `void` produces no value, so a `return`
inside it may end the function but may not carry a value out of it.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0001_bad/main.bu","outcome":"compile-error","code":"B0001"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0001_bad/main.bu"} -->

## Why

`report` is declared `-> void`, and its last statement is `return total;`.
The value would have nowhere to go, because a caller of a `void` function
receives no result. The declaration and the `return` disagree, and the
compiler takes the declaration as the function's contract.

## The repair

Write `return;` without a value, or leave it out, since the function ends at
its last statement anyway. A function meant to hand `total` back declares
`-> int` instead.

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0001_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
