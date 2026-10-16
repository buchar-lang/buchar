<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0077.md"} -->
# B0077: a match does not cover every variant alternative

A `match` with `case type` arms needs an arm for each alternative of the
`variant` - `int`, `float`, `complex`, and `string` - or an `else`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0077_bad/main.bu","outcome":"compile-error","code":"B0077"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0077_bad/main.bu"} -->

## Why

`reading` holds a `float` here, but its type is `variant`, so the compiler
considers every alternative it could hold anywhere in the program. If it
held a `string`, no arm would run. The message lists the alternatives no
arm names.

## The repair

Add an arm for the missing alternative, or an `else` arm that handles
every alternative not named:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0077_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
