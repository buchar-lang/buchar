<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0106.md"} -->
# B0106: an `@init` does not fold to a compile-time value

`@init` binds the free symbols of an expression and folds it to one value
while the program compiles, so its parameters must bind every free symbol.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0106_bad/main.bu","outcome":"compile-error","code":"B0106"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0106_bad/main.bu"} -->

## Why

`energy` has two formals, `k` and `x`, and the `@init` binds only `k`.
After `k = 200.` is substituted and the result simplified, `100 * x^2`
remains, and `x` has no value, so there is no number for `stored` to
hold. `@init` does not return a partly bound expression; `@substitute`
followed by `@simplify` does that when the result should stay symbolic.

## The repair

Bind `x` as well:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0106_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
