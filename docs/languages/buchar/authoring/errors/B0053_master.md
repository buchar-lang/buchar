<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0053.md"} -->
# B0053: a collection is changed while it is being iterated

A `for` loop walks a collection element by element, so the loop body may
not add, remove, or resize the elements of the collection it walks.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0053_bad/main.bu","outcome":"compile-error","code":"B0053"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0053_bad/main.bu"} -->

## Why

`readings.remove(r)` would shorten `readings` and move its later elements
while the loop is still positioned inside it. The compiler refuses
`.append`, `.insert`, `.remove`, `.pop`, `.clear`, `.resize`, `.add`, and
`.put` on the loop's own collection; writing an element's value is no
change of structure. The same code reports a changing method called on a
borrowed `assoc` key or value inside its loop.

## The repair

Collect the elements to keep in a new list, then assign it once the loop
has finished:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0053_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
