<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0034.md"} -->
# B0034: a collection type has the wrong number of dimensions

Some collection types fix their rank in their name, and every collection
type with extents needs at least one. A type written with a different
number of extents is refused.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0034_bad/main.bu","outcome":"compile-error","code":"B0034"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0034_bad/main.bu"} -->

## Why

`vector[float, 3, 3]` gives two extents, but a `vector` has exactly one
axis. Accepting it would make a two-dimensional array under a
one-dimensional name, so the compiler refuses the spelling instead. The
same code reports a `matrix` or `sparsematrix` without exactly two extents,
a third `sparsematrix` item that is a number rather than a storage format,
and a `dynarray`, `view` or `sparsearray` written with no extent at all.

A `dynarray`, `vector`, `matrix` or `sparsematrix` may state its rank without
extents, one `..` per axis: `dynarray[float, .., ..]`, and `vector[float]`,
`matrix[float]` or `sparsematrix[float]`, whose name is the rank. The code also reports `..` written
beside an extent, as in `dynarray[float, 3, ..]`, and the constructor form of
a type that states no extent, as in `matrix[float](source)`, which names no
shape to build.

## The repair

Name the rank-2 type the program means, `matrix[float, 3, 3]`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0034_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
