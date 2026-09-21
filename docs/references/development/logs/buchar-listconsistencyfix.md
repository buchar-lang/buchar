<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/LISTCONSISTENCYFIX — uniform inline-by-value `list` element storage

**Commit:** (pending, 2026-07-08)

**Summary:**

Made `list` element storage uniformly **inline by value**, matching `dynarray`
and records and closing a latent use-after-scope hazard. Previously element
storage was inconsistent by type: a record element was stored inline
(`elemSize = sizeof(struct)`) but a static-array element was stored **by
pointer** (`sem_to_bir(StaticArray)` decays to a pointer), so
`list[array[T,n]].append(a)` copied `a`'s *base pointer* — the list element
aliased the caller's stack variable and dangled once it left scope. t262 only
"passed" because `a`/`b` outlived the reads. `dynarray` already stored elements
inline; the list now matches.

**Decision gate resolved: inline-by-value** (over keep-by-reference), chosen by
the developer — it removes the dangling-alias hazard, gives the list clear
ownership of its element bytes (freed en masse with the list), and unifies the
layout with `dynarray`. The primary win is correctness/ownership, not leak count
(static-array elements are stack values, not heap objects); a secondary win is
cheaper memory management for POD/aggregate elements (one contiguous buffer, no
per-element indirection). Trade-off accepted: `append` now `memcpy`s the
aggregate bytes rather than copying an 8-byte pointer.

**Implementation (all in hand-written impl bodies in
`languages/buchar/lowering/src/lower_ops.cpp` — no new op, no `lower.json`
change, no runtime-signature change, no regeneration; both pipelines call the
same bodies, so parity holds by construction, P6). The `buchar_list_*` runtime
is byte-generic (memcpy of `elemSize`), so no runtime edit was needed.**

The fix is uniform across every element-touching op — half-migrating would turn
the dangling read into a stack overflow once `buchar_list_new` is sized inline:

- `emit_list_default_alloc` — element size via `sem_to_bir_inline` (a
  static-array element gets its `[n x T]` size, not a pointer size).
- List `append`/`insert`/`remove` (`elemArgToPtr`) and the `list[T](…)`
  constructor loop — allocate the element temp with the inline type and store
  the element by value: a static-array element bulk-copies its inline buffer via
  `memcpy` (done locally, because core `impl_copy_aggregate` deliberately
  declines `StaticArray` — its value type decays to a pointer — mirroring the
  tuple/dynarray inline path); record/tuple/fixed-string use
  `impl_copy_aggregate`; scalars SSA-store.
- List `pop` — inline-sized temp (a pointer-sized temp would overflow when the
  runtime copies `elemSize` inline bytes); an inline-aggregate element is
  returned by address, scalars load.
- List subscript (`lst[i]`) — an inline-aggregate element (static
  array/record/tuple/fixed string, via `is_inline_aggregate_elem`) exposes its
  slot **address** so a chained subscript/member access GEPs into it, matching
  the dynarray branch; scalars load by value.

**Tuple-unpack address consumption (found while writing the aggregate-element
read-back tests).** Exposing a tuple element by address (above) regressed
`x, y = lst[i]` / `px, py = lst.pop()`: `impl_buchar_lower_tuple_unpack` read
`C.val` as a struct *value*, so an address was misinterpreted. Fix: the unpack
now prefers the source's exposed `C.addr` (a subscript/pop/member of an inline
aggregate) and only materialises a temp from `C.val` when no address is present.
This makes a tuple element behave like a record element (address-exposed;
whole-value var-init still flows through `impl_copy_aggregate`), keeps
`is_inline_aggregate_elem` uniform, and also fixes the same latent
dynarray-of-tuple unpack case. Existing tuple tests (t37–t40, t265–t270)
unaffected.

**Semantics shift recorded in the goldens:** t262's element is now an
independent inline copy rather than an alias, but its printed output is unchanged
(every read/mutation goes through the list element) — an intent note was added
to `t262_list_static_array_element_assign/main.bu`.

**Tests** (`tests/buchar/sem/`): `t271_list_array_element_independent_copy`
proves independence — after `rows.append(a)`, mutating the source `a` does not
change the stored element (prints `1, 2, 99, 88`; the old pointer model would
have printed `99, 88, 99, 88`). A follow-up series verifies aggregate-element
read-back through the address-exposure path: `t272_list_record_pop` (pop returns
a record, fields read after removal, remaining element intact),
`t273_list_record_read_independent` (whole-record subscript read is an
independent copy), `t274_list_record_pop_at` (`pop(i)` + remaining order),
`t275_list_tuple_element_unpack` (tuple element destructured via both subscript
and pop), `t276_list_array_pop_index` (array element list: `pop()` shrink +
index read/mutate of remaining). Full `run_compile.py` green with dynamic ==
hardcoded on every case (t47, t253–t264, t271–t276 included).

**Follow-up gap — RESOLVED by BUCHAR/AGGREGATEVALUECOPY (above, same day).**
Materialising a *whole* static-array or fixed-string element out of a list into a
fresh variable (`var popped: array[int,2] = rows.pop()`, `var s: string[8] =
names.pop()`) did not copy correctly: static-array copy stored a decayed pointer,
and fixed-string list append used a plain `store_ty`. AGGREGATEVALUECOPY added the
inline-buffer copy for static arrays (BUCHAR var-decl + core assign) and the
checked fixed-string copy for list elements. Records and tuples already worked via
`impl_copy_aggregate` / the unpack fix above. The in-list operations
(store/mutate/index-read/independence) were correct throughout.
