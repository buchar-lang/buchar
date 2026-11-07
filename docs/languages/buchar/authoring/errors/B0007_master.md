<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0007.md"} -->
# B0007: a bracket literal stands where nothing gives it a type

A bracket literal `[...]` has no type of its own. It takes its type from
the collection it initializes - a declaration, a parameter, a return or an
element - and is refused anywhere else.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0007_bad/main.bu","outcome":"compile-error","code":"B0007"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0007_bad/main.bu"} -->

## Why

`scores` is declared `int`, a single number, so the literal `[90, 85, 77]`
has no collection type to become. The later uses of `scores` as a list are
reported too, because an `int` has neither `append` nor `len`. The same
code reports a literal that no declaration types at all, such as an
operand of `+` or an argument of `print`. A vector beside the literal does
not type it either: `v + [1., 0.]` and `sum([1, 2])` are refused at the
literal, as is a literal passed to `norm`, `dot` or another vector
builtin. Unpacking does not type it: `let (a, b) := [1, 2];` and
`a, b = [1, 2];` are refused at the literal, because only a tuple unpacks.

## The repair

Declare the variable with the collection type the literal is meant to
build:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0007_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
