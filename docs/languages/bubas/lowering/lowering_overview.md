<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Lowering Overview

BUBAS lowering turns a line-numbered BASIC-style AST into BIR. The central design
is a state-machine dispatch loop: each source line becomes a block, and control
flow statements update a program counter before branching back to dispatch.

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json` — canonical lowering contract
* `languages/bubas/manifest.json` — wires `bubas_lower.json` as `"lower"` section
* `languages/bubas/lowering/src/package.cpp` — generated from `bubas_lower.json`; dynamic pipeline registry
* `languages/bubas/lowering/src/lowering_engine.cpp` — generated from `bubas_lower.json`; hardcoded `GeneratedLowerer` dispatch; constructs `bubas::lowering::Context`
* `languages/bubas/lowering/src/dynamic_lowerer.cpp` — registers dynamic lowerer, language opcodes, and the BUBAS opcode dispatcher
* `languages/bubas/lowering/src/bubas_lower_ops.cpp` — BUBAS Tier-C op implementations
* `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bubas_lower_ops.hpp` — BUBAS Tier C op declarations
* `languages/bubas/lowering/src/context.cpp`
* `include/bucle/compiler/lowering/context.hpp`
* `docs/languages/bubas/bubas_state_machine.md`
* `docs/references/development/logs/`
* `docs/todo.md`

Query live node-hook and Tier-C entry counts with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).

## Source of Truth Model

`languages/bubas/lowering/bubas_lower.json` is the canonical lowering contract,
following the same model as `languages/pascalli/lowering/pascalli_lower.json`.
The generator (`bucle gen --language bubas --lower on`) reads it and produces
both `package.cpp` (dynamic pipeline registry) and `lowering_engine.cpp`
(hardcoded `GeneratedLowerer` dispatch class). Both files live under
`languages/bubas/lowering/src/` and are promoted from `out/generated/` via
`bucle submit --language bubas --what lowering`.

## Current Coverage

BUBAS lowering currently covers:

* numeric and string literals;
* numeric and string variables;
* numeric arithmetic, comparisons, boolean-style `and`/`or`/`not`;
* string concatenation and string comparison;
* `LET`, `PRINT`, `STOP`;
* `IF ... THEN`;
* `GOTO`, `GOSUB`, `RETURN`;
* `FOR` / `NEXT`;
* `DIM` and numeric array access;
* `CHR$`, `STR$`, `CODE`, and `VAL`.

Open compile-test items from `docs/todo.md` are string arrays and slices.

## Opcode Registration

BUBAS lowering opcodes are not in the core `validator.cpp` allowlists.
`languages/bubas/lowering/bubas_lower.json` declares `tierCOpcodes`. The
generated `lowering/src/lowering_registry.generated.cpp` adapter calls
`registerLanguageOpcodes("bubas", exprSet, stmtSet)` and registers the
handwritten dispatcher explicitly during language initialization. Any new
BUBAS Tier C op must be declared in `tierCOpcodes`, mapped from `nodeHooks`, and
implemented in the handwritten dispatcher and Tier C op source.

## Op Dispatch (SEP-3a)

BUBAS Tier C op implementations live in `bubas_lower_ops.cpp` (namespace
`bucle::langs::bubas::lowering::ops`). Both pipeline paths call these functions
through different entry points:

* **Dynamic path**: `dynamic_lowerer.cpp` registers a `bubas_dispatcher` function
  via `registerLangOpcodeDispatcher("bubas", ...)`. The generic
  `LoweringInterpreter::execStep` falls through to this dispatcher after exhausting
  Tier A generic ops. The dispatcher performs a `static_cast<Context&>` from the
  base `LoweringContext&` — safe because the BUBAS dynamic lowerer always
  constructs `bubas::lowering::Context` before invoking the interpreter.

* **Hardcoded path**: `lowering_engine.cpp`'s `GeneratedLowerer` constructs and
  holds a `bubas::lowering::Context&`. Its exec methods call BUBAS ops directly
  via `::bucle::langs::bubas::lowering::ops::impl_*`. The generic Tier A op
  `impl_lower_sequence_stmts` is called via `::bucle::lower::ops::`.

## Data Model

BUBAS lowering uses `bubas::lowering::Context` (extends `LoweringContext`) for
all state. The BUBAS-specific execution fields (`namedSlots`, `strSlots`,
`arraySlots`, `arrayDims`, `isStr`, `forLoops`, `allocaBlock`, `pcSlot`,
`gosubStk`, `gosubSp`, `smDispatch`, `smNextLine`) live in
`bubas::lowering::Context` (SEP-3c). `LoweringContext` is now fully generic:
it holds only language-agnostic BIR-building state.

For the complete registrar, CMake, and generated-file map, see
[`Semantic and Lowering Wiring`](../../../references/architecture/semantic_and_lowering_wiring.md).
