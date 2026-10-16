<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../errors/B0028.md"} -->
# B0028: a dimension name is ambiguous between the systems in scope

Outside a `using` block, a dimension or unit name must mean one thing in
every dimensional system the program can see.

## The refused program

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0028_bad/main.bu","outcome":"compile-error","code":"B0028"} -->

The compiler reports:

<!-- case-diagnostic {"source":"tests/buchar/cases/compile/err_b0028_bad/main.bu"} -->

## Why

The conversion module brings in two systems, `SI` and `GravFPS`, and each
declares a `dim force`: one measured in newtons, the other in pounds-force.
A `def` signature stands at the top level, where no `using` block selects a
system, so `quantity[force]` could be either. A name both systems declare
alike, such as `minute`, is accepted. The same code reports a dimension or
unit name that no system in scope declares.

## The repair

Name the unit that only one system declares, here `newton`:

<!-- snippet {"source":"tests/buchar/cases/compile/err_b0028_good/main.bu","outcome":"compile-pass"} -->

[All error codes](../user/diagnostics_and_pitfalls.md)
