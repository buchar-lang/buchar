<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0073.md"} -->
# B0073: a `return` statement stands outside a function

`return` ends a function and hands control back to its caller, so it may
appear only inside the body of a `def`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0073_bad/main.bu","outcome":"compile-error","code":"B0073"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0073_bad/main.bu"} -->

## Why

The `if` stands in the program's top-level code, which runs from the first
statement to the last and is not a function. Being inside a block does not
change that: the `return` has no function to end and no caller to go back
to, so the compiler refuses it.

## The repair

Put the statements that must not run in an `else` branch:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0073_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
