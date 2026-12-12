<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/TUPLEFIX - inline aggregate tuple elements

**Commit:** `f9a6fe6d` (2026-07-08)

**Summary:**

Closed the tuple half of the inline-aggregate layout trap (the follow-up
BUCHAR/AGGFIX left open). A `Tuple` embedding an inline aggregate (a record, a
fixed static array) was laid out with the **pointer-decayed** element type in both
sem→BIR mappings, so the tuple struct was mis-sized (an inline aggregate occupied
8 bytes instead of its full inline width) and a **trailing** element read/wrote
wrong bytes once such a tuple was exercised. Same trap the record fix resolved;
tuples were previously left out for lack of a test. This is a Tier-A layout fix —
no new op, no `lower.json` change, no regeneration.

**Implementation.**

- **Dual mapping reconciled** (both changed *together* to stay byte-identical):
  `sem_to_bir(Tuple)` (`languages/buchar/lowering/src/lower_ops.cpp`) and core
  `bir_type(Tuple)` (`src/compiler/lowering/ops/lower_ops.cpp`) now build element
  types via the `sem_to_bir_inline` / `bir_type_inline` helpers, so a
  `StaticArray` element is laid out inline as `[n x elem]` (mirrors the Record
  case).
- **Construction** (`impl_buchar_lower_tuple_literal`): inline-aggregate elements
  are stored into the field's inline storage — `impl_copy_aggregate` from the
  element's address for record/tuple elements, `store_static_array_literal` for a
  static-array-from-array-literal element, `impl_initialize_fixed_string` for a
  fixed-string element — instead of a type-mismatched scalar `store_ty`. Added a
  forward declaration of `store_static_array_literal` in the named namespace (the
  tuple-literal function precedes the definition; the anonymous-namespace copy was
  an ambiguous-overload trap avoided).
- **Unpack / element access** (`impl_buchar_lower_tuple_unpack`): an
  inline-aggregate element is `memcpy`-copied from the tuple field into the
  target's inline slot (`is_inline_aggregate_elem` + `sem_to_bir_inline` sizing),
  not read with a pointer-sized `load` that would take only the first word of an
  `[n x elem]` slot.

**Tests** (`tests/buchar/sem/`): `t265_tuple_record_array_element` (local
`tuple[int, Row, int]`, `Row` embedding `array[int, 2]`, **middle** position →
stresses the struct offset of the trailing `int`) and
`t266_tuple_record_array_return` (a `tuple[Row, int]` returned from a function).

**Validated:** both tests dynamic == hardcoded (P6); full BUCHAR compile harness
(249, 0 fail, both modes); pascalli/bubas `run_sem.py` (core `bir_type` change is
cross-language); `check_regen_idempotence.py` (idempotent + dev/stable equivalence,
no regeneration required — only hand-written lowering C++ changed).

**Remaining risk / follow-up (a sem-typing gap, NOT a layout bug — staged as
BUCHAR/TUPLELITERALTYPING in `todo.md`).** A **bare** array literal directly as a
tuple element (`(1, [10, 20], 99)`) is still mis-handled:
`hook_buchar_resolve_tuple_literal_type` types a tuple literal structurally with no
expected-type propagation, so `[10, 20]` never becomes `array[int, 2]`, the
literal's own struct `{i64,i64,i64}` disagrees with the declared
`{i64,[2 x i64],i64}`, and a type-mismatched copy corrupts the value (observed
`1,0,99,0`). Records dodge this via constructor field-type matching; a positional
tuple element has no field to match against. The lowering side is already in place;
closing it needs bidirectional (expected-type) sem typing plus an aggregate copy
for a `StaticArray` source (core `bir_type(StaticArray)` is a pointer, so
`impl_copy_aggregate` currently declines it). Supported form until then: wrap the
array in a record element.
