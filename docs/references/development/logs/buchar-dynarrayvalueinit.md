<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT — dynarray value semantics + element-ARC (core, A, B1, B2)

**Commit:** (pending, 2026-07-09)

Closed the `dynarray` array-literal-init / value-copy residual of BUCHAR-5-3
(surfaced by `local/playground/buchar/experimento_mortale/main12.bu`, where a grouped
`var a, b: dynarray[Point,2] = […], […]` segfaulted before first output) and built
the element-ARC foundation through bare-`string` elements.

- **Core.** Three defects fixed — grouped-decl uninitialised-slot crash
  (`impl_buchar_lower_grouped_value_decl` had no DynArray branch; SG1-class silent
  leak like the static-array one in 479216cd), dropped literal initializer
  (single-decl only `emit_dynarray_default_alloc`'d), and aliasing whole-array copy
  (`var c = a` shallow ARC-pointer store). Added `buchar_dynarray_flat_addr` +
  `buchar_dynarray_clone` and shared populate / borrowed-clone / owned-move lowering,
  routed through single- and grouped-decl DynArray branches (P6). Test `t281`;
  `main12.bu` runs to completion.
- **A — standalone assignment deep-copy (DG-5-K resolved: Tier B).** `c = a`
  deep-copies. Value-semantics helpers promoted to core Tier B
  (`impl_dynarray_value_from_init` et al. + `DynArrayRuntimeFns`), shared by the
  BUCHAR decl ops and core `impl_lower_assign` via a new `collectionCloneFns` map
  param (three op sites + `buchar_lower.json`, regenerated; PASCALLI unaffected). No
  new op. Test `t282`. Residual: array-literal RHS in a *standalone* assignment still
  no-ops (tracked).
- **B1 — container-layout foundation.** Appended an inert `elemDesc` pointer field to
  `BucharDynArray` (payloadSize 40→48) / `BucharList` (32→40), NULL for POD; landed
  alone to prove zero regression before any behaviour.
- **B2 — bare-`string` elements.** `dynarray[string]` / `list[string]` end-to-end via
  retain-on-enter / release-on-leave+destroy / transfer-on-pop, gated on `elemDesc`
  (no-op for POD → no golden churn, BUCHAR cases are stdout-only). Added
  `transitivelyOwnsArc` guard (allows `string`, rejects aggregate/value-collection —
  later lifted in B3). Tests `t283`/`t284`.

**Known limitations (todo.md/B4, not ARC bugs):** `list.remove`/membership on strings
match by object identity, not content; `var s = a[i]` unsafe (BUCHAR value-decl does
not retain a borrowed `string` RHS); literal element temporaries leak one reference.
Discipline: core value-semantics helpers Tier B (names caller-supplied), element-ARC
runtime Tier C in `buchar_runtime.cpp`. Dynamic == hardcoded (P6); `run_compile.py` +
`run_sem.py` + regen-idempotence green.
