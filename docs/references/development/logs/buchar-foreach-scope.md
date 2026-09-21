<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-5/foreach-scope — Loop-local foreach variables (scope leak fix)

**Commit:** (pending, 2026-07-17)

Fixed a scope leak where foreach loop variables (the element and `at` indices)
were declared in the loop's **enclosing** scope instead of its own block scope
(`for_block_scope` already exists but was unused for these declarations). A later
loop without `at i` could resolve `i` from an earlier loop, then read its
released stack slot at runtime → segfault (repro: `experimento_mortale/main16.bu`).

- `declare_for_var` (element) now declares into
  `{kind: fact, table: owningScope, node: currentNode}` — the loop's own block
  scope — instead of `enclosingScope`. Both pipeline paths already support this
  operand (`own_scope(sem, &node)` in the hardcoded emitter).
- `hook_buchar_declare_for_indices` (indices) declares into
  `owningScope[ForASTNode]` instead of `s.enclosingScope`.
- Result: every for-loop variable (element + indices, collection and
  integer-range) is loop-local. Using one after/outside its loop is now a
  compile error, not a segfault. No existing test relied on post-loop leakage.
- Test: `t366_foreach_index_out_of_scope_error`.

**Generated files regenerated:** yes — `bucle gen` + `submit --what all` (sem
`passes.cpp` picks up the element declare-scope change).

**Validated:** dev + stable builds clean; full harness 344/344 OK
(dynamic==hardcoded); `main16.bu` line 15 now errors at compile time; the valid
`at i` loops still run and mutate correctly.

**Remaining risk / follow-up:** the out-of-scope loop variable was initially
caught only when a downstream check rejected it (e.g. subscript-index-must-be-int),
because BUCHAR did not report undeclared identifiers in general. That broader gap
is now closed — see *BUCHAR/undeclared-identifiers* above; a bare `print(i)`
outside the loop now reports `unknown identifier 'i'`.
