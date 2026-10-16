<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0016.md"} -->
# B0016: collection extents do not match

An elementwise operation between collections pairs their elements one by
one, so both operands must have the same rank and the same extent along
every axis.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_extent_bad/main.bu","outcome":"compile-error","code":"B0016"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_extent_bad/main.bu"} -->

## Why

A `vector[float, 3]` has three elements and a `vector[float, 2]` has two.
The extent is part of the vector's type, so the compiler sees that the third
element of `left` would have no partner and refuses the sum before the
program runs.

## The repair

Give both operands the same extent, or construct the shape the operation
needs explicitly:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_extent_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
