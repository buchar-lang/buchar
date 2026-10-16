<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0081.md"} -->
# B0081: two modules of one program share a file name

The modules one program imports must have distinct file names, even when
they sit in different directories.

## The refused program

The program imports two modules, `solver/setup.bu` and `plot/setup.bu`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0081_bad/main.bu","outcome":"compile-error","file":"solver/setup.bu"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0081_bad/main.bu","outcome":"compile-error","file":"plot/setup.bu"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0081_bad/main.bu","outcome":"compile-error","code":"B0081"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0081_bad/main.bu"} -->

## Why

`solver.setup` and `plot.setup` are different modules, but both files are
named `setup.bu`. The compiler builds one object file per module, named by
the file name alone, so both would build `setup.obj`, and it refuses the
second import.

## The repair

Give one module a file name of its own, and declare and import it by its
new path:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0081_good/main.bu","outcome":"compile-pass","file":"plot/plot_setup.bu"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0081_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
