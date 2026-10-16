<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0062.md"} -->
# B0062: a `for` loop names the wrong number of index bindings

The names after `at` in a `for` loop locate each element in its source,
so there is exactly one for each index the source has.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0062_bad/main.bu","outcome":"compile-error","code":"B0062"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0062_bad/main.bu"} -->

## Why

`grid` has rank 2, and the loop visits each of its six elements, not each
row. An element of `grid` sits at a row and a column, so one name, `row`,
cannot say where it is. The same code reports `at` over `range(...)` or a
`set`, which have no indices, an `assoc` loop without its one key binding,
and a `sparsematrix` loop without its row and column bindings.

## The repair

Name one index for each axis:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0062_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
