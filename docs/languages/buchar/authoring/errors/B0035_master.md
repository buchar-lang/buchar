<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0035.md"} -->
# B0035: a numeric collection is given a non-numeric element type

A `sparsearray` or `sparsematrix` holds numbers: integers of any width,
`float`, `complex`, or a dimension. Any other element type is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0035_bad/main.bu","outcome":"compile-error","code":"B0035"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0035_bad/main.bu"} -->

## Why

A sparse collection stores only the coordinates it was given and treats
every other coordinate as zero. That implicit zero is a number, so the
element type must be numeric, and `bool` is not. The same code reports a
`vector` or `matrix` whose element type is `variant`.

## The repair

Record each link as the integer `1`, which leaves every missing link as
`0`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0035_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
