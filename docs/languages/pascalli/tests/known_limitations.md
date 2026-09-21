<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Known Limitations

## Sources of Truth

* `docs/todo.md`
* `docs/references/development/logs/`
* `tests/pascalli/cases/compile/*/harness.skip`
* `tests/harness/test.py`

## Current Planned Limitations

Pascalli is nearly complete, but `docs/todo.md` still lists L8 nested procedures
and static links as optional future work. That feature would require nested
routine declarations, hidden static-link parameters, and access to enclosing
scope variables through parent frames.

## Skipped Harness Cases

Cases with `harness.skip` are intentionally excluded from the Pascalli semantic
harness. They are used for compile-error or not-yet-supported scenarios that
cannot produce the full sem/BIR/LL/stdout artifact set.

List current skipped cases and totals with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md),
using `$caseRoot = 'tests/pascalli/cases/compile'` and `$mainFile = 'main.pas'`. Every
active case participates in semantic, BIR, LLVM IR, and stdout parity.

## Runtime and ABI Decisions

The broader BUCLE runtime ownership decision is still open in `docs/todo.md`:
runtime helpers are currently LLVM-materialized, but there is a planned decision
about whether some runtime should become an external linked library. Do not
change that boundary casually as part of a Pascalli feature.

## Validation Risk

Pascalli has both dynamic and hardcoded paths. Any feature that only changes one
path is incomplete even if one command appears to work.
