<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0010.md"} -->
# B0010: an integer literal is larger than any integer type holds

A number written with digits alone is an integer literal, and it may be at
most 9223372036854775807, wherever it is written.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0010_bad/main.bu","outcome":"compile-error","code":"B0010"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0010_bad/main.bu"} -->

## Why

The spelling of a literal decides its kind: with no decimal point and no
exponent, `602214076000000000000000` is an integer literal even though it
initializes a `float`. Its value is far past the largest integer literal,
so the compiler refuses it rather than round it to a nearby number without
a word. The limit holds for every destination, including `uint64`.

## The repair

Write a large real number with an exponent, which makes it a `float`
literal:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0010_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
