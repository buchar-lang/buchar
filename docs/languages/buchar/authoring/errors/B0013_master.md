<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0013.md"} -->
# B0013: a function is used as a plain value

A declaration with `:=` takes its type from its value, and a bare function
name is not a value it can take one from: a function value needs its
function type written out.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0013_bad/main.bu","outcome":"compile-error","code":"B0013"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0013_bad/main.bu"} -->

## Why

`read_temperature` without parentheses names the function itself, not the
number it returns. Inferring a type from it would silently make `current` a
function, so the compiler asks for that type to be stated.

## The repair

To use the result, call the function:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0013_good/main.bu","outcome":"compile-pass"} -->

To keep the function itself as a value, annotate the declaration with its
function type and call it through the new name:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0013_good_typed/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
