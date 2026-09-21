<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Hardcoded Lowering Reference

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json` — canonical contract; drives code generation
* `languages/bubas/lowering/src/lowering_engine.cpp` — generated `GeneratedLowerer` dispatch
* `languages/bubas/lowering/src/context.cpp`
* `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp`

## Entry Point

`generated_lower_entry` in `lowering_engine.cpp` constructs a
`bubas::lowering::Context`,
creates a `GeneratedLowerer` (setting `lowerExprCallback` and `lowerStmtCallback`),
and calls `lowerer.lowerStatement(&root)`.

This matches the Pascalli package/engine pattern, but BUBAS uses a language
context subclass and language-owned Tier C ops.

## GeneratedLowerer Responsibilities

`GeneratedLowerer` implements:

* post-order expression lowering via `lowerExprTree` + `collect_post_order`;
* statement lowering with terminator guard in `lowerStatement`;
* dispatch to generated `exec_*` methods covering the lowering package hooks;
* Tier C dispatch into `bubas_lower_ops.cpp`;
* shared dispatch for generic ops such as `lower_sequence_stmts`.

Query current hook and Tier-C counts with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).

## Runtime Helpers

`context.cpp` declares BIR runtime helper functions on demand:

* `bubas_print_number`
* `bubas_print_string`
* `bubas_print_newline`
* `bubas_print_tab`
* `bubas_string_from_cstr`
* `bubas_string_concat`
* `bubas_chr`
* `bubas_str_fn`
* `bubas_code`
* `bubas_val`
* `bubas_string_cmp`

Function bodies are materialized later by the backend runtime layer.
