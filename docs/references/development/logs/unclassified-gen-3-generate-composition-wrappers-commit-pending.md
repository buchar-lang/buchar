<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-3 — Generate composition wrappers (commit pending)

**Scope:** Extended the init emitter to produce manifest-driven cmake fragments and two
stub composition wrapper files per language. The cmake emitter is the primary fix for
the audit's "hardcoded source list" findings.

**What was built:**

- `include/bucle/gen/emit_init_wiring.hpp` — added `nlohmann::json manifest` field to
  `InitEmitOptions`
- `src/gen/emit_init_wiring.cpp`:
  - `emit_cmake_fragment_legacy` — renamed from old hardcoded emitter (kept as fallback)
  - `emit_cmake_fragment_from_manifest` — new manifest-driven cmake emitter: reads
    `integration.handwrittenSources` (→ `_HW_SRCS`) and `integration.generatedSources`
    (→ `_GEN_SRCS` / `_GEN_INCLUDES`); derives include dirs from `.hpp` file paths;
    `_GEN_ROOT` switches between Stable and Dev; no hardcoded file names
  - `emit_cmake_fragment` — dispatcher: uses manifest-driven path when `integration`
    block present, else legacy fallback
  - `emit_sem_registry_wrapper` — generates `sem/src/semantic_registry.generated.cpp`;
    loads `*_sem.json` for `extensions.hookHeader`; stubs the hook include (Decision 2A)
  - `emit_lower_registry_wrapper` — generates `lowering/src/lowering_registry.generated.cpp`;
    loads `*_lower.json` for `extensions` and `tierCOpcodes`; stubs the opcode header
    include and lists all Tier C opcodes as comments
  - `emit_init_wiring()` main function — calls both new wrapper emitters; creates
    `outRoot/sem/src/` and `outRoot/lowering/src/` as needed
- `src/tools/bucle/commands/gen_command.cpp` — passes `M` to `initOpt.manifest`

**Generated cmake audit (key fixes):**

- BUBAS: now includes `bubas_lower_ops.cpp`, `bubas_runtime.cpp`; no `bir_lowerer.cpp`
- PASCALLI: now includes `pascalli_runtime.cpp`; keeps `bir_lowerer.cpp` (it exists)
- BUCHAR: now includes `lower_ops.cpp`, `buchar_runtime.cpp`; no `bir_lowerer.cpp`

**Validated:**

- Release build clean
- `bucle gen init` for all three languages produces 6 output files each (4 existing + 2 new)
- Generated BUBAS cmake correct: `_HW_SRCS` = 10 handwritten .cpp, `_GEN_SRCS` = 2 generated
- Sem registry wrapper includes correct hook header for each language
- Lowering registry wrapper lists all Tier C opcodes for BUBAS (29) and BUCHAR (6)
- `bucle submit --language pascalli --what init` → blocked by cmake collision check (correct)
- `run_sem.py` OK; BUBAS compile harness OK; BUCHAR compile harness OK

**Remaining risk / deferred to GEN-5/6/7:**

- Registry wrappers are stubs (include header only); real registrar function calls come
  in GEN-5/6/7 language migration phases
- `language_init.generated.cpp` deferred to GEN-5/6/7 (would conflict with existing
  `*_control_panel.cpp` until migration is complete)
- Generated cmake is blocked from submission by collision check until handwritten cmake
  is removed from `handwrittenSources` in GEN-5/6/7

---
