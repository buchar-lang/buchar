<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0044.md"} -->
# B0044: a reference could outlive its referent

A `ref[T]` aliases storage it does not own, so it may refer only to a
variable that lives at least as long as the reference itself.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0044_bad/main.bu","outcome":"compile-error","code":"B0044"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0044_bad/main.bu"} -->

## Why

`raised_limit` is declared inside the `if` block and ends with it, while
`limit` is declared outside and is still used after the block. After the
`::`, `limit += 5` would write to a variable that no longer exists. The
same code reports a `ref[T]` used as a record field or collection element
type, and a function declared to return one.

## The repair

Declare `raised_limit` beside `limit`, so it lives as long as the
reference:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0044_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
