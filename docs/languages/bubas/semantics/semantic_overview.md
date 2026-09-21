<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Semantic Overview

This page documents the current BUBAS semantic layer as implemented. BUBAS is
not yet backed by a rich declarative semantic package like Pascalli.

## Sources of Truth

* `languages/bubas/sem/bubas_sem.json` - minimal semantic contract.
* `languages/bubas/sem/src/passes.cpp` - current semantic pass registrar.
* `languages/bubas/sem/src/json_hooks.cpp` - current hook registrar.
* `languages/bubas/interface/src/bubas_control_panel.cpp` - registered pass
  aliases and default plan.
* `languages/bubas/lowering/` - current practical semantic enforcement during
  AST to BIR lowering.
* `docs/references/development/logs/` and `docs/todo.md` - implementation status and known gaps.

## Current Contract

`bubas_sem.json` declares:

* language key `bubas`;
* contract version `1`;
* namespace `bucle::langs::bubas::sem`;
* generated output root `out/generated/languages/bubas/sem`;
* case-insensitive identifier policy with ASCII canonicalization;
* no semantic passes.

The BUBAS manifest has semantic generation disabled, and the stable semantic
implementation currently registers no AST semantic passes.

## Current Meaning Boundary

At the current implementation stage, most BUBAS language meaning is enforced by:

* grammar shape;
* generated AST node structure;
* AST to BIR lowering;
* BIR execution/lowering/runtime behavior;
* compile parity harnesses.

The semantic layer is therefore best understood as a reserved integration point.
It establishes the language key and naming policy, but it does not yet build a
complete `sem::Context` model for declarations, types, or calls.

## Status Implication

When working on BUBAS today, do not assume semantic facts such as
`resolvedType`, `resolvedSymbol`, `resolvedCall`, or `valueCategory` are
available. Check the lowering implementation and tests for the current source of
truth. If a new feature needs reusable semantic facts, design the semantic pass
and update both dynamic and hardcoded paths from the start.
