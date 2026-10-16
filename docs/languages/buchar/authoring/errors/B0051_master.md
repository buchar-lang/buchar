<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0051.md"} -->
# B0051: the target of an assignment or reference cannot be written

An assignment, or a `ref`, needs a target that is storage: a variable, an
element, or a field. Some expressions look like a target but only produce a
value.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0051_bad/main.bu","outcome":"compile-error","code":"B0051"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0051_bad/main.bu"} -->

## Why

`word` is a `var`, so it may be assigned as a whole. `word[0]` is not part
of it that can be written: on a string, `s[i]` reads one byte as a `char`
and has no write form. The rule concerns the shape of the target, not
whether its variable is mutable. The same code reports an assignment to a
literal, to a parenthesized tuple such as `(a, b)`, and a `ref` to an
expression that is not a variable, element, or field.

## The repair

Build the new text and assign it to the whole variable:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0051_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
