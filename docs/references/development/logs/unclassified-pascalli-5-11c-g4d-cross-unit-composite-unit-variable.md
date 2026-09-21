<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# PASCALLI/5-11c G4d — cross-unit composite unit-variable storage (L9c closeout)

**Commit:** (pending, 2026-07-13)

Fourth slice of the PASCALLI parity closeout, and the L9c closeout. A composite unit-level
`var` (declared in a unit's `interface`) now crosses a `uses` boundary and gets real
cross-unit storage that the importing program reads and writes. Test `uses_shared_var`:
a `record` (`origin.x/y` = 3/4), an `array[1..3] of integer` (`vec[1]`/`vec[3]` = 10/30), a
subrange (`d` = 7), an enum (`ord(c)` = 2), and a `set of` enum (`Red in flags`/`Green in
flags` = 1/0) — all read/written from `main`, byte-identical in both pipelines. `String`
unit vars stay diagnosed (ARC lifecycle is a later stage).

The scalar half of L9c (unit-level `var` → zero-init BIR global in the generic
`impl_lower_unit`, plus `SymbolKind::Variable` bridging into `symToGlobal` in
`impl_lower_unit`/`impl_lower_program`) was already in place and fixed the `RunCount` latent
bug. G4d completes it for composites, in two parts:

**1 — Lift the cross-unit var diagnostic (PASCALLI walker, `module_resolution_pass.cpp`).**
The var arm in `extract_decls_from_seq` previously flagged any non-scalar unit var
(`is_composite_type_spec` → `diagnose_nonscalar_export`). It now materialises the var's type
via `materialize_type_spec` (any shape G4a/b/c can build — array, subrange, enum, set,
record, pointer) and injects the `Variable` symbol when a new `is_unit_var_storable` gate
passes (PASCALLI value kinds: scalar, enum, subrange, record, array, static array, set,
pointer). Only ARC-owning (`String`) or unmaterialisable types keep the 5-11a diagnostic.

**2 — Fix composite-global sizing (core lowering — the real fix).** The generic
`impl_lower_unit` created each unit-var global with plain `bir_type(declaredType)`, but
`bir_type` decays a *value* `Array`/`Set` to `default → i64` (arrays/sets are normally
pointer-decayed for parameter passing). So `@vec = global i64` under-allocated an
`array[1..3]` global to 8 bytes, and `vec[3] := 30` overflowed into the next global (the
importer read `2` — the clobbering value of the following enum global). Records
(`{i64,i64}`), enums, and subranges already sized correctly. Fix: a new core
`global_storage_type(C, ty)` mirrors the per-kind sizing `ensure_slot` already uses for
*local* allocas — `Array → typeArray(elem, total)` (multi-dim flattened), `Set → typeArray(i64,
W)` (`W = setWordCount`), else `bir_type_inline` (StaticArray inline, else `bir_type`). It is
used at the three global-creation sites: `impl_lower_unit`'s `createGlobal` and both external-var
bridges (`impl_lower_unit` + `impl_lower_program` `ensure_external_global`), so a defining unit
and an importer agree on the layout. Opaque pointers make the pointee annotation irrelevant —
only the reserved footprint matters. Result: `@vec = global [3 x i64]`, `vec[3]` reads 30.

**Decision gate (2026-07-13).** Empirical probe found records/enums/subranges cross cleanly
but arrays/sets under-allocate through the generic path — violating the L9c assumption that
`bir_type` "just works" for composite globals. Chosen: **fix the global sizing** (complete for
value composites) over shipping only record/enum/subrange or deferring. `global_storage_type`
is generic Tier-A core infrastructure (LA2), benefiting any future unit-based language.

**Files changed:** `languages/pascalli/sem/src/module_resolution_pass.cpp` (var arm →
`materialize_type_spec` + `is_unit_var_storable`; new gate helper),
`src/compiler/lowering/ops/lower_ops.cpp` (new `global_storage_type` + three use sites).
**Regenerated:** no (hand-written core/sem source). **Tests:** new `uses_shared_var`.
**Validated:** `run_sem.py` (both modes, no existing PASCALLI golden regressed),
`run_compile.py` (BUCHAR, both modes — the core `lower_ops.cpp` change does not regress
BUCHAR, which uses its own `lower_module_program`), `check_regen_idempotence.py` (dev==stable,
no churn), dev **and** stable release builds. **Remaining risk:** ARC-owning (`String`) unit
vars stay diagnosed by design (their cross-unit init/release lifecycle — the PASCALLI analogue
of BUCHAR's 5-1b ARC globals — is deferred); no other composite unit-var shape remains gated.
