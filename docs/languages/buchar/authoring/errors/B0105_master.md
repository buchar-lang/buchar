<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0105.md"} -->
# B0105: a symbolic operation has no result for this input

A symbolic operator that cannot produce an exact answer for its operand
stops the compile with an error instead of returning something else.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0105_bad/main.bu","outcome":"compile-error","code":"B0105"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0105_bad/main.bu"} -->

## Why

At `t = 0` both halves of `decay` vanish, so `@limit` applies L'Hopital's
rule and differentiates each half. That gives `exp(-t)` over `2 * t`, and
the message describes this quotient: its denominator vanishes at `0` and
its numerator does not, so the function grows without bound and has no
limit there. The same code reports `@d`, `@integrate`, `@series`, `@solve`,
`@factor` and `@polar` when they have no answer for an operand.

## The repair

With `t` in the denominator instead of `t^2`, the limit exists:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0105_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
