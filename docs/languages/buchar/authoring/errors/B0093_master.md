<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0093.md"} -->
# B0093: a symbolic expression with formals is used as a plain symbol

An `expr` with formals is a formula waiting for its arguments, and it can
stand where a value is expected only once it has them.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_expr_formal_bad/main.bu","outcome":"compile-error","code":"B0093"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_expr_formal_bad/main.bu"} -->

## Why

`twice` has one formal, `value`. The bare name `twice` leaves that formal
free, so it is not a value that `result` can hold.

## The repair

Apply the expression with one argument for each formal:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_expr_formal_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
