<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0050.md"} -->
# B0050: an immutable parameter is written

A parameter declared without `ref` or `own` borrows the caller's value for
reading only, so the function may not assign it or change it in place.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0050_bad/main.bu","outcome":"compile-error","code":"B0050"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0050_bad/main.bu"} -->

## Why

`steps` is a plain parameter: it borrows the caller's value, which
`steps -= 1` would change. Unlike a `let`, a parameter has two modes that
allow a write, so the message names both. The same code reports writing an
element or field of such a parameter, calling a changing method such as
`.append` on it, and taking `ref` to it.

## The repair

Declare the parameter `own`, so `countdown` counts down its own copy:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0050_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
