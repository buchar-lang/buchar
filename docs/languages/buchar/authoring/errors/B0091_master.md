<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0091.md"} -->
# B0091: an `@select` condition is malformed, or none holds

`@select` chooses one of its branches while the program compiles, so each
condition must be a comparison it can decide, and one branch must always
be chosen.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0091_bad/main.bu","outcome":"compile-error","code":"B0091"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0091_bad/main.bu"} -->

## Why

The operands alternate condition and value: here two pairs and no
default. With `terms` equal to `3`, neither condition holds, and
`@select` has no empty result to fall back on. The same code reports a
condition that is not a comparison, such as `@select(1., a, b)`.

## The repair

Add a fifth operand; an odd count makes the last one the default:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0091_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
