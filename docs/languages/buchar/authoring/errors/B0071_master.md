<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0071.md"} -->
# B0071: a value name conflicts with a module alias

The alias given in `import ... as name` names the module throughout the
file, so no value - a variable, parameter or local - may take that name.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0071_bad/main.bu","outcome":"compile-error","code":"B0071"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0071_bad/main.bu"} -->

## Why

`f` already names the module `io.text.format`, so that `f.fmt_fixed`
reaches its function. Declaring a value `f` as well would leave `f` with two
meanings in one file, and `f.fmt_fixed(f, 2)` shows how unreadable that
becomes. The same code reports an alias that matches a builtin name, or a
value exported by a module imported without an alias.

## The repair

Give the value its own name, or choose another alias:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0071_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
