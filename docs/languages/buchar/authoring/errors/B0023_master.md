<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0023.md"} -->
# B0023: quantities of different dimensions are combined

Two quantities can be added or subtracted only when their dimensions are
identical, because a sum of a length and a time has no physical meaning.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_dimension_bad/main.bu","outcome":"compile-error","code":"B0023"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_dimension_bad/main.bu"} -->

## Why

`distance` is a `quantity[meter]` and `duration` is a `quantity[second]`.
Their dimensions differ, so `distance + duration` is refused.

## The repair

Perform the operation whose dimensions make physical sense. Dividing a
length by a time is a speed:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_dimension_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
