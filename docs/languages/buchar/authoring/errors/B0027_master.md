<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0027.md"} -->
# B0027: a dimensional system is unknown

`using NAME:` names a dimensional system that a `basedim NAME = ...`
declaration has introduced, either in the program or in a module it
imports.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0027_bad/main.bu","outcome":"compile-error","code":"B0027"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0027_bad/main.bu"} -->

## Why

The module `physics.units.si_units` declares its system as
`basedim SI = meter kilogram second ...`, and names are case-sensitive, so
`si` is a different name that nothing declares. The same message appears
when the spelling is right but the module that declares the system is not
imported; the unit names inside the block are then unknown as well.

## The repair

Spell the system as its `basedim` declaration does:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0027_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
