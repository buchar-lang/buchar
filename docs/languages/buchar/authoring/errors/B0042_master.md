<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0042.md"} -->
# B0042: a view slices a source or axes it cannot

A view constructor names one specifier for every axis of its source, keeps
at least one axis, and slices an `array` or a `dynarray`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0042_bad/main.bu","outcome":"compile-error","code":"B0042"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0042_bad/main.bu"} -->

## Why

`grid` has two axes, rows and columns, but `view[int, 1]` gives a
specifier for one. The `1` fixes the row; nothing says what to do with
the columns, and the compiler does not guess. The same code reports a view
whose every specifier is a fixed index, which would select one element,
and a source that is not an `array` or a `dynarray`, such as a `list` or
another view.

## The repair

Add `..` for the column axis, which keeps all of it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0042_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
