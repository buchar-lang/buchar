<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/2-2 - two refusals near `using` that do not say what is refused

**Commit:** `48b17b85` (2026-10-09)

A `def` written inside a `using` block failed as *Unexpected token. Expected
<stmt>, got '::'*, at the block's closer rather than at the `def`. It now
fails at the function's name with *a 'def' cannot be declared inside a 'using'
block; declare 'twice' at the top level*, and a `def` in any other block names
that block. A module global with no static storage was refused with a phase
code in its text, *(5-11 supports ...)*, and a list of storable types that had
fallen behind the code; it now lists what a module global holds.

The third refusal the entry named, the *borrowed view/ref descriptor* one, is
unchanged: no `def` can sit inside `using`, so it is unreachable for a
quantity, and it stays right for a view (`t528`).

## The mechanism

The grammar never parsed a `def` below the top level, so a `def` ended the
statement list it appeared in. Inside `using`, the parser then abandoned the
block, parsed the `def` and the statements after it as top-level code, and
failed only at the orphaned `::`. The grammar language has no directive that
attaches a message to a failure, so no grammar edit alone could say what was
wrong.

## The decision

DG-2-2-A, recorded in `docs/languages/buchar/design_visions_and_plans.md`: the
grammar parses a `def` in every statement list and the block-integrity pass
refuses it. A `def` admitted only inside `using`, and a new refusal directive
in the grammar language, were rejected there. Nested functions stay out; the
record lists what admitting them would take.

## The fix

- `<def_decl>` is an alternative of `<block_stmt>`. `def` starts no expression
  or simple statement, so the `predict` FIRST sets stay disjoint, and no
  terminal is added.
- `BlockIntegrityPass` counts `StmtItemASTNode` ancestors - a statement list is
  that chain, the top level a `SequenceItemASTNode` chain - and refuses a
  `def` below one, naming the innermost enclosing block and pointing at the
  name. It skips the refused `def`'s body. The pass is first in both modes'
  plans and fails the pipeline, so no scope, symbol or lowering rule ever sees
  a nested `def`.
- `GlobalValueLowerer::lower_value` drops `5-11 supports` and lists every kind
  `storage_class` admits: scalar, string, fixed-string, list, set, `assoc`,
  `dynarray`, sparse array or matrix, resource, static array, tuple, record and
  `variant`.

A forgotten `::` before the next `def` now nests that `def`, so the parse
fails at the end of the file instead of at the `def` (probe `p5`). No existing
golden changed for it.

## Files changed

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` - `<def_decl>` in
  `<block_stmt>`.
- `languages/buchar/parser/` - the submitted parser regenerated from it
  (`buchar_parser.hpp`, `rules/buchar_statements.cpp`,
  `rules/buchar_declarations.cpp`, the last a reordering of the `def_decl`
  rule's code).
- `languages/buchar/sem/src/block_integrity_pass.cpp` and its header - the
  refusal.
- `languages/buchar/lowering/src/lower_ops.cpp` - the storage message.
- `tests/buchar/cases/compile/t1200_def_inside_using/` - new, expected-error,
  with the guide region `def_in_using`.
- `tests/buchar/cases/compile/t1201_def_inside_def/` - new, expected-error,
  with the guide region `def_in_def`.
- `tests/buchar/cases/compile/t1202_def_inside_nested_blocks/` - new,
  expected-error: `using` inside a `def` body, `if`, `for`, a `match` arm and
  `while`, each reported.
- `tests/buchar/cases/compile/t1203_module_def_inside_using/` - new,
  expected-error: a module compiled directly.
- `t522` `expected.error.txt` - the storage message, message line only.
- `docs/languages/buchar/authoring/buchar_ai_guide_master.md` and the rendered
  `overview/buchar_ai_guide.md` - the two new snippets.
- `docs/languages/buchar/design_visions_and_plans.md` - DG-2-2-A.
- `docs/todo.md` - `2-2` removed; `BUCLE/UNIT-FAIL-1` recorded.

## Validated

- Generated products regenerated for all three languages before the first Dev
  build; BUCHAR's submitted to the Stable tree. Dev and Stable built.
- `test.py run buchar compile --strategy parity`: 1285/1285 on Dev and on
  Stable.
- `test.py run buchar frontend --strategy parity`: 201/201 on Dev and on
  Stable.
- `test.py idempotence --language buchar --build dev`: 66 indexed files match
  the Stable tree.
- The 89 tracked `.bu` files outside `tests/` - examples, benchmarks and
  standard library - compile on Dev except `editors/buchar/fixtures/lexical.bu`,
  a highlighting fixture that parses and fails in semantics, untouched here.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`, `git diff
  --check`: clean.

## Remaining risk

- `t1203` was first written as an imported module and could not pass parity:
  when an imported unit fails in its own passes, the importer still writes
  `main.obj` and prints that per-mode path into the golden. Recorded as
  `BUCLE/UNIT-FAIL-1`; the case compiles the module directly instead.
- The forgotten-`::` location change above is a deliberate cost of DG-2-2-A,
  pinned by no case.
- The entry's reproductions `local/playground/buchar/1-50/probes/p3`, `p4` were
  in no worktree; the phase used its own under
  `local/playground/buchar/2-2/`.
