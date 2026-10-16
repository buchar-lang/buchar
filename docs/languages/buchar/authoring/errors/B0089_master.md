<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0089.md"} -->
# B0089: a symbolic operator's variable list is malformed

An operator that works with respect to variables - `@d`, `@solve`,
`@integrate`, `@collect`, `@substitute` and others - takes them in its
brackets, and that list must name each variable once, in one form.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0089_bad/main.bu","outcome":"compile-error","code":"B0089"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0089_bad/main.bu"} -->

## Why

`@solve` is given an equation but no unknown. The compiler does not pick
one: an equation such as `a * x - b` has several free symbols, and which
to solve for is the program's choice. The same code reports a name given
twice, named variables and `wrt = ...` together, a `wrt` that is not a
variable, a name used only as a function, and an `@integrate` list that
mixes ranges with bare names.

## The repair

Name the unknown in the brackets:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0089_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
