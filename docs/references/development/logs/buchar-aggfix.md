<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/AGGFIX - inline static-array elements in dynarray and record fields

**Commit:** `32d1e2b2` (2026-07-08)

**Summary:**

Fixed runtime corruption and a false type error when a collection element or a
record field is an inline aggregate embedding a fixed-size static array
(`dynarray[array[int, n], …]`, `dynarray[Record-with-array, …]`,
`Record { array[int, n] }`). Root cause: a `StaticArray`'s **value** representation
decays to a pointer, but when embedded **by value** (a dynarray element buffer, a
record field) it must be laid out inline as `[N x elem]`. Element size and access
used the decayed pointer, so element stride/addressing and the aggregate `memcpy`
length were wrong (`sizeof` disagreed 8 vs 16 bytes between the two sem→BIR
mappings → half-record copies → silent corruption).

**Implementation.**

- **Dual mapping reconciled:** both `sem_to_bir(Record)`
  (`languages/buchar/lowering/src/lower_ops.cpp`) and core `bir_type(Record)`
  (`src/compiler/lowering/ops/lower_ops.cpp`) build fields through new
  `sem_to_bir_inline` / `bir_type_inline` helpers (a `StaticArray` field →
  `typeArray(elem, total)`), so struct size/offsets and `impl_copy_aggregate`'s
  `memcpy` length agree. New predicate `is_inline_aggregate_elem`
  (StaticArray/Record/Tuple/FixedString) gates address-vs-load exposure.
- **dynarray:** element size taken from the inline storage type
  (`emit_dynarray_default_alloc`); the subscript branch exposes the element
  **address** for inline-aggregate elements instead of a pointer load.
- **sem** (`languages/buchar/sem/src/json_hooks.cpp`): `record.field[i]` — which
  the parser folds into one `MemberExprASTNode` with `bracket_kind="[]"` +
  `BRACKET_ARGS`, not a `Subscript(MemberExpr)` — now reduces to the field's
  **element** type via `buchar_subscript_elem_type`.
- **record member-expr lowering:** the `bracket_kind=="[]"` case GEPs into the
  inline static-array field (row-major flat offset from `BRACKET_ARGS`); field
  exposure generalised to `is_inline_aggregate_elem`.
- **record construct:** static-array fields initialise from an array literal via
  the new `store_static_array_literal` helper (both the default-value and named/
  positional-argument paths).

**Tests** (`tests/buchar/sem/`): `t259`/`t260` (dynarray/list record member
assign), `t261` (dynarray static-array element assign — fixed a segfault),
`t262` (list static-array element assign), `t263`/`t264` (dynarray/list record
array-member assign — fixed a false "cannot initialize" type error and wrong
output). All dynamic == hardcoded.

**Validated:** full BUCHAR compile harness (both modes), pascalli/bubas
`run_sem.py`, regen-idempotence + dev/stable equivalence — all green. Only
hand-written sem hooks / lowering C++ changed (no regeneration).

**Follow-ups recorded** (`docs/todo.md`): tuple inline layout (now done —
BUCHAR/TUPLEFIX above) and the `list` element-storage inconsistency
(BUCHAR/LISTCONSISTENCYFIX).
