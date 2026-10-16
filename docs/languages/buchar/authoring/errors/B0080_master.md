<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0080.md"} -->
# B0080: a module declares a name that does not match its import path

A module's name is its path, and its `module` declaration states that path
in full, as the import that reaches the file spells it.

## The refused program

The program imports `report.banner`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0080_bad/main.bu","outcome":"compile-error"} -->

The module file `report/banner.bu` declares itself:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0080_bad/main.bu","outcome":"compile-error","file":"report/banner.bu","code":"B0080"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0080_bad/main.bu","file":"report/banner.bu"} -->

## Why

The file at `report/banner.bu` is the module `report.banner`. Its
declaration `module banner;` names a different module, the one a file
`banner.bu` would hold, so the file and its declaration disagree about
which module this is.

## The repair

Declare the full path the module is imported by:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0080_good/main.bu","outcome":"compile-pass","file":"report/banner.bu"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
