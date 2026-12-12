<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-12B/ARC-RESIDUALS - close the two Slice B ARC follow-ups

**Commit:** `c6c444c0` (2026-07-24)

Closes the two orthogonal ARC residuals carried by the 5-12B `own` slices. Both are
BUCHAR-only (no core change, no `.ll` goldens — the BUCHAR harness is stdout-only).

**Part A — register each ARC type once globally (registry slot dedup).** The shared
ARC registry (B0-A) is process-wide, but each module still *registered* its types
independently, so a type consumed one 64-slot table entry per module that used it.
BUCHAR's per-type id caches (`kBucharStringTypeId` / `kBucharListTypeId` /
`kBucharSetTypeId` / `kBucharDynArrayTypeId`,
`languages/buchar/lowering/src/buchar_runtime.cpp`) are now `linkonce_odr` + COMDAT
(via a `makeSharedTypeIdCache` helper), like the registry itself: the linker folds
them to one cache per type, so the first module to construct a type registers it and
every other module's `<type>_init` sees the non-zero cached tid and skips. Each ARC
type now consumes exactly one registry slot regardless of module count, so the
fixed-64 table is permanently ample (≤ ~4 distinct BUCHAR ARC types) — the overflow
concern is resolved by construction. PASCALLI's caches (2 types) are left as-is,
keeping its `.ll` goldens untouched.

**Part B — hand back an owned copy for a borrowed value returned by identity
(latent UAF).** `impl_buchar_lower_return`
(`languages/buchar/lowering/src/lower_ops.cpp`) already moved a bare-identifier
owned-local/`own`-param return and copied a *direct*-ARC borrowed sub-object. Two
borrowed cases fell through with no copy → the caller received a value the
scope-exit release then freed or aliased, a use-after-free / double-free: (1) a
borrowed **aggregate** sub-object (`return r`/`r.field` where the returned
Record/Tuple/StaticArray owns ARC leaves — `isArcOwning` is false, so the direct-ARC
retain was skipped), and (2) a **borrow/ref parameter returned by identity**
(classified as owned-fresh because `resolvedSymbol` is a `Parameter`). The return
classifier now treats a sub-object, a module-global var, or any non-moved
variable/parameter identifier as *borrowed* and hands the caller an
independently-owned copy via `owned_copy_of_return`: a top-level collection retains a
`string` / deep-clones a `list`/`set`/`dynarray` (reusing Slice C's
`clone_own_collection`); an ARC-leaf aggregate deep-copies its leaves in place
through a temp via the per-type witness (op 0). Owned rvalues (call/literal/
constructor) and moved locals are untouched.

- **Files changed:** `languages/buchar/lowering/src/buchar_runtime.cpp` (Part A —
  `makeSharedTypeIdCache` + the four tid caches); `languages/buchar/lowering/src/
  lower_ops.cpp` (Part B — `owned_copy_of_return` + the return classifier).
- **Generated files regenerated:** none — BUCHAR-only handwritten runtime/lowering;
  no core change, no `bucle gen`/`submit`, no `.ll` goldens (BUCHAR harness is
  stdout-only; PASCALLI/BUBAS untouched).
- **Validated:** full BUCHAR compile harness **398/398** dynamic == hardcoded on
  both dev and stable presets — new t416 (return a borrow `string` param and a
  borrow record param; caller's args intact, no double-free) and t417 (return a
  borrowed sub-object `list`; deep-clone independence). Part A verified in IR
  (`kBucharListTypeId = linkonce_odr … comdat`) with the multi-module tests
  t316/t320/t322 staying green. PASCALLI sem + BUBAS compile green.
- **Remaining risk:** the 5-12B `own` feature and its ARC residuals are now closed.
  PASCALLI's per-type caches are still per-module (a non-issue at 2 types); applying
  the same dedup there is a trivial future change if ever warranted.
