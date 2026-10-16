<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0045.md"} -->
# B0045: a reference to a reference is written

A reference always aliases storage directly, so a `ref[T]` type never has
another `ref` as its `T`.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0045_bad/main.bu","outcome":"compile-error","code":"B0045"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0045_bad/main.bu"} -->

## Why

`counter` is a `ref[int]` aliasing `total`, and `ref counter` takes an
alias of what `counter` aliases, which is `total` itself. The result is a
`ref[int]`, not a reference to `counter`, so the type `ref[ref[int]]`
describes a value the language never produces.

## The repair

Declare `alias` as `ref[int]`; it then aliases `total`, as `counter`
does:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0045_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
