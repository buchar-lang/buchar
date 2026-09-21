<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11D - Mutable foreach element aliases (`for ref x`)

**Commit:** `b0a83ef8` (2026-07-17)

Gave the `ref` flag (parsed by 5-17B) its semantics: `for ref x in coll` binds a
mutable alias to the original element slot, so the body can update the source
storage in place. Completes the foreach surface (5-17A/B/C, 5-11E, 5-11D).

- The lowering already binds the element slot to the element *address*
  (`C.slots[varSym] = elemAddr`) and `isMutable` gates every mutation (plain
  assign + field-write in core `impl_lower_assign`, string `insert`/`delete` in
  sem), so the phase is a **sem-only** change: `hook_buchar_set_for_var_int_type`
  now keeps the element mutable when `MUTABILITY == "ref"` and the request is
  valid — no lowering change; mutation writes through automatically.
- Rejection diagnostics (SG1, set on the symbol as mutable to avoid a cascade,
  blocked by the diagnostic before lowering): `for ref` over a `string`/`string[N]`
  (byte values, not writable slots), over `set` keys (hash invariants), over an
  immutable receiver (`let` collection / traced via
  `buchar_foreach_source_symbol` through member/subscript chains), or a
  non-addressable element.
- Structural-mutation guard (`hook_buchar_check_foreach_structural_mutation`):
  rejects `coll.append/insert/remove/pop/clear/resize/add(...)` on the iterated
  collection anywhere in the loop's WHERE or BODY (recursive subtree scan),
  applied to every collection foreach — element mutation stays allowed, only
  structural changes that could invalidate iteration are blocked.
- Rebinding `x = ref y` is naturally rejected by the assignment type check
  (`x` is a value alias, not a `ref[T]` binding).
- Tests: `t361_foreach_ref_mutate` (scalar array, record-field, and
  string-element mutation under `where`, dynamic==hardcoded) + `t362`–`t365`
  (reject string, set, immutable receiver, and structural mutation).

**Generated files regenerated:** yes — `bucle gen` + `submit --what all` (sem
`passes.cpp` picks up the structural-mutation hook step). `json_hooks.cpp/.hpp`
are canonical.

**Validated:** dev + stable release builds clean (no warnings); full BUCHAR
compile parity harness — 343/343 OK (dynamic==hardcoded); hand-run confirms
`for ref` mutates scalar array elements, record fields, and string elements in
original storage, and that the guard rejects `l.append` / `d.resize` inside the
loop (incl. nested `if`).

**Remaining risk:** the structural guard is name-based (the fixed mutating-method
set) and matches the receiver symbol identity — an alias to the same collection
under a different symbol would not be caught. Acceptable for this phase; revisit
if aliasing analysis is added.
