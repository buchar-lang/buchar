<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0030.md"} -->
# B0030: no conversion rules connect the two dimensional systems

A `show` or `rebase` block presents quantities in another dimensional
system, so a set of conversion rules between the two systems must be in
scope.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0030_bad/main.bu","outcome":"compile-error","code":"B0030"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0030_bad/main.bu"} -->

## Why

The program imports the two systems, `SI` and `CGS`, and each module
declares its own units. Neither says how a kilogram relates to a gram:
that is stated by `rules SI -> CGS:`, which lives in a conversion module.
Without rules, `show CGS:` has no factor to present `sample` in grams with.
The same code reports a `rebase` block between two systems no rules
connect.

## The repair

Import the conversion module instead. It imports both systems and states
the rules between them:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0030_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
