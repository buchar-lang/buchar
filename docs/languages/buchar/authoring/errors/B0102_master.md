<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0102.md"} -->
# B0102: an `@load` file does not hold a valid saved expression

`@load` reads an expression that `@save` or `@snapshot` wrote to a `.buex`
file, and the file must exist when the program compiles and hold exactly
what a save wrote.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0102_bad/main.bu","outcome":"compile-error","code":"B0102"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0102_bad/main.bu"} -->

## Why

`@load` runs while the program compiles, and a relative `file` names a path
in the directory the compiler runs from. No `force.buex` exists there,
because nothing has saved one, so there is no expression to load. The same
code reports a file that declares no `_buex_version` and so is not a saved
expression, and a file whose expression no longer matches its recorded
`_buex_key` because it was edited by hand.

## The repair

Save the expression before loading it, here in the same program:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0102_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
