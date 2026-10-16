<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0069.md"} -->
# B0069: an inner declaration hides an outer one

A block, loop or `with` binding may not declare a value whose name is
already declared in a scope that encloses it, so no name hides another.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0069_bad/main.bu","outcome":"compile-error","code":"B0069"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0069_bad/main.bu"} -->

## Why

`best` is declared at the start of `largest`, and the `if` inside the loop
declares a second `best`. That would be a new variable, gone at the end of
the `if`, and the function would return its first value unchanged.
Sibling blocks may reuse a name, and a function's parameters and locals
may reuse a top-level one.

## The repair

Assign to the outer variable instead of declaring a new one:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0069_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
