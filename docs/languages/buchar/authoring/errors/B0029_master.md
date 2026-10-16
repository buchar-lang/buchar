<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0029.md"} -->
# B0029: a scaled unit is used where a coherent unit is required

A quantity's type names a coherent unit, one with no numeric factor or
prefix, such as `meter` or `newton / meter`. A scaled unit such as
`kilometer` describes how a value is written, not how it is stored.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0029_bad/main.bu","outcome":"compile-error","code":"B0029"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0029_bad/main.bu"} -->

## Why

`kilometer` is declared as `kilo * meter`, a thousand metres. A length is
always held in the system's coherent unit, here the metre, so a type of
`kilometer` would leave the factor of a thousand with nowhere to live. The
same code reports a `dim` declaration whose right-hand side carries a
factor or prefix; a scaled name is declared with `unit` instead.

## The repair

Declare the quantity in metres and state the unit of the number with `in`.
The compiler converts it once, while compiling:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0029_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
