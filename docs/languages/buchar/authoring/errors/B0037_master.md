<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0037.md"} -->
# B0037: a sparse matrix is finalised from something other than a rank-2 sparse array

`sparsematrix[T, n, m](k)` builds a sparse matrix from the entries
collected in `k`, and `k` must be a rank-2 `sparsearray`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0037_bad/main.bu","outcome":"compile-error","code":"B0037"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0037_bad/main.bu"} -->

## Why

`dense` is a `matrix`, which stores every element, zeros included. The
constructor finalises the coordinate and value pairs a `sparsearray`
collects; it does not scan a dense matrix for nonzero elements. The same
code reports a `sparsearray` whose rank is not 2.

## The repair

Collect the nonzero entries in a `sparsearray` with `.add`, then finalise
that:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0037_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
