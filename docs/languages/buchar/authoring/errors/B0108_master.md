<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0108.md"} -->
# B0108: a compile-time listing has no runtime type

A `{...}` listing exists only while the program compiles. It reaches the
running program only through a declaration whose type gives it a shape: a
`list`, `array`, `dynarray` or `tuple`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0108_bad/main.bu","outcome":"compile-error","code":"B0108"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0108_bad/main.bu"} -->

## Why

`@table` produces four values, and `squares` is declared `float`, a slot
for one. A scalar type does not say which collection they should become.
The same code reports a listing literal written as an
ordinary expression, a listing nested to different depths, and rows of
different lengths given to an `array` or `dynarray`.

## The repair

Declare `squares` with a collection type:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0108_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
