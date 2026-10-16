<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0041.md"} -->
# B0041: a collection with a runtime extent is stored inside an aggregate

A `dynarray` stored as a record field or a static array element needs an
extent known when the program is compiled.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0041_bad/main.bu","outcome":"compile-error","code":"B0041"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0041_bad/main.bu"} -->

## Why

`samples` is a `var`, known only at run time. A field is created wherever
its record is, here by `Channel()`, and the extent written in the type is
not read there, so `data` would have no extent. A `dynarray` declared on
its own may use a runtime extent.

## The repair

Bind `samples` with `let`, a compile-time constant; the field can still be
resized at run time:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0041_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
