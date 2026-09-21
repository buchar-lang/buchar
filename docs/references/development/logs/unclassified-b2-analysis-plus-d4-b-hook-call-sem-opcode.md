<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# B2 analysis + D4=B: `hook_call` sem opcode infrastructure — complete

**Context:** Pre-work for B2 (generator scaffold). Investigation mapped which language
files are currently generated vs. manual, corrected the scope of B2, and resolved D4.

**Key findings from the B2 analysis:**
- `package.hpp` and `package.cpp` are already emitted by `bucle gen sem` — not B2 targets.
- `passes.cpp` (also from `bucle gen sem`) contained two manually-added helpers that would
  be lost on regeneration. D4=B resolved this.
- `json_hooks.hpp`/`json_hooks.cpp` empty stubs added as B2 scaffold targets.

**What was built (D4=B):**
- `hook_call` sem opcode: added to `emit_step_body` in `emit_sem_passes.cpp`; generated
  `passes.cpp` now includes `json_hooks.hpp` and calls hook functions via `fn(_s)`.
- `SemStateHookFn` registry: `registerSemStateHook` / `findSemStateHook` added to
  `include/bucle/compiler/sem/hook_registry.hpp` and `src/compiler/sem/hook_registry.cpp`,
  keyed by `(language, hookName)`.
- `hook_call` in dynamic pipeline: handler added to `src/compiler/sem/interpreter.cpp`;
  `"hook_call"` added to `kActions` in `src/compiler/sem/validator.cpp`.
- `pascalli_sem.json`: `parameter_decl_type` and `variable_decl_type` prepend
  `hook_call "hook_resolve_set_type_for_decl"`; `binary_operator_type` replaces
  `apply_binary_operator_typing` with `hook_call "hook_resolve_binary_operator_type"`.
- `json_hooks.hpp` / `json_hooks.cpp`: declared and implemented both hooks; static
  registrar registers them on startup; `json_hooks.cpp` added to `pascalli_init.cmake`.
- `passes.cpp`: removed both helper bodies; replaced all three call sites with hook calls.

**Validated:** Full release build clean. `run_sem.py` → OK.

**Remaining:** Other manually-maintained rule bodies in `passes.cpp` (`resolve_set_type_spec`,
`resolve_set_literal_type`, forward-declaration logic) are future hook migration candidates;
deferred out of B2 scope.

---
