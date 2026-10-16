<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0032.md"} -->
# B0032: a retired type spelling is used

A few type spellings are no longer accepted, and the message names the
spelling that replaces each one.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0032_bad/main.bu","outcome":"compile-error","code":"B0032"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0032_bad/main.bu"} -->

## Why

`array[float]` gives no extent, so it does not say which of two different
collections it means. An `array[T, n]` has its extents fixed in its type and
cannot be resized. A `dynarray[T, d]` starts with the extents it is given
and can be resized as the program runs. `readings` is resized, so it is a
`dynarray`. The same code reports `quantity[D, n]`, which is written
`vector[D, n]`.

## The repair

Declare a `dynarray` with a starting extent; `resize` then sets the length:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0032_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
