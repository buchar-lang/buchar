<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0059.md"} -->
# B0059: a name is used before it is declared

Top-level code runs in the order it is written, so it may use only names
declared above it.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0059_bad/main.bu","outcome":"compile-error","code":"B0059"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0059_bad/main.bu"} -->

## Why

The `print` statement runs first, and at that point `celsius` is not yet
defined. A function body is different: it may call any function of its
file, itself included, wherever that function is defined. The same code
reports a `let` or `var` read above its declaration, and one read inside
its own initializer, as in `let x: float = x + 1;`.

## The repair

Define the function above the code that calls it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0059_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
