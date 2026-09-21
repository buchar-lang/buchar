<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# SEP-3c — LoweringContext Cleanup (commit pending)

**Goal:** Remove the 12 BUBAS-specific fields promoted into `LoweringContext` and
restore them to `bubas::lowering::Context`. After this phase `LoweringContext` is
fully generic: no language-specific fields, no BUBAS-shaped state.

**What was built:**

- `include/bucle/compiler/lowering/context.hpp`: Removed 12 BUBAS-specific fields
  (`namedSlots`, `arraySlots`, `arrayDims`, `strSlots`, `isStr`, `ForLoopRecord`
  struct + `forLoops`, `allocaBlock`, `pcSlot`, `gosubStk`, `gosubSp`, `smDispatch`,
  `smNextLine`) and the comments that accompanied them. Updated struct comment to note
  that language-specific execution state lives in language-owned context subclasses.
- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/context.hpp`: Added
  the 12 fields with their comments into `bubas::lowering::Context`. Updated the class
  comment from "isStr and strSlots are inherited from LoweringContext (promoted in BIR-6)"
  to the current description. `ForLoopRecord` is now a nested struct of `Context`.
- `languages/bubas/lowering/src/bubas_lower_ops.cpp`: Updated two private helpers
  (`f64_from_bool`, `for_vacuity_branch`) from `LoweringContext&` to `Context&` —
  required because they access `allocaBlock`, `pcSlot`, and `smDispatch`. Updated
  one explicit `LoweringContext::ForLoopRecord` reference to `Context::ForLoopRecord`.
  No changes to public op signatures or logic — all already took `Context&` (SEP-3a).

**Documentation updated:**

- `docs/languages/bubas/lowering/lowering_overview.md` — Data Model section updated;
  removed "will move to the subclass in SEP-3c" note; reflects current state.
- `docs/languages/bubas/lowering/lowering_opcode_reference.md` — BUBAS-Specific Context
  Fields section updated from "shared `LoweringContext` fields" to `bubas::lowering::Context`.
- `docs/languages/bubas/lowering/dynamic_vs_hardcoded_lowering.md` — State-machine
  fields now attributed to `bubas::lowering::Context`.
- `docs/languages/bubas/bubas_state_machine.md` — Same correction.

**Validated:** Release build clean (19 targets rebuilt). `python tests/harness/python/run_sem.py` → OK.
No generated files needed regeneration (pure struct move; no JSON contract changes).

---
