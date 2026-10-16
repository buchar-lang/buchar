<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0064.md"} -->
# B0064: a name private to a module is used outside it

A module exports every top-level name except one that starts with an
underscore, which only the module's own code can use.

## The refused program

The program imports `prices`, the module file `prices.bu` beside it:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0064_bad/main.bu","outcome":"compile-error","file":"prices.bu"} -->

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0064_bad/main.bu","outcome":"compile-error","code":"B0064"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0064_bad/main.bu"} -->

## Why

`_vat_rate` is a top-level name of `prices`, but its leading underscore
keeps it inside the module, so the importer sees only `with_vat`. A module
can then change its private details without breaking its importers.

## The repair

Call the function the module exports for this purpose:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0064_good/main.bu","outcome":"compile-pass"} -->

A module that means to export the value drops the underscore instead.

[All error codes](../user/diagnostics_and_pitfalls.md)
