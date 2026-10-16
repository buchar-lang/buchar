<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0015.md"} -->
# B0015: no operator for these operand types

An operator is defined for particular operand types, and an expression
that applies it to any other pair is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_precedence_bad/main.bu","outcome":"compile-error","code":"B0015"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_precedence_bad/main.bu"} -->

## Why

A comparison binds more tightly than `or`, so `x == 1 or 2` groups as
`(x == 1) or 2`. Its left operand is a `bool` and its right operand is the
integer `2`, and `or` joins two `bool` values only. The same code reports
any other operator given operands it does not accept.

## The repair

Write each condition in full, so that both operands of `or` are comparisons:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_precedence_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
