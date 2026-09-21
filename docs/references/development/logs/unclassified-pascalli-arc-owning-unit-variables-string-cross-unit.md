<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI — ARC-owning unit variables (`String`) cross-unit storage

**Commit:** (pending, 2026-07-14)

The last deliberately-deferred PASCALLI cross-unit shape. An ARC-owning unit-level `var`
(today only `String`) now gets real cross-unit storage with a correct init/release
lifecycle — the PASCALLI analogue of BUCHAR's 5-1b ARC module globals. Previously such a
`var` was diagnosed non-scalar (`is_unit_var_storable` admitted value kinds only). Test
`uses_shared_string`: importer assigns `msg := 'hello'`, reads it (→`hello`), value-decls
`local := msg` (deep clone), reassigns `msg := 'world'` (→`world`), and `local` is unchanged
(→`hello`, DG-5-R independence), both pipelines.

**Design (Option A — top-level ARC-pointer release; no `_init` construction).** A PASCALLI
`var` carries no initializer, so a `String` unit global's correct initial value is *null* —
identical to a local `String` slot (`ensure_slot` stores null). There is nothing to
construct, so no `<unit>_init` work is needed; only a single `arc_release` at `<unit>_final`
to drop the last-held owning reference (avoids the one-time leak). `String` is already `i8*`
in BIR (`global_storage_type`→`bir_type_inline`), and `bucle_arc_release` is null-safe, so a
never-assigned var releases as a no-op.

**Changes.**
- **`languages/pascalli/sem/src/module_resolution_pass.cpp` (sem source).** (1)
  `is_unit_var_storable` admits `K::String`. (2) New `is_unit_var_arc_owning` predicate
  (String/List/HashSet/DynArray). (3) In the var loop of `extract_decls_from_seq`, when a
  storable var is ARC-owning, `sem.unitFinalSet.insert(unitName)` — so an importer calls
  `<unit>_final` even when the unit source has no explicit `finalization` section (mirrors
  BUCHAR's `validate_module_structure` widening; the set is already bridged into both
  pipelines and P2-preserved).
- **`src/compiler/lowering/ops/lower_ops.cpp` (core).** (1) New `is_arc_pointer_global`
  helper. (2) `impl_lower_unit` collects ARC-owning unit-var globals; `lower_section_fn`
  gains an `epilogue` splice; `<unit>_final` is now emitted when the source has a
  finalization section **or** the unit owns ARC globals (synthesised otherwise), releasing
  each via `arc_release(load global)` — language-agnostic (`String`/`arc_release` are core,
  LA2-clean). (3) **Double-free fix:** `emit_string_scope_releases` now skips any symbol
  backed by a BIR global (`C.symToGlobal`). Such a symbol has module lifetime (released once
  by the owning unit's `<unit>_final`); a *borrowing* function's scope exit must not release
  it. Without this, the importer released `@msg` both in `strstore_final()` and in its own
  scope walk → use-after-free at program exit. Genuine local `String` slots are allocas,
  absent from `symToGlobal`, so they are still released. BUCHAR unaffected (it releases
  module globals via its `_final` epilogue, not scope-release — harness green).

**Validated.** dev build; `run_sem.py` OK (both modes, all cases incl. `uses_shared_string`);
BUCHAR `run_compile.py` OK; `check_regen_idempotence.py` OK (no generated files touched;
dev/stable trees match); stable build. Verified in emitted IR: `@msg = global ptr null`
(exported), single release in `strstore_final`, `bucle_arc_release` `internal` (P5), and no
`@msg` release left in `main`.

**Remaining 5-11 work:** only G6 (`Vector`/`Matrix` cross-module), blocked on 5-8.
