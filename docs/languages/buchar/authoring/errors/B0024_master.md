<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0024.md"} -->
# B0024: an argument that must be dimensionless carries a dimension

`sin`, `cos`, `tan`, `asin`, `acos`, `atan`, `exp`, `ln`, `log2`, `log10`,
`expm1` and `log1p` accept only a dimensionless argument: a plain number or
a ratio of quantities whose dimensions cancel.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0024_bad/main.bu","outcome":"compile-error","code":"B0024"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0024_bad/main.bu"} -->

## Why

`elapsed` is a time in seconds, so `exp(-elapsed)` would need a meaning for
"e to the power of three seconds", and there is none: the series
`1 + x + x^2/2 + ...` adds a time to a squared time. The exponent of a decay
is a time measured in units of the time constant. The same code reports
an elementwise form such as `exp_into` given a dimensioned vector.

## The repair

Divide by the time constant. A ratio of two times is dimensionless and needs
no cast:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0024_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
