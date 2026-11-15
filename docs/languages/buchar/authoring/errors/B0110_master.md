<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0110.md"} -->
# B0110: a floating-point literal is larger than the largest float

A number written with a decimal point or an exponent is a `float` literal,
and its value may be at most 1.7976931348623157e308, wherever it is written.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0110_bad/main.bu","outcome":"compile-error","code":"B0110"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0110_bad/main.bu"} -->

## Why

A `float` holds no finite value past 1.7976931348623157e308, so `1e400`
could only become an infinity. The compiler refuses it rather than turn a
written number into an infinity without a word. A literal below the
smallest normal value is not refused: `1e-310` keeps its value, and
`1e-400` rounds to zero.

## The repair

Keep a quantity that large as its logarithm, and compute with that:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0110_good/main.bu","outcome":"compile-pass"} -->

A whole number of that size can be a `bigint` instead:
`let states: bigint = 1e400;`.

[All error codes](../user/diagnostics_and_pitfalls.md)
