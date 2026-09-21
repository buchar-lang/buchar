<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11b Stage 4 — ARC-leaf aggregate module globals + closeout

**Commit:** (pending, 2026-07-12)

Closes 5-11b's global-storage line: a module can now export an **ARC-leaf-owning value
composite** — `tuple[string,int]`, a `record` with string/collection fields, `array[string,n]`
— as a global, and an importer reads it (deep-clone on value-decl). The last remaining shape,
**dynarray globals, is deferred** (representation mismatch, below).

- **Storage reuses established engines.** ARC-leaf aggregates take the same inline
  value-composite (`classify` class 3) path POD aggregates already used — `impl_copy_aggregate`
  does the ARC-aware copy-in in `<mod>_init`. The only new piece is release: at `<mod>_final`,
  `emit_deferred_releases` now destroys an ARC-owning aggregate global's leaves once via the
  BUCHAR-local `aggregate_arc_op(C, ptr, semTy, /*op=destroy*/2)` (which ensures the per-type
  `__arc_elem_witness_<T>` and calls op 2 — the same DG-5-M engine locals/fields/elements use).
  `classify` drops the old `transitivelyOwnsArc ? -1` gate (StaticArray/Tuple/Record → class 3
  unconditionally); `is_global_storable` (sem) matches.
- **DG-5-R verified.** Importer read is borrowed; `var p = person` deep-clones — mutating the
  clone then taking a fresh clone still reads the original value (module global unchanged); no
  double-free (clean exit; `_final` destroy balances the owned-rvalue-literal construction).
- **dynarray globals deferred.** `dynarray[T,n]`'s BIR handle is an **i64**, not the i8* ARC
  pointer list/set use, so the class-1 path emits `arc_release(i64)` and fails IR verification.
  Kept sem-gated; the `is_global_storable` / lowering messages now name only dynarray.

**Files changed:** `languages/buchar/lowering/src/lower_ops.cpp` (`classify` class-3 ungate;
`emit_deferred_releases` ARC-leaf destroy; updated unsupported-shape message);
`languages/buchar/sem/src/module_resolution_pass.cpp` (`is_global_storable` admits ARC-leaf
StaticArray/Tuple/Record; updated `diagnose_nonstorable_global` message). **Regenerated:** no
(both are hand-written source, not JSON-driven). **Tests:** t324 (tuple[string,int] global),
t325 (record-with-string global + value-clone read), t326 (array[string,2] global); t315
repointed to a dynarray global (the shape still gated). **Validated:** full BUCHAR `run_compile.py`
(both modes green incl. new), `run_sem.py`, dev release build; DG-5-R independence checked by
hand (both modes). **Remaining risk / known gaps:** (1) dynarray globals (deferred, above);
(2) *direct* field read of an imported record global (`person.name` where `person` is imported)
prints nothing — a pre-existing **cross-module member-access** gap (in-file `person.name` works;
the clone-then-read idiom used by t319/t325 works), orthogonal to storage; (3) the two
pre-existing record-lowering gaps (by-value record return, nested record access) still block
cross-module record *function returns*.
