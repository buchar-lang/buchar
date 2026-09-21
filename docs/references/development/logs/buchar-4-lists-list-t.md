<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-5-4 — Lists `list[T]`

**Commit:** (pending, 2026-07-08)

**Summary:**

Implemented `list[T]` as a **growable 1-D collection** — the container role
orthogonal to the shape-typed `array`/`dynarray` family: doubling-growth
capacity, Python-style mutation API, ARC-managed heap pointer, POD/scalar
elements. Distinct from `array[T, n…]` (fixed value tensor) and
`dynarray[T, d…]` (resizable N-D field); composes by nesting
(`list[array[float, 3, 3]]` = growable collection of fixed tensors).

**Operation set (agreed with the developer):** `.len`, `.capacity`,
`.append(x)`, `.insert(i, x)`, `.pop()`, `.pop(i)`, `.remove(x)`,
`.extend(other)`, `.reverse()`, `.clear()`, and `lst[i]` (bounds-checked
load/store).

**Design decisions (within the agreed scope).**

- **Construction** — both `list[T]()` / `list[T](e1, …, en)` constructor
  expressions (grammar/AST already provisioned `ListConstructorASTNode`) and
  declaration-driven `var l: list[T];` (empty). All produce an ARC list with
  refcount 1, balanced by scope-exit release.
- **Runtime model** — `BucharList { i8* data, i64 len, i64 cap, i64 elemSize }`
  (32 B, ARC-managed); `elemSize` stored (needed for byte offsets, as in
  `BucharDynArray`). Growth doubles from a minimum capacity of 4.
- **Element types** — POD/scalar only this phase. `list` of an ARC-owning
  element (`string`, `dynarray`, nested `list`) is a positioned SG1 error
  ("not yet supported"); per-element retain/release is deferred (same posture
  as the `dynarray` element-ARC and 5-6 record ARC-string guards).
- **Deferred** — `lst[i ..< j]` slicing (shares the deferred range-subscript
  machinery with 5-3) and list-to-list assignment (`b := a`; core ARC
  copy-on-assign still covers only `String`, as for `dynarray`).

**Implementation.**

- **Core foundation** (`sem/type.hpp`, `sem/helpers.cpp`,
  `lowering/ops/lower_ops.cpp`): `TypeKind::List`; `isArcOwning` += List;
  `bir_type` List → ARC opaque `i8*`; `ensure_slot` ARC null-init += List.
  Scope-exit release is automatic via `isArcOwning` (no new release code).
- **Grammar/AST** — already provisioned (`ListTypeASTNode`,
  `ListConstructorASTNode {ELEMENT_TYPE, ARGS}`); no change needed.
- **Sem** (`json_hooks.cpp` + `.hpp`, `buchar_sem.json`):
  `hook_buchar_resolve_list_type` (+ ARC-element guard),
  `hook_buchar_resolve_list_constructor` (initial-element type-check); List
  branches in the member-expr and subscript typing hooks (full method arity /
  element / index checking); two new rules in the existing `resolve_types`
  pass (no new pass → no control-panel pass-plan hand-sync).
- **Runtime** (`buchar_runtime.cpp`): `BucharList` struct + ARC
  descriptor/destructor/init/new + `buchar_list_{len,capacity,reserve,append,
  insert,pop_last,pop_at,remove,extend,reverse,clear,addr,oob}`; registered in
  `materializeBucharRuntime` (caller-before-callee order for the
  materialize-if-declared reserve/oob helpers).
- **Lowering** (`lower_ops.cpp` + `lower_ops.hpp`): `sem_to_bir` List → `i8*`;
  `value_decl` List branch (constructor initializer or default-empty alloc);
  `emit_list_default_alloc`; List branches in member + subscript lowering
  (`.pop` returns via an element temp; `lst[i]` exposes address + value);
  Tier C `buchar_lower_list_construct` for `ListConstructorASTNode`.
- **LA5 four-site** for `buchar_lower_list_construct`: `buchar_lower.json`
  (tierCOpcode + `ListConstructorASTNode` remapped off `buchar_lower_noop`),
  generated validator registry, dynamic-lowerer dispatch, emitter supplement,
  header decl. Regenerated + submitted.

**Tests** (`tests/buchar/sem/`): `t47_list_type` (rewritten from a
`compile_only` stub to an executable test — constructor, append, len/capacity,
index r/w, declaration-driven default), `t253_list_insert_remove`,
`t254_list_pop_reverse`, `t255_list_extend_clear`, `t256_list_ctor_args`,
`t257_list_float` (f64 elements), `t258_list_string_element_error`
(`expect_error` guard).

**Validated:** dev-release builds clean; full `run_compile.py` green (241
cases, dynamic == hardcoded for every list case); goldens hand-verified;
`check_regen_idempotence.py` idempotent + dev == stable (59 buchar files);
stable-release builds clean and passes the list suite.

**Remaining risk / follow-up:** ARC-element lists, `lst[i ..< j]` slicing, and
list-to-list assignment are deferred (guarded / not in the agreed op set). The
rank-1 flat-growth `buchar_dynarray_append`/`buchar_dynarray_resize` helpers
kept from the 5-3 first attempt are now fully superseded by `buchar_list_*`
and remain unreferenced (materialize-gated dead code; safe to remove later).
