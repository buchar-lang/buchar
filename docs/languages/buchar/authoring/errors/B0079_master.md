<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0079.md"} -->
# B0079: an imported module is not found

An import names a module by its path: `import report.banner` reads the file
`report/banner.bu`, looked up beside the importing file and then in the
standard library.

## The refused program

The module file is `banner.bu` in a directory `report` beside the program:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0079_bad/main.bu","outcome":"compile-error","file":"report/banner.bu"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0079_bad/main.bu","outcome":"compile-error","code":"B0079"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0079_bad/main.bu"} -->

## Why

`import banner` asks for a file `banner.bu` directly in one of the searched
directories, and there is none: the module lives one directory down, in
`report`. The message lists every directory the compiler tried, which tells
a misspelled name from a directory that was never searched.

## The repair

Import the module by its full path:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0079_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
