<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-38 - Align the grammar how-to with the grammar parser

**Commit:** `31022b51` (2026-11-02)

The grammar how-to used parenthesised alternatives inside repetition groups,
which `SyntaxParser` does not accept, and called `&` a string placeholder.
The revision follows the existing arithmetic starter: each operator level
repeats a subrule whose whole rule bodies select the operator. No parser,
grammar-language contract, or generator behavior changes.

## Files changed

- `docs/howto/write_a_language_grammar.md`: replace bracketed alternatives and
  unary grouping with accepted rule syntax; explain quoted terminals, rule-body
  choices, and the `@` string / `&` character distinction in both placeholder
  lists. Left-factor the skeleton's assignment/call prefix. Use empty action
  insertion points so the syntax examples run without an unfinished AST stack,
  link the complete arithmetic starter, and explain whitespace before a
  terminating dot after a number. Describe where left-associative construction
  belongs in the tail rules.
- `docs/todo.md`: assign `UPDATE-38` and remove its queue entry on completion.
- `docs/references/development/logs/docs-update-38.md`: this completion record.

## Generated files regenerated

- `out/docs/phase_index.md`, with `python tests/docs/generate_phase_index.py`.
  The index is untracked. No language products require regeneration.

## Validated

- `cmake --preset llvm-mingw-release-stable`: passed.
- `cmake --build --preset build-llvm-mingw-release-stable --target bulab`:
  passed; built the grammar workbench and its dependencies in this worktree.
- Extracted all eight `bnf` fences from the revised page and ran `bulab check`
  with that Stable executable: passed. Fragment checks supplied a `<start>`
  rule and minimal definitions for referenced nonterminals absent from the
  fragment; the skeleton was checked unchanged.
- Parsed the skeleton and precedence examples with assignments, empty and
  nonempty calls, statement lists, all four binary operators, repeated unary
  minus, identifiers, and parentheses. Confirmed malformed expressions are
  refused. A separate `$ # @ &` probe accepted identifier/number/string/char
  order and refused swapped string/char literals: 12 accepted and 6 rejected
  sources returned their expected statuses.
- Ran the existing `calc_tree_text`, `lexer_directives`, and `syntax_check_only`
  golden cases through `tests/bulab/run_bulab.py`'s `run_case` helper, explicitly
  using the newly built Stable `bulab`: all three passed. The helper was used
  directly because the standard harness locator requires a sibling `bucle`
  executable, which this worktree's targeted workbench build does not produce.
- Initial smoke probes failed in three places: `x=1.` consumed the dot as part
  of its number; `x=1 .` reached an empty AST stack with the old partial actions;
  and `f() .` selected the assignment branch after consuming its identifier.
  The documentation now explains the number boundary, uses consistently empty
  construction slots, and factors the identifier prefix. The final probes pass.
- `python tests/docs/validate_agent_docs.py`: passed.
- `git diff --check`: passed.

## Remaining risk

No unresolved risk or deviation from the phase objective. The revised examples
teach syntax and construction sites; the linked starter supplies complete AST
construction. Language compiler builds and parity suites were not run because
this phase changes documentation only.
