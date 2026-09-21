<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/3 - `dynarray` resizable N-D field (core)

**Commit:** `f7535011` (2026-05-20)

**Summary:**

Implemented `dynarray` as a **resizable rectangular N-D field** — the
runtime-variable-extent counterpart of the fixed-extent `array[T, n1…nn]`, which
it deliberately mirrors. `dynarray` is *not* a collection type; the container
roles are orthogonal and compose by nesting: `array[T, d…]` = fixed-shape value
tensor; `list[T]` (5-4) = growable 1-D collection where append/amortized growth
live (`list[array[…]]` = a growable collection of fixed-shape tensors, the Julia
`Vector{SArray}` / Eigen `std::vector<Matrix>` idiom); `dynarray[T, d…]` =
resizable N-D field for adaptive grids / resizable volumes.

**Design note.** A first implementation (same day) wrongly introduced a rank-1
special path (`dynarray[T]` shorthand, rank-1-only `.append`/`.resize`/`.clear`)
and list-style `.len`/`.capacity`. That was corrected via decision gates to the
final design below; the rank-1 flat-growth runtime helpers it produced were kept
in `buchar_runtime.cpp` (unreferenced, materialize-gated) for reuse by `list[T]`.

**Final design.**

- **Type** `dynarray[T, d1, …, dn]` — `n` compile-time dimension literals (mirrors
  `array`); rank `n` fixed; sizes-in-type are the *initial* runtime-mutable shape.
  Bare `dynarray[T]` (no dims) is an SG1 error, like bare `array[T]`.
- **Construction** mirrors `array`: declaration-driven default-zero heap alloc
  (no call-style constructor). The `dynarray[T, shape](src)` conversion/retyping
  form is reserved for a later phase (needs `list[T]`).
- **Runtime shape op** `.resize(p1, …, pn)` — exactly `n` args (= rank);
  per dimension `i`, `pi < di` truncates that slice, `pi > di` zero-fills it
  (positional overlap preserved by multi-index; NOT flatten-refill).
- **Inspection API mirrors `array`**: `.rank` (compile-time) and `.dimensions(i)`
  (current runtime extent of axis `i`); multi-index subscript (index count = rank).
  `.len`/`.capacity` are intentionally absent (they are `list[T]` concepts).
- Type compatibility by (element type, rank).

**Implementation (fix-forward over the first attempt).**

- **Core foundation** (`sem/type.hpp`, `sem/helpers.*`, `lowering/ops/lower_ops.cpp`):
  `TypeKind::DynArray`/`View` + `dynArrayRank`; `isArcOwning` predicate (String +
  DynArray; excludes non-owning View); BIR mapping (`DynArray`→ARC opaque `i8*`,
  `View`→`{T* data, i64 len}`); ARC-slot null-init; scope-exit release generalised
  from `==String` to `isArcOwning`.
- **Grammar** (`buchar_types.bgsyn`, `buchar_expressions.bgsyn`): `dynarray[T, d…]`
  dims-in-type (parallels `<array_size_opt>`); no call-constructor.
- **AST** (`buchar_ast.json`): `DynArrayTypeASTNode {ELEMENT_TYPE, DIMS}`.
- **Sem** (`json_hooks.cpp` + `.hpp`, `buchar_sem.json`): resolve type from DIMS
  (rank = count, initial extents stored in `arrayDims`); bare-dims SG1 error;
  `.resize` arity=rank rule; `.rank`/`.dimensions(i)` inspection (mirrors the
  static-array member hook). Rules live in the existing `resolve_types` pass (no
  new pass → no control-panel hand-sync).
- **Lowering** (`lower_ops.cpp`): declaration-driven default-zero allocation in
  the value-decl lowering (`new` + `set_extent` per declared dim + `commit`);
  multi-index subscript via `addr1-4`; `.resize` packs the `n` new extents into a
  temp `[n x i64]` and calls `buchar_dynarray_resize_nd`. Also fixed `is_expr_node`
  to route `MemberExpr`/`Subscript` statement-position expressions.
- **Runtime/ARC** (`buchar_runtime.cpp`): `BucharDynArray { data, shape, rank, cap,
  elemSize }` ARC type (descriptor + destructor freeing data+shape, mirroring the
  string ARC type); helpers `new`/`set_extent`/`commit`/`dimension`/`addr1-4`/`oob`
  and `resize_nd` (general-rank positional truncate/zero-fill via a mixed-radix
  strided copy over the overlap box).

**Tests (all dynamic == hardcoded):** `t244_dynarray_basic`, `t245_dynarray_resize`,
`t246_dynarray_bare_error`, `t247_dynarray_arc`, `t248_bare_array_dynamic_error`,
`t249_dynarray_2d`, `t250_dynarray_3d`, `t251_dynarray_resize_arity_error`,
`t252_dynarray_nd_arc`. Retired-`array[T]` stubs `t34`/`t44`/`t45` migrated to
`dynarray`; `t51` de-stubbed; 6 keyword-drift goldens regenerated for the new
`dynarray` keyword.

**Validated:** dev-release build clean; full `run_compile.py` green; regenerated +
submitted (idempotent, dev==stable); rank-1..3 declaration/index/`.rank`/
`.dimensions(i)`/per-dim `.resize` and the bare-`dynarray[T]` + `.resize`-arity
SG1 errors verified in both pipelines.

**Deferred within 5-3:** `view[T]` slicing (`data[i..<j]`), the
`dynarray[T,shape](src)` retyping form (needs `list[T]`), array-literal init of a
dynarray, element-ARC for aggregate/string elements, stable-preset build.
