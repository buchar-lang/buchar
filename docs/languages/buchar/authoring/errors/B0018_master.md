<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0018.md"} -->
# B0018: a complex power has no defined branch

`^` with a `complex` base accepts an integer exponent only, because only an
integer power of a complex number has a single value.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0018_bad/main.bu","outcome":"compile-error","code":"B0018"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0018_bad/main.bu"} -->

## Why

`z ^ 0.5` asks for a square root of `3+4i`, and there are two: `2+1i` and
`-2-1i`. A fractional power has several values, and `^` does not choose one
of them for you. The same code reports a `complex` exponent, as in `2 ^ z`,
for the same reason.

## The repair

Call the function that names the value you want. `sqrt` returns the
principal square root:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0018_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
