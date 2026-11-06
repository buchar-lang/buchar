<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0067.md"} -->
# B0067: a subscript does not fit the value it indexes

A subscript `value[i]` applies only to a value that can be indexed, and its
indices must be what that value expects.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0067_bad/main.bu","outcome":"compile-error","code":"B0067"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0067_bad/main.bu"} -->

## Why

`divide` returns a `tuple[int, int]`, so `result` is a tuple. Subscripts
belong to arrays and other collections, whose elements share one type; the
elements of a tuple may each have their own, so a tuple is never indexed.
The same code reports an index that is not an integer, and the wrong number
of indices, such as `grid[1]` on an `array[int, 2, 3]`, whether the
collection is a variable or is reached through a record field. It also
reports a subscript of a function: `pair[1]` names the function `pair`, which
has no elements, so index the result of a call, `pair()[1]`.

## The repair

Unpack the tuple into named values where it is declared:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0067_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
