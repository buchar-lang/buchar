<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0060.md"} -->
# B0060: a value that is not iterable is iterated

The source of a `for` loop, the expression after `in`, must be something
with elements to visit: `range(...)`, an array, a collection, or a string.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0060_bad/main.bu","outcome":"compile-error","code":"B0060"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0060_bad/main.bu"} -->

## Why

The message calls the loop's source its range. Here it is `count`, a
single `int`, and a number has no elements, so the loop has nothing to
visit. A `for` does not count up to an integer by itself; counting is what
`range` does. A tuple, a record, or any other single value is refused in
the same way.

## The repair

Loop over `range(count)`, which visits `0` up to `count - 1`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0060_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
