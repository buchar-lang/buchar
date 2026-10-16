<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0063.md"} -->
# B0063: a name is not declared, or not in scope as written

Every name a program uses must be declared where the use can see it: in an
enclosing block, at the top level of the file, or in an imported module
under the spelling the import gives it.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0063_bad/main.bu","outcome":"compile-error","code":"B0063"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0063_bad/main.bu"} -->

## Why

Each `grade` is declared inside one branch of the `if`, and a name declared
in a block ends at the block's `::`. By the `print`, both are gone, so
`grade` names nothing there. The same code reports a misspelt name, a
module's name written without the alias it was imported under, which the
message then spells out, and an `alias.name` that the module does not
export.

## The repair

Declare `grade` once, before the `if`, and assign it in each branch:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0063_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
