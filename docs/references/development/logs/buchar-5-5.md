<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-5 - Sets `set[T]` (ARC open-addressing hash set)

**Commit:** `ce3d64fe` (2026-07-12)

BUCHAR's `set[T]` — a full hashable set of arbitrary element type — implemented as an
ARC-managed open-addressing hash table. The two things that made this clean: (1) bifurcating
at the `TypeKind` level from PASCALLI's value bitset, so ARC classification, BIR layout, and
structural equality each switch on a distinct kind with no language-aware context flag; and
(2) one op-dispatch key witness per type that does *both* hash and equality over the same
leaf flattening, so `contains` agrees with the `==` operator by construction. Dynamic==hardcoded
parity holds throughout (P6); PASCALLI value-sets are untouched; regen idempotent + dev==stable
(59 buchar files). Tests t305–t314 + t46.

**Bifurcation — `TypeKind::HashSet`.** `set[T]` and PASCALLI's `set of ordinal` share no
representation, ARC model, or runtime, but both originally used `TypeKind::Set`. Overloading one
kind forced `isArcOwning` to be language-aware (PASCALLI would `arc_release` its stack bitset →
corruption). Split BUCHAR's set into `TypeKind::HashSet` (ARC opaque `ptr-i8`, `params[0]` =
element), leaving PASCALLI on `Set` (bitset, `ptr-i64`, `lowBound`/`highBound` word array). Core
`isArcOwning` / `arcLeavesAllString` / `areTypesStructurallyEquivalent` / `bir_type` gained a
`HashSet` arm; BUCHAR `sem_to_bir` maps it to `ptr-i8`. (See memory
`project-hashset-vs-set-bifurcation`.)

**S-1 — runtime (`buchar_set_*`).** AoS open-addressing table
(`BucharSet{ buckets; count; used; cap; elemSize; elemDesc; keyWitness }`), power-of-two capacity
(probe index `hash & (cap-1)`), 0.75 load factor, linear probing, tombstone deletion, and a
per-slot cached hash (slot = `{ i8 state; pad; i64 hash; inline key }`). AoS chosen over SoA on
DG-5-F grounds (correctness-first; locality/GEP pass deferred to BUCHAR-6; the set is an opaque
`i8*` at BIR level, so AoS→SoA is a zero-parity-impact runtime swap later). FNV-1a leaf hashers
(`buchar_hash_bytes`, `buchar_string_hash`). Grow-only (shrink-on-remove deferred).

**S-2 / S-2b — key witness (Option 1, delegation).** Core Tier-B
`impl_ensure_set_key_witness` emits (emit-once, at BIR level like the ARC element witness, so
parity holds by construction) `__set_key_witness_<T>(i64 op, i8* a, i8* b) -> i64`: op 0 folds an
FNV accumulator over the type's leaves; op 1 chains per-leaf comparisons to a shared fail block.
`collect_key_leaves` flattens the type once and both ops consume it, so equality and hash cannot
drift. Leaves: `Integer` (inline i64), `String` (`buchar_string_hash`/`_eq`), and
`Record`/`Tuple`/`StaticArray` of those (S-2); `List`/`DynArray` leaves (S-2b) recurse via new
Tier-C `buchar_{list,dynarray}_{hash,eq}_with(ptr, elemWitness)` runtime helpers that iterate and
`call_indirect` the element type's own witness.

**S-3 — sem.** `HashSet` type/constructor/method hooks in `json_hooks.cpp`
(`ensureSetType`; `hook_buchar_resolve_set_type` / `_set_constructor`; `.len`/`.add`/`.remove`/
`.contains`/`.clear` method resolution), wired into `buchar_sem.json` and the hand-written dynamic
hook registrar. `buchar_set_key_unsupported_reason` rejects `float` (IEEE equality is not
reflexive, so no consistent hash) and any `set`-transitive key (nested-set) as positioned SG1
diagnostics — mirroring the lowering witness's `set_key_type_supported`, so sem rejects exactly
what lowering cannot emit. t46 repurposed to the float-key SG1 test.

**S-4 — lowering.** Tier-C `buchar_lower_set_construct` op via the LA5 four-site rule
(`tierCOpcodes` legalization + node map in `buchar_lower.json`, `dynamic_lowerer.cpp` dispatch,
`emit_lower_package.cpp` emitter supplement, op impl + hpp). `buchar_set_new(elemSize, elemDesc,
keyWitness)` at construction; the member-expr `HashSet` branch lowers the methods (`.contains`
i64→i1); declaration default-construct + constructor-init both wired. The key witness is a BIR
function (valid `fn_addr`); the ARC `elemDesc` for string/dynarray/list keys is installed via
runtime markers (`buchar_set_mark_*`), never `fn_addr` (a runtime-only fn would insert a
wrong-signature stub → miscompile). Two bugs surfaced only by running it: a PHI-dominance error
(initial masked index emitted at the loop header, not the predecessor) in the four probe/rehash
loops, and the `fn_addr`-of-runtime-witness segfault above.

**S-5 — ARC set-leaf closeout.** `buchar_set_clone` (deep copy = fresh set + re-add each live
key, so `add`'s copy-in deep-clones ARC keys); a `set` element witness (`buchar_elem_witness_set`
→ `buchar_set_clone`) with `buchar_{list,dynarray}_mark_set` markers and `elem_arc_kind`
`HashSet → 4`; `setCloneFn` threaded through the core aggregate walk /
`impl_ensure_aggregate_elem_witness` for a `set` leaf inside a tuple/aggregate; and a `HashSet`
case in `copyin_arc_decl_value` for borrowed-source value-copy. Closes the last DYNARRAYVALUEINIT
ARC residual (set element / leaf / value-copy).

**S-6 — tests + closeout.** t305–t314: add/contains, remove, rehash (growth survival),
string/tuple/record/list keys, value-copy deep clone, set-as-list-element deep clone, and the
nested-set SG1 error; t46 is the float-key SG1 error. Full `run_compile.py` dynamic==hardcoded
green (297 cases); stable submission (59 files) + `check_regen_idempotence.py` (idempotent +
dev==stable).

**Decisions.** DG-5-B (AoS open-addressing + per-slot cached hash + structural key witness;
set-eq **is** `==`); Option 1 (collection-leaf delegation); staged S-2/S-2b; float keys excluded;
nested-set (`set[set[T]]`) deferred; `HashSet` bifurcation (Option A).

**Known follow-ups (not blockers).** A bracket literal passed *directly* as a collection-key
arg (`s.add([1,2,3])` for `set[list[int]]`) isn't declared-type-propagated to `list[int]` (no
ArrayLiteral self-typing) → use named vars (t310 does); a sem hook could type the arg.
`Boolean`/`Char`/`Byte` scalar key leaves are the trivial deferred gap (need a `size_of_ty`
byte-hash path). Shrink-on-remove deferred; BUCHAR-6 may swap the runtime AoS→SoA.
