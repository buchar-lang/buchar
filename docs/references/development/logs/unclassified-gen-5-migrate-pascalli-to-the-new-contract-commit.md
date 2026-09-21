<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-5 — Migrate PASCALLI to the new contract (commit pending)

**Scope:** Closed all PASCALLI audit defects (P2–P5, P7); made PASCALLI sem
regeneration safe and fully reproducible.

**What was built:**

- `languages/pascalli/sem/include/.../json_hooks.hpp` — added `hook_forward_decl_mark`,
  `hook_procedure_decl_type`, `hook_function_decl_type` declarations
- `languages/pascalli/sem/src/json_hooks.cpp` — added `decl_is_forward` helper;
  `forward_decl_validate_and_build` shared impl; three new public hook functions;
  all three registered via `registerSemStateHook`
- `languages/pascalli/sem/src/passes.cpp` (pre-submission edit) — removed
  `decl_is_forward` static; replaced inline forward-marking with `hook_forward_decl_mark(_s)`;
  replaced pre/post-validation wrapping with `hook_procedure_decl_type` /
  `hook_function_decl_type` calls; added `// GEN-5: to be generated` markers on set-semantics
- `languages/pascalli/sem/pascalli_sem.json` — collect_decls: added `hook_call` for
  `hook_forward_decl_mark` after `declare_symbol` in procedure and function rules;
  resolve_types: replaced `build_routine_type` steps with `hook_call` for
  `hook_procedure_decl_type` / `hook_function_decl_type`
- `src/gen/emit_sem_passes.cpp` — added emitter branches for `resolve_set_type_spec`,
  `resolve_set_element_range_type`, `resolve_set_literal_type`
- `bucle gen sem --language pascalli` + `bucle submit --language pascalli --what sem`
  — `passes.cpp` and `package.cpp` replaced by generated versions; set-semantics now
  generated via shared ops; forward-declaration logic generated via hook_call
- `languages/pascalli/manifest.json` — moved `cmake/pascalli_init.cmake` from
  `handwrittenSources` to `generatedSources`; added `"cmake"` artifact entry
  (`from: "init/cmake", to: "cmake"`) for targeted cmake submission
- `bucle gen init --language pascalli` + `bucle submit --language pascalli --what cmake`
  — replaced handwritten cmake with manifest-driven generated cmake; now includes all
  handwritten sources correctly including `pascalli_runtime.cpp`
- `src/scripts/windows/generators/submit_pascalli.bat` — changed defaults to
  `WHAT=lowering`, `BACKUP=` (off), `CLEAN=` (off); expanded WHAT handler to cover
  all artifact names
- `docs/cli/gen.md:311` — corrected `--what lower` → `--what lowering`

**Validated:**

- Step 0 build + `run_sem.py` → OK (hook calls in stable passes.cpp work)
- `bucle gen sem --language pascalli` → succeeds (three set-semantics ops now emitted)
- Post-submission build → clean (generated passes.cpp compiles)
- `run_sem.py` → OK (dynamic == hardcoded parity with fully generated passes.cpp)
- `check_regen_idempotence.py` → 6/6 OK
- BUBAS and BUCHAR compile harnesses → OK (no regressions)
- Second sem gen + submit cycle → no diff on `languages/pascalli/sem/`

**Remaining risk:**

- The `first_seq_item` helper (used in the handwritten set-literal block) is now gone
  from passes.cpp; the generated `resolve_set_literal_type` uses the shared op which
  reads the ELEMENTS field directly — functionally equivalent, but the old
  field-presence detection fallback is also gone (safe since the dynamic path never
  used it and the harness passes)
- PASCALLI sem is now fully reproducible; Dev and Stable builds produce identical
  semantic output

---
