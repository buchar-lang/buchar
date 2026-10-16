<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0039.md"} -->
# B0039: the structure of a finalised sparse matrix is changed

A `sparsematrix` keeps the set of stored coordinates it was finalised
with. Stored values may be overwritten, but no operation may add or remove
a stored coordinate.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0039_bad/main.bu","outcome":"compile-error","code":"B0039"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0039_bad/main.bu"} -->

## Why

Whether `a[1, 1]` is a stored coordinate depends on the data, not on the
program text, and writing an unstored one would add to the structure. So
the compiler refuses the assignment form at every coordinate. The same
code reports `.add` and `.clear` on a `sparsematrix`.

## The repair

Overwrite the stored entry with `.update(i, j, v)`, which stops the
program if the coordinate is not stored:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0039_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
