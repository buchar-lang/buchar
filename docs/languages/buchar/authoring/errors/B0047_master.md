<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0047.md"} -->
# B0047: a view parameter is declared `own`

An `own` parameter gives the function an independent copy of its argument.
A `view` owns no elements, so a view parameter cannot be `own`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0047_bad/main.bu","outcome":"compile-error","code":"B0047"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0047_bad/main.bu"} -->

## Why

A view is a window onto the elements of another collection, here `data`.
A copy of the view is a copy of the window, not of the elements, so the
doubling would still change `data` - the opposite of what `own` promises.
Only the collection a view looks into has elements to copy.

## The repair

Take `own` of the array itself; the function doubles its own copy and
`data` keeps `4`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0047_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
