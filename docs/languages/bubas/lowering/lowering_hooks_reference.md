<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Lowering Hooks Reference

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp`
* `languages/bubas/lowering/src/bubas_lower_ops.cpp`
* `languages/bubas/lowering/src/lowering_engine.cpp`

## Current State

BUBAS has no legacy escape-hook registry. JSON node hooks use language-owned
Tier-C opcodes plus generic operations. Query live counts with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).

## What Looks Like a Hook

The BUBAS `Context::Hooks` struct is not a package hook mechanism. It is a
hardcoded visitor convenience for declaring runtime helper functions in the BIR
module. Dynamic lowering creates equivalent declarations through shared lowering
ops.

Runtime helper declaration methods include:

* print helpers;
* string allocation/concat/conversion/comparison helpers;
* `CHR$`, `STR$`, `CODE`, and `VAL` helpers.

## Preferred Extension Path

For new BUBAS lowering behavior, first decide whether the operation is generic
(Tier A/B) or language-specific (Tier C). A Tier C change updates
`bubas_lower.json`, the BUBAS op declaration/implementation and dispatcher, and
the generated hardcoded composition path, then regenerates and validates both
modes. Do not add BUBAS-specific logic to generic core lowering ops.
