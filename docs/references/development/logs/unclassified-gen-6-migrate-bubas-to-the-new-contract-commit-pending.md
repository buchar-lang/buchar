<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# GEN-6 — Migrate BUBAS to the new contract (commit pending)

**Scope:** Moved BUBAS lowering wiring calls from `dynamic_lowerer.cpp` into a
generated composition wrapper; corrected BUBAS cmake; removed phantom sem plan.

**What was built:**

- `languages/bubas/lowering/bubas_lower.json` — added `extensions.dynamicLowererFn`
  (`bubas_dynamic_lower`) and `extensions.dispatcherFn` (`bubas_dispatcher`)
- `src/gen/emit_init_wiring.cpp` — rewrote `emit_lower_registry_wrapper` to generate
  real wiring content when `dispatcherFn`/`dynamicLowererFn` are declared: extern
  declarations from `dynamic_lowerer.cpp`, plus `registerDynamicLowerer`,
  `registerLangOpcodeDispatcher`, `registerLanguageOpcodes` static initializer with
  opcode lists from `tierCOpcodes`; stub path retained for languages without wiring
  fields; output path changed to `init/lowering-registry/src/` to avoid collision with
  bootstrap `dynamic_lowerer.cpp`
- `languages/bubas/lowering/src/dynamic_lowerer.cpp` — Step 0 trivially complete (no
  inline Tier C logic to extract); moved `bubas_dispatcher` and `bubas_dynamic_lower`
  from anonymous namespace to named `bucle::langs::bubas::lowering` namespace; removed
  `BubasLoweringRegistrar` (wiring moved to generated wrapper)
- `languages/bubas/manifest.json` — moved `cmake/bubas_init.cmake` from
  `handwrittenSources` to `generatedSources`; added `lowering/src/lowering_registry.generated.cpp`
  to `generatedSources`; added `"cmake"` and `"lower-registry"` artifacts
- `bucle gen init --language bubas` + `bucle submit --language bubas --what lower-registry`
  → `languages/bubas/lowering/src/lowering_registry.generated.cpp` created with full wiring
- `bucle submit --language bubas --what cmake` → cmake replaced with manifest-driven version
- `languages/bubas/interface/src/bubas_control_panel.cpp` — removed placeholder sem
  pass alias registrations and `registerDefaultAstPassPlan` (audit B7: no real BUBAS
  sem factories exist; placeholder plan silently succeeded but was meaningless)
- `docs/cli/gen.md:251` — changed "Submit-safe" to "Submit-guarded" with collision caveat
- `docs/cli/submit.md:135` — removed claim that `--what init` is always safe

**Validated:**

- BUBAS compile harness 15/15 OK (dynamic and hardcoded parity)
- `run_sem.py` OK (PASCALLI no regression)
- BUCHAR compile harness OK
- Generated lowering artifact (`package.cpp`, `lowering_engine.cpp`) is idempotent
- Idempotence script shows `bubas_lower.json` and `dynamic_lowerer.cpp` in diff — these
  are the uncommitted GEN-6 handwritten edits, not gen+submit cycle regressions

**Remaining risk / deferred:**

- Decision 1A: dispatcher logic stays handwritten in `dynamic_lowerer.cpp`; the generated
  wrapper only wires it, does not regenerate the if-chain; this is the correct scope for
  GEN-6 and documented in done.md
- BUBAS sem pass factories do not exist; `registerDefaultAstPassPlan` was removed; when
  real BUBAS semantics are implemented, both plan and aliases must be added back

---
