<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Transpile `gen lower` to compiled-in lowering visitor — Phase F-4.B

Extended `src/core/cppgen/emit_lower_package.cpp` with `emit_lower_engine_header`
and `emit_lower_engine_source`. `gen lower` now produces four files instead of two:
`package.hpp`, `package.cpp` (unchanged — dynamic interpreter path),
`lowering_engine.hpp`, `lowering_engine.cpp` (new — compiled-in hardcoded path).

`lowering_engine.cpp` contains a self-contained `GeneratedLowerer` class:

- Verbatim helpers from `src/lower/interpreter.cpp` (collect_post_order,
  collect_sequence_items, child_field, block_has_terminator, resolved_type,
  resolved_symbol, slot_for, bir_type, ensure_slot, canon_op, label_block,
  ensure_fn, is_forward_or_external, lower_subroutine_body, node_type_matches)
  — all in the anonymous namespace, no LoweringInterpreter dependency.
- `lowerExprTree` — post-order expr dispatch (same walk as interpreter).
- `lowerStatement` — stmt dispatch with LabelEntryPoint terminator bypass.
- `dispatchExpr` / `dispatchStmt` — node-type switch generated from nodeHooks.
- Per-hook `exec_<NodeType>` methods — each opcode transpiled to direct C++ calls.
- `generated_lower_entry(root, mod, sem*)` — free function in language namespace,
  used as the `--hardcoded` path entry point.

New emitter helpers added to `emit_lower_package.cpp`:

- `engine_header_rel`, `engine_source_rel` — path helpers
- `emit_lower_step_body` — transpiles all 21 opcodes (19 F-3 + 2 Phase A)
  with args baked in from `step.args`, callbacks reusing `C_.lowerExprCallback`
  / `C_.lowerStmtCallback` (constructor binds them to `lowerExprTree`/`lowerStatement`)
- `emit_lower_engine_header` / `emit_lower_engine_source` — top-level generators

Bug fixed in emitter: `lower_for` ternary `SLE:::bucle` → `SLE : ::bucle`
(spacing around ternary colon before `::` namespace separator).

CMakeLists.txt: added `if(EXISTS lowering_engine.cpp)` block (same pattern as
`package.cpp`) to compile the engine when it exists in the lowering root.

Validated: zero-warning release build; `run_sem.py` → OK (23 tests).
Confirmed: `lowering_engine.cpp` contains 0 calls to `LoweringInterpreter`
or `runLoweringPipeline`.
