<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/DYNARRAYVALUEINIT-B5 - assignment-path ARC value semantics + list content-equality

**Commit:** `daac76be` (2026-07-10)

The final completing phase of the DYNARRAYVALUEINIT line: closes every remaining
assignment-path ARC leak/alias and the B4 follow-ups, so ARC value semantics is now
identical at *declaration* and *assignment* sites across all ARC-owning types. Grounded
by empirical probes (`local/playground/buchar/b4_probe/`) which confirmed each concrete
gap and that `var b = a` list decl, `var s = l[0]` string decl, and `b = a` string assign
already worked. All within existing op *signatures* — extra runtime fn names ride the
already-threaded `collectionCloneFns` JSON map (read identically by the dynamic
interpreter and the hardcoded emitter), so parity holds by construction (P6); no new op,
no 3-site addition.

**B5-1 — list standalone assignment (value copy).** `b = a` for a `list` aliased the
source and leaked the overwritten target (probe `3,3`, want `2,3`). Added a `List` branch
to core `impl_lower_assign` mirroring the `DynArray` branch (clone-if-borrowed
`buchar_list_clone` / move-if-owned, release old, store), and relaxed
`impl_dynarray_value_from_init`'s guard to accept `List` (a `list` is an ARC-pointer
collection with identical borrowed→clone / owned→move semantics; the dynarray-shaped
default-alloc/literal paths return `kNoValue` for a `list`, so only the clone/move path is
exercised). Also fixes single-slot `list` field/element release-old. Test t292.

**B5-2 — aggregate reassignment release-old.** A `Record`/`Tuple` owning ARC leaves, when
reassigned, copied-in the new leaves but never released the destination's old ones →
leak. Widened the existing arc-owning static-array assign branch to `Record`/`Tuple`
(guarded by `transitivelyOwnsArc` and the `src != dst` self-assignment check): `Destroy`
old leaves via the per-type witness (else the string-only inline walk) before the memcpy,
then `Copyin`. The `C.val` source fallback stays StaticArray-only (a Record/Tuple `C.val`
may hold a non-address scalar). Test t293.

**B5-3 — `list.remove` string content match (B4.1; DG-B5-1 = a).** `l.remove("x")` matched
by object identity — a `string` element slot holds an ARC `i8*`, and the generic
byte-compare `buchar_list_remove` compared the two pointers. Added a Tier-C runtime
`buchar_list_remove_str` (content compare via `buchar_string_eq`; it materialises
`buchar_string_eq` itself since the collection pass runs after the string helpers) and the
`remove` lowering selects it when the element type is `String`; POD elements keep the
byte-compare path. (No `in`/membership operator exists, so B4.1 reduced to `remove`.)
Test t294.

**B5-4 — value-decl string retain (B4.2, regression lock only).** Already implemented in
B3b-DGM (`copyin_arc_decl_value` retains a borrowed `string` at decl); locked with test
t295 (`var s = l[0]`; overwrite the slot; `s` stays valid).

**B5-5 — array-literal standalone assignment (B4.3).** `c = [1,2,3]` silently no-op'd (the
assign branch had only the clone fn). Threaded the dynarray init helpers
(`dynarray_new`/`set_extent`/`commit`/`flat_addr`) as extra `collectionCloneFns` map keys,
built a full `DynArrayRuntimeFns` in the branch, and relaxed the `rhsV == kNoValue` guard
for a DynArray LHS with an array-literal RHS (the literal has no scalar value). Test t296.

**Validated:** BUCHAR compile parity harness green (dynamic == hardcoded, 279 cases incl.
t292–t296); PASCALLI `run_sem` OK (core `impl_lower_assign`/`impl_dynarray_value_from_init`
changes are guarded/PASCALLI-inert); `check_regen_idempotence` OK (dev/stable equivalence
across all languages); dev + stable release presets build clean. Regenerated + submitted
the BUCHAR lowering package (JSON map keys). **Deferred (unchanged):** `set` element/field/
leaf → 5-5 `set[T]`.
