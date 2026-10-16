<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0070.md"} -->
# B0070: a reserved builtin name is redeclared or bound

The names of the builtin constants `pi`, `e` and `I` and of the builtin
functions belong to the language, and a program may not declare anything
under one of them.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0070_bad/main.bu","outcome":"compile-error","code":"B0070"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0070_bad/main.bu"} -->

## Why

`e` is Euler's number in every BUCHAR program. A value named `e` would
change what `e` means in the rest of the file, and a formula written with
Euler's number would read the energy instead. The same code reports a
parameter, loop variable, `def`, `type` or `expr` named after a constant, a
`def` named after a builtin function such as `norm`, and a symbolic
operator's index named after a constant.

## The repair

Give the value a name of its own:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0070_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
