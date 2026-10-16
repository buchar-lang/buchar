<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0052.md"} -->
# B0052: a `for ref` alias is taken over values with no writable slot

`for ref` makes the loop variable an alias for each element's storage, so
the loop can run only over a mutable collection whose elements can be
written in place.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0052_bad/main.bu","outcome":"compile-error","code":"B0052"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0052_bad/main.bu"} -->

## Why

An `assoc` loop hands out each value as an immutable borrow, so there is no
slot for `count` to alias. The same code refuses `for ref` over a string,
whose bytes are values, over a `set`, whose elements are keys the set is
organised by, over a `sparsematrix`, and over a collection declared with
`let`.

## The repair

Read each value with a plain loop and write the new value back through its
key:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0052_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
