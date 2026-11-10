<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Known Limitations

## Sources of Truth

* `docs/todo.md`
* `docs/references/development/logs/`
* `tests/pascalli/cases/compile/*/harness.skip`
* `tests/harness/test.py`

## Current Planned Limitations

Nested procedures and static links are not implemented. `PASCALLI/L8` is on
the deferred list in `docs/todo.md`, and the feature catalogue records it as
planned. It would require nested routine declarations, hidden static-link
parameters, and access to enclosing scope variables through parent frames.

## Skipped Harness Cases

Cases with `harness.skip` are intentionally excluded from the Pascalli semantic
harness. They are used for compile-error or not-yet-supported scenarios that
cannot produce the full sem/BIR/LL/stdout artifact set.

List current skipped cases and totals with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/pascalli/cases/compile'` and `$mainFile = 'main.pas'`. Every
active case participates in semantic, BIR, LLVM IR, and stdout parity.

## Runtime and ABI Decisions

PASCALLI's runtime is written in C as runtime fragments under
`languages/pascalli/runtime/`, compiled to bitcode and linked into the one
runtime module each program owns (P5 in `AGENTS.md`). Do not change that
boundary as part of a PASCALLI feature.

## Validation Risk

Pascalli has both dynamic and hardcoded paths. Any feature that only changes one
path is incomplete even if one command appears to work.
