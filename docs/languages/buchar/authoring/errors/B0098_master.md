<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0098.md"} -->
# B0098: a compile-time listing exceeds its size limit

A `{...}` listing holds at most 4096 elements, and that includes the
listing of derivatives `@d` builds while the program compiles.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0098_bad/main.bu","outcome":"compile-error","code":"B0098"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0098_bad/main.bu"} -->

## Why

`samples` is a listing of 2000 expressions, and `@d[wrt = {a, b, c}]`
differentiates each of them by three variables, so it would build
6000 derivatives. Each is simplified while the program compiles, and the
limit turns what would look like a hung compiler into an error.

## The repair

Sample the model more coarsely, so that 200 x 3 derivatives fit:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0098_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
