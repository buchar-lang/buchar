<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0094.md"} -->
# B0094: a listing index is not valid

An element of a `{...}` listing is selected while the program compiles, so
its index must be a whole number, known then, that names an element the
listing has.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0094_bad/main.bu","outcome":"compile-error","code":"B0094"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0094_bad/main.bu"} -->

## Why

Listing indices start at `0`, so the three elements of `{x, y, z}` are
`r[0]`, `r[1]` and `r[2]`, and `r[3]` is past the end. The index is
checked where `height` is applied to a listing. The same code reports an
index that is negative, fractional or not a compile-time constant, an
index into something that is not a listing, and an `@part` with more
indices than the listing has levels.

## The repair

Select the third element by its index from zero:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0094_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
