<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0021.md"} -->
# B0021: zero is raised to a constant negative power

An integer power with a negative exponent is a reciprocal, and zero has
none, so an integer zero raised to a negative power is refused when both
are known while the program compiles.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0021_bad/main.bu","outcome":"compile-error","code":"B0021"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0021_bad/main.bu"} -->

## Why

`spacing` is a `let` bound to the integer `0`, so `spacing ^ -1` asks for
the reciprocal of zero. A literal base and exponent are refused the same way;
when either is a `var`, the power is checked as it runs and a zero base
stops the program. A `float` base is never refused: `0. ^ -1` is an
infinity.

## The repair

Give the base its real, nonzero value. A reciprocal is a fraction, so the
base is a `float` here: an `int` base under a negative exponent truncates
toward zero, and `2 ^ -1` is `0`.

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0021_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
