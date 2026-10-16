<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0095.md"} -->
# B0095: an operator has no symbolic meaning

A symbolic expression is built from `+`, `-`, `*`, `/`, `^` and the
numeric builtins, and any other binary operator in it is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0095_bad/main.bu","outcome":"compile-error","code":"B0095"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0095_bad/main.bu"} -->

## Why

`//` is integer division, an operation on run-time numbers. `@text` reads
`cell` as a formula over the symbols `x` and `width`, and the symbolic
operators have no term for `//`, so they could neither render, simplify
nor differentiate it. `%`, the shifts, the words such as `and` and `xor`,
and the comparisons such as `<` are refused the same way.

## The repair

Write the quotient with the builtin `floor`, which a symbolic expression
can hold:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0095_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
