<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0036.md"} -->
# B0036: a sparse storage format is unknown or not available

A `sparsematrix` type may name its storage format as a last item, and that
item must be a format the compiler provides, which is `csr`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0036_bad/main.bu","outcome":"compile-error","code":"B0036"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0036_bad/main.bu"} -->

## Why

`csc` names a known format, compressed columns, but the compiler stores
every sparse matrix in compressed rows and has no `csc` layout to give
`a`. The same code reports a name that is no storage format at all; the
recognised names are `csr`, `csc`, `bsr` and `dia`.

## The repair

Leave the format out, which selects `csr`, or write `csr` itself:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0036_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
