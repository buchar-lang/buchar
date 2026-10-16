<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0072.md"} -->
# B0072: a function that returns a value can end without returning one

A function declared with a result type must end every path through its
body with a `return` that carries a value.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0072_bad/main.bu","outcome":"compile-error","code":"B0072"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0072_bad/main.bu"} -->

## Why

`index_of` returns only from inside the loop. When no element equals
`wanted`, the loop finishes and the function ends with no `int` for its
caller. The compiler judges this from the shape of the body, not from
the values: a loop may run to its end, and an `if` without `else` may be
skipped. The same code reports a bare `return;` in such a function.

## The repair

Return a value after the loop for the case where nothing is found:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0072_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
