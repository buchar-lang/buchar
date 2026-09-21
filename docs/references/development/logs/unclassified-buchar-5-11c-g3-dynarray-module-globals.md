<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11c G3 — dynarray module globals

**Commit:** (pending, 2026-07-13)

Closes the last gated cross-module *storage* shape: a module can now export a
`dynarray[T,n]` global and an importer reads/borrows it (deep-clone on value-decl).

- **Root cause:** `sem_to_bir` (`languages/buchar/lowering/src/lower_ops.cpp`) had
  **no `DynArray` arm**, so it fell through to `i64` — but a dynarray value is an
  `i8*` ARC pointer (`BucharDynArray*`). Local dynarrays survived via opaque-pointer
  punning (an `i64` slot loaded as a `ptr`); a dynarray *global* emitted
  `arc_release(load i64)` and failed IR verification.
- **Decision (gate):** the **root-cause fix** — add `DynArray → typePtr(typeI8())` to
  `sem_to_bir` — over a localised global-only special-case, so dynarray is
  representationally consistent with list/set everywhere. It then joins `classify`
  class 1 and `is_global_storable` unchanged.
- **Construction:** an array literal (`[10,20,30]`) does **not** self-construct as a
  dynarray (unlike a `list[T](…)` constructor call), so the generic class-1
  `lowerExprCallback`+store left `<module>_init` empty (`@buffer` stayed null → reads
  printed nothing). The deferred global init now routes through a new shared
  `construct_dynarray_value` helper — extracted from `lower_dynarray_decl_init`, the
  same `impl_dynarray_value_from_init` + element-ARC-marking path a local decl uses —
  so declaration, global, and assignment all construct identically. Release is the
  class-1 `arc_release` in `<module>_final`.
- **DG-5-R verified:** `var c = buffer; c[0] = 99` leaves the module global's
  `buffer[0]` at 10 (deep clone, independent); no double-free.

**Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (`sem_to_bir`
DynArray arm; `classify` class 1; `construct_dynarray_value` extraction + the deferred
dynarray-global branch; message), `languages/buchar/sem/src/module_resolution_pass.cpp`
(`is_global_storable` admits DynArray; messages generalised). **Regenerated:** no
(hand-written source). **Tests:** t333 (dynarray global export/read); t315 repointed
to a **view** global — the last genuinely-non-storable shape (view is a non-owning
slice). **Validated:** full BUCHAR `run_compile.py` (both modes green incl. all 19
dynarray tests — the `sem_to_bir` change is transparent), `run_sem.py`, dev **and**
stable builds. **Remaining (5-11c):** G4 (PASCALLI parity), G5 (function-typed
values), G6 (Vector/Matrix, blocked on 5-8).
