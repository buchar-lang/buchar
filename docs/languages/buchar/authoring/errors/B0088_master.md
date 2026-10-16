<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0088.md"} -->
# B0088: a symbolic operator's parameters do not fit its signature

A symbolic operator such as `@table` runs while the program compiles, so
every parameter that shapes its result must be known then.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_structural_bad/main.bu","outcome":"compile-error","code":"B0088"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/guide_diag_structural_bad/main.bu"} -->

## Why

`@table[i = 0..count](i)` lists one entry for each value of `i`, so its
upper bound decides how long the result is. `count` is a `var`, whose value
exists only when the program runs, so the compiler cannot build the
listing. A bound may use literals and `let` constants. The same code
reports any other parameter that does not fit what the operator expects.

## The repair

Write the bound so that it is known while compiling, here as a literal:

<!-- snippet {"source":"tests/buchar/cases/compile/guide_diag_structural_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
