<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0058.md"} -->
# B0058: a value that is not a function is called

Parentheses after a name call it, so the name must denote a function, a
builtin, or a symbolic expression.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0058_bad/main.bu","outcome":"compile-error","code":"B0058"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0058_bad/main.bu"} -->

## Why

`pi` is a constant, a `float` value, not a function that returns one, so
`pi()` asks to call a number. The constants `e` and `I` are values in the
same way. The same code reports a call of a variable, such as `x()` where
`x` is an `int`, and of a dimension, unit, or prefix name.

## The repair

Write the constant without parentheses:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0058_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
