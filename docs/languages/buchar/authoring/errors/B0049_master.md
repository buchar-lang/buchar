<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0049.md"} -->
# B0049: an immutable binding is written

A name bound with `let` holds one value for its whole lifetime, and an
assignment to it is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_immutable_bad/main.bu","outcome":"compile-error","code":"B0049"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_immutable_bad/main.bu"} -->

## Why

`count` is declared with `let`, so `count = 2` asks to change a value the
program promised would not change.

## The repair

Declare the binding with `var` when the program has to assign it again:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_immutable_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
