<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering JSON contract — Phase A (vocabulary + pascalli_lower.json)

* Defined the full lowering instruction vocabulary in
  `docs/references/lowering/lowering_instruction_vocabulary.md`:
  * two modes: `expr` (post-order, reads child `val`) and `stmt`
    (pre-order, drives children explicitly via `lower_expr`/`lower_stmt`)
  * `nodeHooks` flat map: one handler per AST node type name
  * expression opcode set: `emit_const_*`, `emit_alloca`, `emit_load`,
    `emit_store`, integer and float arithmetic, `emit_icmp`, `emit_fcmp`,
    `emit_call`
  * statement opcode set (V1): `lower_expr`, `lower_stmt`, `ensure_slot`,
    `invoke_hook`
  * `invoke_hook` escape hatch matching the semantic hook mechanism
  * manifest wiring (`lower.main`/`lower.outRoot`) and `submit` artifact
    (`"lowering"`)
* Wrote `languages/pascalli/lowering/pascalli_lower.json`:
  * 23 node types covered; 2 fully declarative (`StringASTNode`,
    `BooleanASTNode`), 21 via named C++ escape hooks
  * all escape hooks named and described in the top-level `hooks` table
  * `SequenceItemASTNode` and scaffolding nodes correctly absent (skipped
    by the engine)
* Added `lower` section to `languages/pascalli/manifest.json`
  (mirrors the `sem` section structure).
* Added `"lowering"` artifact to the `submit` block in `manifest.json`.
* `bir_lowerer.cpp` left untouched — it is the Stable reference, exactly
  as handwritten semantic C++ was the reference when the semantic
  interpreter was built.
* Validated: both JSON files parse clean (no C++ build step needed; no
  interpreter yet).



This file is the historical record of finished engineering tasks.
Active tracking lives in `todo.md`. Long-term vision lives in `visions.md`.

---
