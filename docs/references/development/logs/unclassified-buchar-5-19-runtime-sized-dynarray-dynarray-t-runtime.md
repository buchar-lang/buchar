<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR 5-19 — runtime-sized `dynarray` (`dynarray[T, <runtime-expr>]`)

**Commit:** (pending, 2026-07-14)

A `dynarray` extent may now be any **runtime** integer expression, not just a compile-time
constant — `var n=4; var data: dynarray[int, n]`, `dynarray[header, rows, cols]` with mutable
`var`s, grown/shrunk by `.resize(...)`, ARC-owning record elements. The full
`experimento_mortale/main15.bu` compiles and runs byte-identically in both pipelines
(1-D fill/read, `.resize` grow, 2-D record-with-`string` build, shrink freeing the removed
cells). Tests t339–t345.

**Type model (DG-5-P resolved: rank-only compat, no identity refactor).**
`dynarray[T, n1…nN] ≅ dynarray[T, m1…mM]` ⟺ `N==M` (rank only) — extents are runtime state,
never type identity; static `array` keeps full extent equality. Implemented as **one branch**
in `buchar_types_compatible` comparing `elemTy + dynArrayRank` and stopping before the
extent-bearing `name` compare. Existing interning/name kept; a per-axis runtime extent is
marked in `arrayDims` with a negative sentinel (`kDynExtentRuntime`, rendered `*` in the type
name).

**Changes (all hand-written source; no JSON/op change ⇒ no regen).**
- `languages/buchar/sem/src/json_hooks.cpp`: (1) `hook_buchar_resolve_dynarray_type` accepts a
  runtime integer dimension (folds it when constant; a non-integer expression is SG1
  `dynarray dimension must be an integer expression`); (2) rank-only `DynArray` branch in
  `buchar_types_compatible`; (3) `kDynExtentRuntime` sentinel + `*` in `ensureDynArrayType`'s
  name.
- `src/compiler/lowering/ops/lower_ops.cpp` + `include/…/lower_ops.hpp` (core, Tier B):
  `impl_dynarray_default_alloc` and `impl_dynarray_value_from_init` gain a defaulted
  `const std::vector<ValueId>* runtimeExtents` that overrides `const_i64(arrayDims[i])` at the
  `new → set_extent → commit` sequence (a negative sentinel with no override clamps to 0 —
  defensive, for the untested module-global edge).
- `languages/buchar/lowering/src/lower_ops.cpp`: `construct_dynarray_value` /
  `lower_dynarray_decl_init` take the declaration's type-spec node; when the dynarray type has
  any runtime axis they lower each `DIMS` expression to an i64 and pass the extent vector. The
  two local-decl call sites pass the type node; the module-global deferred path keeps `nullptr`
  (compile-time extents only — a runtime-extent module global is a noted follow-up).

**Subscript stride was already runtime.** Roadmap step 4 turned out to be a no-op: the DynArray
subscript path routes through `buchar_dynarray_addrK`, which computes the row-major stride from
the runtime header `shape` — so a resized/runtime-sized array indexes correctly with no change.
The compile-time `arrayDims` stride in `lower_ops.cpp` is `StaticArray`-gated (correct).

**Resize data migration was already correct.** `buchar_dynarray_resize_nd` already does the
general N-D fresh-buffer reindex (per-axis `min()` overlap box, old/new strides, odometer copy,
ARC-retain survivors + release dropped), O(old+new), recompacting to the new stride — so
mixed shrink/expand and ARC-element freeing were verified, not built (t341 mixed `2×4→3×2`,
t342 record shrink).

**Validated.** dev build; `run_compile.py` **328 OK / 0 FAIL** (incl. t339–t345, both
pipelines, and main15); `check_regen_idempotence.py` OK (all three langs + dev==stable);
`run_sem.py` (PASCALLI parity) OK — confirms the shared core lowering change is regression-free.

**Known limitation (unchanged, separate).** A compound *expression* extent
(`dynarray[int, n + 1]`) still does not **parse** — the grammar's `<array_size_opt>` accepts
only a single primary; main15 uses only bare identifiers/literals. A runtime-extent *module
global* is not yet supported (deferred-init path lacks the type node) — clamps to empty rather
than miscompiling; noted for follow-up.
