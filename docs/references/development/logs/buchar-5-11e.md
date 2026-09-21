<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-11E - Indexed foreach bindings (`at i, j, k`)

**Commit:** `1b4a3535` (2026-07-17)

Gave the `at <idx-list>` clause (parsed by 5-17B) its semantics and lowering:
immutable `int` index bindings exposing the original element position. Scheduled
ahead of 5-17C so the upcoming `where` predicate can reference indices.

- Sem — collect_decls: new hook `hook_buchar_declare_for_indices` declares each
  index name as an immutable `int` in the loop scope (mirrors the element
  declaration in `declare_for_var`).
- Sem — resolve_types: new hook `hook_buchar_validate_for_indices` enforces the
  index count against the iterable rank (static-array `arrayDims.size()`,
  `dynArrayRank`, 1 for list/view/string/fixed-string), rejects set indexes and
  indexes over integer ranges, and rejects duplicate index/element names — all as
  source-located SG1 diagnostics before lowering.
- Sem — forward-ref: the `ForASTNode` arm of `check_forward_refs_walk` now stamps
  every index symbol's `declOrder` (and walks `WHERE`) alongside the element, so
  body/predicate references to an index are not misreported as "used before
  declaration".
- Lowering: new helper `buchar_bind_foreach_indices` binds coordinates from the
  flat iteration index before the body — rank 1 stores the flat index; rank > 1
  decomposes row-major using compile-time extents (static array) or runtime
  extents via `buchar_dynarray_dimension` (dynarray), matching the subscript
  stride convention. Emitted only when the loop has `at` bindings, so index-free
  loops stay byte-identical.
- Tests: `t354_foreach_indexed` (1-D/2-D array, list, string, 2-D dynarray,
  dynamic==hardcoded parity) plus error cases `t355`–`t358` (count mismatch,
  duplicate name, set index, range index).

**Generated files regenerated:** yes — `bucle gen --language buchar` +
`bucle submit --language buchar --what all` (sem `passes.cpp` picks up the two new
`hook_call` steps). `lower_ops.cpp` and `json_hooks.cpp` are canonical, not
generated.

**Validated:** dev release build; full BUCHAR compile parity harness — 340/340 OK
(dynamic==hardcoded), including the five new cases; hand-run of `t354` confirms
correct row-major 2-D and runtime-extent dynarray coordinates; stable release
build clean (canonical/submitted tree consistent).

**Remaining risk:** `where` does not yet consume indices — that is 5-17C, whose
element+index-in-`where` assurance this phase unblocks. `at` over an integer
range is rejected (the range value is the element; a separate position index
would require touching core `impl_lower_for_range`) — revisit only if needed.
