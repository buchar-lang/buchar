<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0038.md"} -->
# B0038: a sparse array, an assembly buffer, is used as a finished collection

A `sparsearray` only collects entries with `.add`. Reading an element,
iterating, or overwriting a value happens on the `sparsematrix` it is
finalised into.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0038_bad/main.bu","outcome":"compile-error","code":"B0038"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0038_bad/main.bu"} -->

## Why

`k` holds two separate contributions at `(0, 0)`, `1.5` and `2.5`. They
are added together only when the array is finalised, so before that there
is no single value at `k[0, 0]` to read. The same code reports a `for`
loop over a `sparsearray` and a call to its `.update`.

## The repair

Finalise the entries into a `sparsematrix` and index that; `a[0, 0]` is
`4`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0038_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
