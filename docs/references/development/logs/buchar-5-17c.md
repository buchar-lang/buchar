<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-17C - Foreach `where <bool-expr>` filtering + `.select` retirement

**Commit:** `bbc017ad` (2026-07-17)

Gave the `where` clause (parsed by 5-17B) its semantics and lowering, and retired
the exploratory `.select(predicate)` surface. Loop-level filtering is now
`where` only. **Both the element and every `at` index (5-11E) are usable in the
predicate**, evaluated once per candidate element.

- Sem — timing: `resolve_types` now defers `ForASTNode.WHERE` (alongside `BODY`)
  so the predicate is typed only after the element and `at` indices are typed.
- Sem — check: new hook `hook_buchar_check_where_bool` (post-resolve
  `fixup_recursive_call_types` pass) requires the predicate to type as `bool`,
  emitting a source-located SG1 diagnostic otherwise.
- Sem — forward-refs: the `ForASTNode` walk (added in 5-11E) already visits
  `WHERE` after stamping the element + index `declOrder`, so predicate references
  resolve cleanly.
- Lowering: `impl_buchar_lower_for_in` evaluates `WHERE` in the per-element block
  after the element and index coordinates are bound, branching a false predicate
  straight to the loop step before the body.
- Retired `.select`: removed the `memberName == "select"` sem branch,
  `buchar_validate_select_predicate`, and `buchar_arg_values`; removed the
  lowering `buchar_emit_select_predicate` and its now-orphaned helpers
  (`buchar_lower_node_type`, `buchar_element_value_for_call`,
  `buchar_function_pointer_for_node`); reverted the core `context.hpp` lean by
  deleting `IterationKind::SelectedCollection` and `IterationInfo::predicateExpr`.
- Tests: migrated `t350_foreach_select` → `t350_foreach_where`; deleted the
  untracked `.select` debris (`t352`, `t353`); added `t359_foreach_where_indexed`
  (element + 1-D/2-D indices in the predicate) and `t360_foreach_where_nonbool_error`.

**Generated files regenerated:** yes — `bucle gen` + `submit --what all` (sem
`passes.cpp` picks up the `WHERE` defer + the new `foreach_where_bool_check`
rule). `context.hpp`, `json_hooks.cpp/.hpp`, and `lower_ops.cpp` are canonical.

**Validated:** dev + stable release builds clean (no warnings); full BUCHAR
compile parity harness — 338/338 OK (dynamic==hardcoded); hand-run confirms
`where` filters correctly using the element alone, element + index
(`(v > 8) and (i % 2 == 0)`), and both 2-D indices (`i == j` → diagonal).

**Remaining risk:** compound comparisons in `where` need parentheses
(`(a > 1) and (b < 2)`) because BUCHAR comparison binds looser than `and`/`or` —
a pre-existing expression-grammar property shared with `if`/`while`, not specific
to `where`. Mutable iteration (`for ref x`) remains 5-11D.
