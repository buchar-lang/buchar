<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0097.md"} -->
# B0097: a symbolic operator stands where its result cannot be used

A symbolic operator that produces no value is a statement of its own,
and one whose value is its point stands where that value is used.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0097_bad/main.bu","outcome":"compile-error","code":"B0097"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0097_bad/main.bu"} -->

## Why

`@log` writes its text while the program compiles, and produces no value,
so `message` has nothing to hold. The same code reports `@save` where a
value is expected, `@snapshot` as a statement, and an `==` equation
outside an operand of `@solve`.

## The repair

Drop `@log` and keep the text, which the program prints when it runs. To
see the line while compiling instead, write `@log(...);` as a statement.

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0097_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
