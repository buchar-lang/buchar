<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0014.md"} -->
# B0014: a type alias is used as a constructor

A `type` declaration that names an existing type gives it a second name,
and that name cannot be called like a function.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0014_bad/main.bu","outcome":"compile-error","code":"B0014"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0014_bad/main.bu"} -->

## Why

`celsius` is another name for `float`, not a new type with a constructor,
so `celsius(21.5)` calls something that is not callable. A value of the
alias type is any `float`. A collection conversion is written with the
underlying type the same way: for an alias of `matrix[float, 2, 3]`, the
conversion is `matrix[float, 2, 3](source)`.

## The repair

Annotate the declaration with the alias and give it a plain value:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0014_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
