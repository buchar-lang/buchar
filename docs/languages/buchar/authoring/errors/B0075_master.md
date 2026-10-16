<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0075.md"} -->
# B0075: a variant inspection names a value or alternative that is not a variant's

`is` and `as` inspect a `variant`, and the type they name must be one of
its four alternatives: `int`, `float`, `complex`, or `string`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0075_bad/main.bu","outcome":"compile-error","code":"B0075"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0075_bad/main.bu"} -->

## Why

A `variant` that holds a whole number holds it as an `int`, never as an
`int32` or another integer width. `is` tests the exact alternative without
converting, so `reading is int32` asks about a type the variant can never
hold, and the compiler refuses the test instead of letting it be false
forever. The same code reports an `is` or `as` applied to a value that is
not a `variant` at all.

## The repair

Name the alternative the variant actually stores, here `int`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0075_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
