<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0031.md"} -->
# B0031: a physical quantity is assigned inside a `show` block

A `show` block only changes how quantities are read, so nothing inside it
may assign to a physical quantity.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0031_bad/main.bu","outcome":"compile-error","code":"B0031"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0031_bad/main.bu"} -->

## Why

Inside `show CGS:`, `sample` is presented in grams, but its storage is still
the SI one and nothing is carried back when the block ends. An assignment
there would change a presented copy and then be lost, so the compiler
refuses it rather than let the write vanish.

## The repair

Use `rebase CGS:` when the block is meant to change the quantity. Inside it
the value is held in CGS units, and the result is carried back to SI when
the block ends:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0031_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
