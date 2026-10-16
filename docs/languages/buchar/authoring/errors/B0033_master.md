<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0033.md"} -->
# B0033: a type's extent or capacity is not a valid compile-time integer

An `array` extent and a fixed-string capacity are part of the type, so each
must be an integer known while the program compiles: a literal, a `let`
constant, or an expression over them.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0033_bad/main.bu","outcome":"compile-error","code":"B0033"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0033_bad/main.bu"} -->

## Why

`days` is a `var`, so its value exists only when the program runs and could
change before the array is declared. `array[float, days]` would then have no
fixed size. The same code reports a fixed-string capacity that is not a
constant, is below one byte or exceeds the largest allowed, a `dynarray`
extent that is not an integer, an `array` extent of zero or less, and a
negative extent of a `dynarray`, `sparsearray`, `sparsematrix` or `view`.

## The repair

Bind the extent with `let`, so that the compiler knows it. A length known
only at run time needs `dynarray[float, days]` instead.

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0033_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
