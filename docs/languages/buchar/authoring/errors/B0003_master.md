<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0003.md"} -->
# B0003: a collection element, key or value does not have the collection's type

A `list`, `set` or `assoc` declares the type of what it holds, and every
element, key or value put into it must have that type or one that widens
to it implicitly.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0003_bad/main.bu","outcome":"compile-error","code":"B0003"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0003_bad/main.bu"} -->

## Why

`readings` is a `list[int]`, so each of its elements is an `int`.
`append(22.5)` offers a `float`, and a `float` never narrows to an `int` on
its own, because the fraction would be lost. The same code reports an
element of a bracket literal, a `set` element, and an `assoc` key or value
that does not have the declared type.

## The repair

Declare the list with the element type its values need. The integer
elements of the literal widen to `float`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0003_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
