<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0022.md"} -->
# B0022: a combination this release does not support

Some operations are defined for most operand types but not for every one.
This code marks a combination that this release of the compiler does not
support, and the message names it.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0022_bad/main.bu","outcome":"compile-error","code":"B0022"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0022_bad/main.bu"} -->

## Why

`^` raises a number to a power, but it does not take a `matrix` base, so
`rotation ^ 2` is refused even though `rotation * rotation` is a valid
product. The same code reports other unsupported combinations: a vector or
matrix function given `complex` or sparse operands it does not accept, a
complex-valued physical quantity in a matrix or vector operation, and a
module exporting a global variable whose type cannot be shared between
modules.

## The repair

Write the power as the repeated product, as the message suggests:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0022_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
