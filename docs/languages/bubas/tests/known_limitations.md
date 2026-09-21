<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Known Limitations

## Sources of Truth

* `docs/todo.md`
* `docs/references/development/logs/`
* `tests/bubas/cases/compile/*/harness.skip`
* `tests/bubas/cases/compile/*/compile_only`

## Implemented Former Gaps

`DEF FN`, `INPUT`, the tested math functions, and `RND` are active compile and
runtime features when covered by active cases. Locate current coverage with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).

## Skipped Compile Programs

List current skipped compile tests with the marker command in
[Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/bubas/cases/compile'`.

## Compile-Only Program

`tests/bubas/cases/compile/t02_goto/` contains `compile_only` because it represents an
infinite loop. The compile harness treats successful compilation in both modes as
the relevant parity check.

## Runtime Approximation

The C runtime and LLVM-materialized runtime differ in the detail of BUBAS comma
tab handling: the C helper tracks 14-column tab zones, while the LLVM helper uses
a tab-character approximation. Treat this as a runtime polish area if exact ZX
Spectrum output layout becomes a requirement.
