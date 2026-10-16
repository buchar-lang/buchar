<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0008.md"} -->
# B0008: the element type of a literal cannot be inferred

A bracket literal with no declared type becomes a `list` whose element type
is read from the literal's own elements, so those elements must determine
one element type.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0008_bad/main.bu","outcome":"compile-error","code":"B0008"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0008_bad/main.bu"} -->

## Why

`:=` gives `names` the type of its initializer, and `[]` has no elements
to read a type from. The compiler takes the type from the initializer
alone, not from the strings appended later. The same code reports a
literal whose elements have no common type, such as `[1, "a"]`, or nest to
different depths, such as `[1, [2, 3]]`, and the same literals iterated
directly by a `for`.

## The repair

Annotate the declaration with the list type it is meant to have:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0008_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
