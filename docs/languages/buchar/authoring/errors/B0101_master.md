<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0101.md"} -->
# B0101: an `@save` cannot write its file

`@save` and `@snapshot` write an expression to a file while the program
compiles, and they refuse a file they could not write safely: one whose
name does not end in `.buex`, or one already written in the same compile.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0101_bad/main.bu","outcome":"compile-error","code":"B0101"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0101_bad/main.bu"} -->

## Why

A saved expression is ordinary BUCHAR source, and `@save` replaces whatever
the file held before. If it accepted `energy.bu`, a mistyped name could
overwrite a source file of the program, so the `.buex` extension is required
and never added silently. The same code reports a second save to a path an
earlier save in this compile already wrote, an expression that holds
`undefined`, which has no source form to save, and an `@load` whose file
does not end in `.buex`.

## The repair

Name the file with the `.buex` extension:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0101_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
