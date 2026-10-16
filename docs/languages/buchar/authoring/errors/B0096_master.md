<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0096.md"} -->
# B0096: a compile-time string is used where it has no meaning

A string in a symbolic expression is text: `+` joins it, `@length`,
`@part` and `@slice` read it, and nothing else applies to it.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0096_bad/main.bu","outcome":"compile-error","code":"B0096"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0096_bad/main.bu"} -->

## Why

`file_name - ".buex"` subtracts one string from another. Beside a string
`+` joins, but `-` has no meaning, because a string is not a number. The
same code reports `*`, `/`, `^` or a unary `-` on a string, a join with a
value not known while compiling, such as a run-time variable, and `@log`
text that cannot be read while compiling.

## The repair

Take the characters before the suffix with `@slice`, whose range is
closed at both ends:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0096_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
