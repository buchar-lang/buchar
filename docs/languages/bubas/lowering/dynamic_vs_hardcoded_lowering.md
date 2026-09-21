<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS Dynamic vs Hardcoded Lowering

## Sources of Truth

* `languages/bubas/lowering/bubas_lower.json` - canonical contract for both pipelines
* `languages/bubas/lowering/src/package.cpp` - generated dynamic package registry
* `languages/bubas/lowering/src/lowering_engine.cpp` - generated hardcoded dispatch
* `languages/bubas/lowering/src/dynamic_lowerer.cpp` - dynamic adapter, validator allowlists, and dispatcher
* `languages/bubas/lowering/src/bubas_lower_ops.cpp` - Tier C op implementations
* `src/compiler/lowering/ops/lower_ops.cpp` - shared Tier A/Tier B ops
* `tests/bubas/harness/run_compile.py`
* `docs/languages/bubas/bubas_state_machine.md`

## Current Parity Model

Both pipelines are driven from the same `bubas_lower.json` source of truth:

* hardcoded mode calls `generated_lower_entry()` in `lowering_engine.cpp`; its
  generated dispatch class calls BUBAS Tier C ops directly and shared ops where
  applicable;
* dynamic mode interprets the prebuilt package from `package.cpp`; after generic
  dispatch, `LoweringInterpreter` falls through to the registered BUBAS Tier C
  dispatcher.

Both paths construct `bubas::lowering::Context`. State-machine fields such as
`pcSlot`, `gosubStk`, `gosubSp`, `smDispatch`, `smNextLine`, `allocaBlock`, and
`forLoops` remain language-owned.

## Required Update Points

For every new BUBAS lowering feature:

1. Add the node hook to `languages/bubas/lowering/bubas_lower.json`.
2. Add or update the Tier C declaration and implementation in
   `bubas_lower_ops.hpp/.cpp`.
3. Update the validator allowlist and dynamic dispatcher in
   `languages/bubas/lowering/src/dynamic_lowerer.cpp`.
4. Update the BUBAS emitter supplement in `src/gen/emit_lower_package.cpp`.
5. Run `bucle gen lower --language bubas` and
   `bucle submit --language bubas --what lowering`.
6. Add or update compile parity tests.

## Validation Standard

Use:

```powershell
python tests/harness/test.py run bubas compile --strategy parity --build dev
```

The remaining compile-test work from `docs/todo.md` is string arrays and
slices. New work must preserve dynamic and hardcoded equivalence from the first
implementation step.
