<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0104.md"} -->
# B0104: an operation is unavailable inside `@dimcheck`

A recipe that `@dimcheck` checks may use only operations whose result
dimension follows from the dimensions of their operands.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0104_bad/main.bu","outcome":"compile-error","code":"B0104"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0104_bad/main.bu"} -->

## Why

`@dimcheck` follows the dimension of each expression in the recipe, not
its form. `@denominator(total)` picks one factor out of the form of
`total`, and the dimension of `total` alone does not say what that factor
is. The same code reports `@numerator` and `@load` in a checked recipe,
an operator such as `@integrate` given a listing, and a range whose
bounds depend on a formal.

## The repair

Take the denominator outside the checked recipe:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0104_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
