<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# SEP-3a — Lower Ops: BUBAS Tier C Separation (commit pending)

**Goal:** Move all 29 BUBAS/BASIC Tier C op implementations out of core `lower_ops`
into a BUBAS-owned library. Introduce a supplemental opcode dispatcher registration
mechanism in the dynamic interpreter so BUBAS-specific ops dispatch through the BUBAS
context type without polluting the generic path.

**What was built:**

- `languages/bubas/lowering/include/bucle/langs/bubas/lowering/bubas_lower_ops.hpp`
  *(new)*: Declares all 29 Tier C functions in namespace
  `bucle::langs::bubas::lowering::ops`, taking `Context&` (BUBAS subclass).
- `languages/bubas/lowering/src/bubas_lower_ops.cpp` *(new)*: Implements all 29
  Tier C functions (moved from `lower_ops.cpp`). Private helpers (`child_field`,
  `collect_sequence_items`, `block_has_terminator`, `ensure_fn`, `f64_from_bool`,
  `for_vacuity_branch`) live in its anonymous namespace.
- `include/bucle/compiler/lowering/ops/lower_ops.hpp`: Removed all 29 Tier C
  declarations (lines 218–433); core header now contains only Tier A ops.
- `src/compiler/lowering/ops/lower_ops.cpp`: Removed all 29 Tier C implementations
  and the BUBAS-only private helpers (`f64_from_bool`, `for_vacuity_branch`).
- `include/bucle/compiler/dyn-lower/interpreter.hpp`: Added
  `registerLangOpcodeDispatcher(lang, fn)` API declaration.
- `src/compiler/dyn-lower/interpreter.cpp`: Added `lang_dispatchers` registry
  (static map, lazy-init via function). `execStep` now falls through to the
  language dispatcher after exhausting generic ops, before returning
  "Unimplemented opcode" error.
- `languages/bubas/lowering/src/dynamic_lowerer.cpp`: Rewrote. Constructs
  `bubas::lowering::Context` in `bubas_dynamic_lower`. Added `bubas_dispatcher`
  function (dispatches all 29 Tier C ops via `static_cast<Context&>`); registers
  it via `::bucle::lower::registerLangOpcodeDispatcher`.
- `src/gen/emit_lower_package.cpp`: Extracted BUBAS emitter branches into
  `emit_lower_step_body_bubas` static helper (returns `bool`). Added `language`
  parameter to `emit_lower_step_body`; delegates to BUBAS helper when
  `language == "bubas"`. Added language-specific context includes and
  `isBubas`/`contextType` logic to `emit_lower_engine_source`.
- `src/gen/templates/lower/engine_class_frame_begin.tpl`: Parametrised with
  `{{CONTEXT_TYPE}}` for `GeneratedLowerer` constructor and member type.
- `src/gen/templates/lower/engine_class_frame_end.tpl`: Parametrised with
  `{{CONTEXT_TYPE}}` for private member and `generated_lower_entry` construction.
- `languages/bubas/lowering/src/lowering_engine.cpp` *(updated generated file)*:
  Added `context.hpp` and `bubas_lower_ops.hpp` includes. `GeneratedLowerer` and
  `generated_lower_entry` now use `::bucle::langs::bubas::lowering::Context`. All
  24 BUBAS Tier C exec method calls updated to `::bucle::langs::bubas::lowering::ops::`.
  Generic `impl_lower_sequence_stmts` remains at `::bucle::lower::ops::`.
- `languages/bubas/cmake/bubas_init.cmake`: Added `bubas_lower_ops.cpp` to
  `_BUBAS_LOWER_SRCS`.

**Documentation updated:**

- `docs/languages/bubas/lowering/lowering_overview.md`: Updated sources-of-truth list;
  added "Op Dispatch (SEP-3a)" and updated "Data Model" sections.
- `docs/references/architecture/dynamic_vs_hardcoded_modes.md`: Added
  "Language-Specific Op Dispatch (SEP-3a)" section describing the dispatcher
  registration pattern.
- `docs/references/architecture/source_of_truth_map.md`: Updated lowering opcode
  behaviour row to reflect Tier A / Tier C split.

**Parity impact:** Both dynamic and hardcoded paths call the same `impl_*` functions
through different entry points. BUBAS JSON contract unchanged; P3 compliance maintained
(all three BUBAS-side definition sites updated atomically).

**Validated:**

- Release build clean (`cmake --build out/build/clang-release-win -- -j 1`)
- `python tests/harness/python/run_sem.py` → OK (all PASCALLI and BUBAS parity cases)

---
