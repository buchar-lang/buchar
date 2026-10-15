<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-7 - a tuple value without parentheses

**Commit:** `cd85a793` (2026-10-15)

`low, high = high, low;` now swaps, as `low, high = (high, low);` did. It was
refused as `Expected ';', got ','` at the top level and `Expected '::', got ','`
inside a block, while `return a, b;` had always built a tuple from the same
spelling. Found by `DOCS/WEB-12` and `BUCLE/SYNERR-6`.

## Decisions

The entry left three gates open; the maintainer resolved them as follows.

- **DG-SYNERR-7-A - accept the bare tuple wherever a tuple is unpacked**, in
  the assignment and in the `var`/`let` tuple declarations, over a positioned
  grammar diagnostic, a semantic refusal naming the parentheses, or accepting
  only the assignment. Recorded in
  `docs/languages/buchar/design_visions_and_plans.md`.
- **DG-SYNERR-7-B - keep the outer rule at an equal-position tie.** No core
  change; recorded in `docs/visions.md`.
- **A keyword naming a parameter** (`def f(record: int)`) was split into
  `BUCLE/SYNERR-8`: it needs core to tell a modifier keyword from one that
  starts a statement, which is its own gate.

## What changed

Grammar only, in BUCHAR. `<return_tail>` already wrapped `e1, e2, ...` into a
`TupleLiteralASTNode`; it now also follows the value of the unpacking arm of
`<postfix_stmt_tail>` and both arms of `<tuple_decl_value_tail>`. The node is
the one the parenthesised form builds, so semantics and lowering see no new
shape: the whole value is read before any target is written, and an arity
mismatch is the same semantic error at the same caret (t1326). A single target
(`x = 1, 2;`) is still refused.

`<ident_led_stmt>`/`<ident_led_fork>` carry the same unpacking arm but no rule
references them, so they were left as they were.

## Cases

- `t1325_bare_tuple_assignment` - a swap inside a block, a three-way rotation
  at the top level, `var` and typed `let` tuple declarations, and a string and
  integer unpacked together.
- `t1326_bare_tuple_arity_mismatch` - three values for two targets.
- `ai285_tuple_without_parentheses` - the guide snippet, rendered into the
  BUCHAR AI guide's *Tuple return and unpacking* section.

## Generated files regenerated

`bucle gen` for BUCHAR, PASCALLI and BUBAS; `bucle submit --language buchar
--what all` promoted two changed products,
`languages/buchar/parser/src/rules/buchar_declarations.cpp` and
`buchar_statements.cpp`. `render_snippet_docs.py` re-rendered
`docs/languages/buchar/overview/buchar_ai_guide.md`.

## Validated

- Dev and Stable release presets build without warnings.
- `test.py run buchar <compile|frontend> --strategy parity`, on both trees:
  BUCHAR compile 1477, BUCHAR frontend 201 - every case passed, hardcoded and
  dynamic. The three new goldens were written through the parity-gated
  `test.py update`.
- `test.py idempotence --language buchar`, Dev and Stable: OK.
- `render_snippet_docs.py --check`, `validate_agent_docs.py`: OK;
  `git diff --check`: clean.
- PASCALLI and BUBAS suites were not run: neither grammar, the generator, nor
  any core parser source changed, and their regenerated products were not
  submitted because nothing in them moved.

## Remaining risk

- **Found, not fixed:** a typed tuple declaration does not widen an `int`
  element into a `float` slot - `var (u, v): tuple[int, float] = (6, 7);`
  prints `v` as `3.45846e-323`, with or without parentheses, on both trees.
  Queued as `BUCHAR/1-86`; t1325 uses a `float` literal in that slot.
- The change writes `buchar_declarations.bgsyn`, exclusion class **G**, which
  the gate table had listed as touching no class; G has no active member.
- *BUCHAR by Example* still writes `low, high = (high, low);`, which remains
  valid; not rewritten.
