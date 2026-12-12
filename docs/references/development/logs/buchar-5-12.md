<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-12 - `own` independent-value parameters (+ `ParamMode` rename)

**Commit:** `5b1317ec` (2026-07-19)

Phase 5-12 originally scoped two non-default parameter modes (`ref` + `copy`).
By the time it was scheduled, **`ref x: T` had already landed via the BUCHAR/1-1
`ref[T]` first-class reference type** (by-reference alias ABI), so the developer
directed that the `ref` half be skipped and only the independent-value mode be
built, adopting PASCALLI's `ParamMode` infrastructure.

**Decision gates (resolved with the developer this session):**
- Reuse the existing `ref[T]` machinery for `ref` params; do **not** re-plumb
  them onto `ParamMode::Reference`.
- Model the independent-value mode with a **new core `ParamMode::Copy`** (generic
  copy-in, cf. Ada `in`), keeping BUCHAR's default `borrow` on `ParamMode::Value`
  so the FS-7 borrow-immutability gate stays intact.
- **DG-5-H override:** the surface keyword is **`own`**, not `copy` — `copy` is
  the existing Pascal substring builtin (`copy(s,i,n)`) and a legal identifier,
  and this grammar only supports globally-reserved keywords.

**Core (LA1-neutral):** renamed `ParamMode::Var → ParamMode::Reference` (BUCLE's
name) across core + PASCALLI + BUCHAR references; added `ParamMode::Copy`. The
call-arg check (`impl_sem_validate_call_arguments`) and caller lowering
(`collect_call_args` + new `is_copy_param`) accept `Copy` as a by-value
string-like mode. A `Copy` fixed-string argument is routed through a fresh
callsite temporary + checked copy (`impl_initialize_fixed_string`, dispatching
literal/ARC/fixed→fixed) instead of aliasing the caller's storage; the callee
treats it exactly like a borrow slot but mutable.

**BUCHAR:** grammar `<def_param_head>` gains an `'own' <ident>` fork
(`mode='own'`); sem maps `own → ParamMode::Copy` on the param symbol
(`hook_buchar_propagate_name_type`) and the routine type
(`hook_buchar_resolve_def_fn_type` + cross-unit `materialize_function_signature`),
excludes it from the FS-7 mutation gate, and rejects `own` on any non-fixed-string
type (SG1). No new sem hook — so no pass-plan / `json_hooks.hpp` / JSON sync — and
no lowering regen (shared `impl_*`); only the grammar was regenerated + submitted.

- **Files changed:** `include/bucle/compiler/sem/type.hpp`,
  `src/compiler/sem/ops/sem_ops.cpp`, `src/compiler/lowering/ops/lower_ops.cpp`,
  `languages/pascalli/sem/src/module_resolution_pass.cpp`,
  `languages/buchar/grammar/modules/buchar_declarations.bgsyn`,
  `languages/buchar/sem/src/json_hooks.cpp`,
  `languages/buchar/sem/src/module_resolution_pass.cpp`.
- **Generated regenerated:** BUCHAR lexer/parser (`bucle gen --language buchar`
  → `TK_OWN`, `<def_param_head>` fork), submitted (`bucle submit`, 59 records).
- **Validated:** BUCHAR compile harness 370/370 (dynamic == hardcoded), incl. new
  `t386_own_param_independent` (independence + ARC + cross-capacity + literal),
  `t387_own_param_overflow` (checked-copy overflow runtime path),
  `t388_own_param_non_fixed_error` (SG1). PASCALLI sem OK, BUBAS compile OK.
  Dev + stable release presets both build clean; `own` verified on the
  stable-built compiler in both modes.
- **Remaining risk:** `own` is implemented for fixed strings only (records /
  static arrays deferred by design). Pre-existing, unrelated: fixed-string
  subscript-assignment (`s[0]='X'`) silently no-ops even for a plain local; and
  the BUBAS *frontend* harness has a pre-existing number-formatting golden drift
  (`value=4.000000` vs `4`), untouched by this work.
