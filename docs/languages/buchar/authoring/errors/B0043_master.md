<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0043.md"} -->
# B0043: a string slice is malformed

A string slice `string[a..b](s)` takes a `string` source and exactly one
range, whose bounds are integers.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0043_bad/main.bu","outcome":"compile-error","code":"B0043"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0043_bad/main.bu"} -->

## Why

`0.5 * title.len` multiplies by a `float`, so `cut` is a `float`, and so
is `cut - 1`. A bound counts bytes, and there is no byte half-way between
two others, so the compiler refuses a bound that is not an integer rather
than round it. The same code reports a source that is not a string, a
single index where a range belongs, and more than one range.

## The repair

Compute the cut with `//`, which divides two integers and gives an `int`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0043_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
