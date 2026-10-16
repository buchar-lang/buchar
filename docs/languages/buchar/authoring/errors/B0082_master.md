<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0082.md"} -->
# B0082: a module has statements at its top level

The top level of a module holds declarations only. Code a module runs on
its own belongs in an `initialization:` or `finalization:` block.

## The refused program

The program imports `banner`, the module file `banner.bu` beside it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0082_bad/main.bu","outcome":"compile-error"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0082_bad/main.bu","outcome":"compile-error","file":"banner.bu","code":"B0082"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0082_bad/main.bu","file":"banner.bu"} -->

## Why

`print("heat solver", version);` is a statement, and in a module file it
stands where only declarations such as `let`, `var`, and `def` may. A module
is not run like a program; it runs code only when its blocks say so.

## The repair

Move the statement into an `initialization:` block, which runs once before
the importing program's own statements:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0082_good/main.bu","outcome":"compile-pass","file":"banner.bu"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
