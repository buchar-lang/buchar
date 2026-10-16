<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0005.md"} -->
# B0005: an initializer's element count does not match the declared shape

A literal that initializes a collection of fixed shape supplies exactly one
value for each element the shape declares.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0005_bad/main.bu","outcome":"compile-error","code":"B0005"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0005_bad/main.bu"} -->

## Why

`array[string, 5]` declares five elements and the literal lists four. The
compiler does not fill the missing element on its own: the one shorthand is
an empty `[]`, which zeroes the whole array. The same code reports a nested
literal whose rows do not match the extent of their dimension, and a tuple
literal with the wrong number of components.

## The repair

Supply the missing element, so the literal has one value per element:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0005_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
