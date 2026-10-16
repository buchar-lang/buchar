<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0083.md"} -->
# B0083: a declaration that belongs at the top level is written inside a block

A function is declared with `def` at the top level of a file only, never
inside another function or block.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0083_bad/main.bu","outcome":"compile-error","code":"B0083"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0083_bad/main.bu"} -->

## Why

`square` is declared inside the body of `hypotenuse`. BUCHAR has no nested
functions: every function lives at the top level, and one function that
needs another calls it there, passing what it needs as arguments. The same
code reports a `def` inside any other block, such as a `using` block or a
loop.

## The repair

Move `square` out to the top level, beside `hypotenuse`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0083_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
