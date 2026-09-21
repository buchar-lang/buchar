<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/TUPLELITERALTYPING - expected-type propagation into tuple literals

**Commit:** `ada70782` (2026-07-08)

**Summary:**

Closed the sem-typing gap BUCHAR/TUPLEFIX surfaced: a positional tuple literal
whose element was a *bare* aggregate literal was typed structurally, so its
self-type disagreed with the declared tuple type and a downstream struct copy
corrupted the value (`var t: tuple[int, array[int,2], int] = (1, [10, 20], 99)`
mis-lowered to `1, 0, 99, 0`). The tuple *layout/construction/unpack* was already
correct (TUPLEFIX, t265/t266); only the element's *type* was wrong. Fix threads
the declared element types into the literal at the parent node.

**DG-TLT-A resolved (b), not (a).** DG-TLT-A picked (a) — a general
`s.expectedType` channel — *conditioned on doability*. Verification showed the sem
engine has **no** expected-type channel (`SemOpState` = `{package, sem,
currentNode, enclosingScope}`) and `resolve_types` is a single **post-order** pass,
so a parent's declared type is unknown when a child literal resolves; (a) would
need a new Context side-table **plus a new pre-order seeding pass** with pass-plan
hand-sync in both pipelines. The todo's own tie-breaker ("(a) if a channel exists;
otherwise (b)") therefore selects (b): a narrow rewrite at the parent hooks, where
both the declared type and the resolved literal are already available — matching
the existing `hook_buchar_validate_static_array_decl` precedent. Confirmed with the
developer before coding.

**Implementation (all in hand-written hook/impl bodies — no new op, no
`sem.json`/`lower.json` change, no regeneration; both pipelines call the same
bodies, so parity holds by construction, P6).**

- **Sem** (`languages/buchar/sem/src/json_hooks.cpp`): new
  `buchar_propagate_tuple_literal_expected_type(s, expected, valueNode)` — when a
  declared `tuple[...]` type meets a tuple-literal value, it validates arity
  (DG-TLT-C, positioned SG1), validates each element against its declared type
  (bare `array` literal element → adopts the declared `StaticArray` type + leaf
  count/type check via the extracted `buchar_check_static_array_literal`; nested
  tuple literal → recurse; scalar/record/variable → ordinary compat check), then
  rewrites the literal's own resolved type to the declared tuple type so its
  `sem_to_bir` yields the matching struct layout. Returns `true` to signal it owns
  the check; the three call sites — `hook_buchar_propagate_name_type` (var/let
  init), `hook_buchar_validate_assignment_type` (assignment RHS),
  `hook_buchar_check_return_type` (return value) — skip their generic
  compatibility check when it does (avoids a redundant cascade while preserving
  element-level SG1 diagnostics). `hook_buchar_validate_static_array_decl`
  refactored to call the shared `buchar_check_static_array_literal` (byte-identical
  behavior; error still positioned at the decl).
- **Lowering** (`languages/buchar/lowering/src/lower_ops.cpp`,
  `impl_buchar_lower_tuple_literal`): sub-case 1 (bare array-literal element) now
  works unchanged via the existing `StaticArray` → `store_static_array_literal`
  branch once sem types the element. Sub-case 2 (static-array *variable* element,
  `(arr0, 30)`) added: a static-array lvalue element is bulk-copied from its base
  address into the inline tuple field via `sem_to_bir_inline` sizing + `memcpy`
  (mirrors the tuple-unpack inline path).
- **DG-TLT-B scoped locally, not in core `impl_copy_aggregate`.** DG-TLT-B chose
  "extend `impl_copy_aggregate` for an inline StaticArray source." Implementing
  that globally broke t262: the shared helper is relied on by the **pointer-based
  `list` element model** (a separate LISTCONSISTENCYFIX concern) and by other
  callers to *decline* `StaticArray` (whose value type decays to a pointer). To
  keep this phase self-contained and not pull LISTCONSISTENCYFIX forward, the
  inline StaticArray copy is done directly in the tuple lowering; core
  `impl_copy_aggregate` is unchanged.

**Tests** (`tests/buchar/sem/`): `t267_tuple_array_literal_element` (sub-case 1),
`t268_tuple_static_array_variable_element` (sub-case 2, asserts the appended
element is an independent copy — mutating the source after construction leaves the
tuple element unchanged), `t269_tuple_array_element_wrong_length_error` and
`t270_tuple_wrong_element_count_error` (DG-TLT-C SG1 negatives). Full
`run_compile.py` green (dynamic == hardcoded on every case),
`check_regen_idempotence.py` green (no gen drift; dev == stable), dev + stable
release builds clean.
