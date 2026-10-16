<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0019.md"} -->
# B0019: a constant is divided by zero

An integer division by zero has no result, so an integer `/`, `//` or `%`
whose divisor is known to be zero while the program compiles is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0019_bad/main.bu","outcome":"compile-error","code":"B0019"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0019_bad/main.bu"} -->

## Why

`rows` is a `let` bound to `0`, so its value cannot change and the compiler
knows it. `total_seats // rows` can therefore only fail, and it is reported
before the program runs. A divisor written as the literal `0` is refused the
same way. A `var` divisor is checked when the division runs instead, and a
zero there stops the program. A `float` division is never refused: `1. / 0.`
is an infinity.

## The repair

Give the divisor the value the computation needs:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0019_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
