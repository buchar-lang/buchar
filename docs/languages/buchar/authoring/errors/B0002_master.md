<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0002.md"} -->
# B0002: a value's type does not match the type its destination requires

Every place a value goes - a variable, an argument, a return, a record
field - has a type, and the value written there must have that type or a
type that widens to it implicitly.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0002_bad/main.bu","outcome":"compile-error","code":"B0002"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0002_bad/main.bu"} -->

## Why

Dividing the `float` `total` by the `int` `count` gives a `float`, and
`share` is declared `int`. Numbers convert one way only: an `int` fills a
`float` slot, but a `float` never becomes an `int` on its own, because that
would silently drop the fraction. The same code reports a mismatched value
in an assignment, a `return`, a function argument and a record field, and a
condition of an `if`, a `while` or a `where` that is not a `bool`.

## The repair

Write the narrowing as a conversion with `int(...)`, or declare `share` as
a `float` if the fraction matters:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0002_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
