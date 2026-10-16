<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0099.md"} -->
# B0099: a units rendering is given an operand with no physical quantity type

`@text[mode=units]` appends the unit of its operand, so the operand must
be a physical quantity whose dimension is known where `@text` is written.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0099_bad/main.bu","outcome":"compile-error","code":"B0099"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0099_bad/main.bu"} -->

## Why

`mass` and `speed` are plain `float` values, so `kinetic(mass, speed)` is a
`float` with no unit to name. The compiler does not promote a `float` to a
dimensionless quantity, which would invent a dimension the program never
declared. The same code reports an operand that is still symbolic and so
has no single dimension yet.

## The repair

Declare the arguments as quantities inside a `using` block, so the result
has a dimension the compiler can label:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0099_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
