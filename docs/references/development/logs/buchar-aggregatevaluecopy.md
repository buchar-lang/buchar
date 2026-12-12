<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/AGGREGATEVALUECOPY - static-array copy-by-value + fixed-string list elements

**Commit:** `adbaa4e8` (2026-07-09)

**Summary:**

Closed the two aggregate-materialisation gaps LISTCONSISTENCYFIX surfaced (records
and tuples already worked; this brings static arrays and fixed strings to parity).
Both were confirmed by probe before the fix and are covered by new tests.

**Phase A — whole static-array copy-by-value.** `var b: array[T,n] = a`, the
statement `b = a`, and `var popped: array[T,n] = rows.pop()` were all broken:
`bir_type(StaticArray)` decays to a pointer, so `impl_copy_aggregate` declined it
and the fallback stored a pointer as a scalar into `slot[0]` (garbage; the rest of
the buffer uninitialised).

- **BUCHAR var-decl** (`impl_buchar_lower_value_decl`, language-local): before the
  array-literal flatten path, a non-literal RHS resolving to a StaticArray now
  bulk-copies its inline `[total x elem]` buffer from the source address
  (`C.addr` else `C.val`; a static-array value *is* its base address, and
  pop/subscript expose it) via `sem_to_bir_inline` sizing + `memcpy`.
- **Statement assignment** (core `impl_lower_assign`, Tier A — BUCHAR
  `AssignmentASTNode` → `lower_assign`): a StaticArray store now bulk-copies the
  inline buffer from the resolved source address (`C.addr` → source symbol slot →
  `C.val`) before the declining `impl_copy_aggregate`/scalar-store fallback. Fires
  only when a source address is resolvable, so an array-literal / unresolved
  source falls through to existing behavior. Generic — Pascal-style value-copy
  semantics; **PASCALLI `run_sem.py` unaffected** (no PASCALLI fixture does
  whole-array assignment; its arrays are not `TypeKind::StaticArray`).
- Grouped static-array decls (`impl_buchar_lower_grouped_value_decl`) **also
  fixed** (folded in): `var a, b: array[T,n] = …` allocated a pointer-sized slot
  per name and printed garbage (a silent SG1-style leak — ill-formed lowering
  reached execution with no diagnostic). The function now has a StaticArray branch
  mirroring the single-decl path: `alloca_array_const` for the inline buffer, then
  init per paired initializer — an array literal via the shared
  `store_static_array_literal` helper (forward-declared into the named namespace
  so the grouped function, which precedes the definition, can call it), a
  whole-array rvalue via the `sem_to_bir_inline` + `memcpy` copy. Test
  `t280_grouped_static_array_decl` (literal + identifier-copy forms, independence).

**Phase B — fixed strings as list elements.** `list[string[N]]` append/insert/ctor
stored a fixed string with a plain `store_ty` (as if an SSA struct) → garbage even
for append+read. The element copy into the inline slot is now fixed-string-aware:
`elemArgToPtr` (append/insert/remove) and the `list[T](…)` ctor loop call
`impl_initialize_fixed_string` (checked copy: literal / fixed-string / ARC source)
into the inline temp. pop/subscript already expose the element address, so
`var s: string[N] = lst.pop()` and `lst[i]` materialise through the existing
FixedString branch in `impl_buchar_lower_value_decl` once the stored bytes are
valid (verified, not re-plumbed).

**Discipline:** implementation-only in existing op bodies — no new op, no
`lower.json`/runtime change, no regeneration; both pipelines share the bodies, so
parity holds by construction (P6).

**Tests** (`tests/buchar/sem/`): `t277_static_array_value_copy` (decl + statement
copy, both independent of the source), `t278_list_array_pop_materialize`
(`var popped = rows.pop()` reads the whole element; remaining intact),
`t279_list_fixed_string_element` (append/len/index-read/pop-materialise). Full
BUCHAR `run_compile.py` green (dynamic == hardcoded) and PASCALLI `run_sem.py`
green (core change).
