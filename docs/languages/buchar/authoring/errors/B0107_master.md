<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0107.md"} -->
# B0107: a symbolic result is non-finite

A symbolic operator whose result folds to `undefined`, or a `derive` output
that does, cannot stand where the program needs a value, because `undefined`
has no runtime value.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0107_bad/main.bu","outcome":"compile-error","code":"B0107"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0107_bad/main.bu"} -->

## Why

`slope(3., 0.)` is `3. / 0.`, and `@simplify` folds it while the program
compiles. A quotient with a zero divisor folds to `undefined`, which the
symbolic operators can carry and `@text` can show, but which is not a
`float` that `grade` could hold. The compiler refuses it here instead of
compiling a value the program never computed.

## The repair

Apply the expression to arguments it is defined for:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0107_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
