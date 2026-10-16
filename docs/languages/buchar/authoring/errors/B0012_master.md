<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0012.md"} -->
# B0012: a literal does not fit a fixed-capacity string

A `string[N]` holds at most `N` bytes, so a string literal written into it
must be no longer than its capacity.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0012_bad/main.bu","outcome":"compile-error","code":"B0012"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0012_bad/main.bu"} -->

## Why

`currency` is a `string[3]`, and `"EURO"` is four bytes long. The capacity
is part of the type, and the literal's length is known while compiling, so
the assignment is refused before the program runs. A string whose length
is known only at run time is checked when it is written, and an overflow
then stops the program.

## The repair

Write a value that fits the capacity, or declare a larger capacity when
longer values are expected:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0012_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
