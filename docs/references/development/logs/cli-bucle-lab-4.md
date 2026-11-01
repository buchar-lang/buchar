<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BUCLE-LAB-4 - `bulab` checks the tree contract and explains the grammar

**Commit:** `4a0116cf` (2026-11-01)

The fourth phase of the `CLI/BUCLE-LAB` campaign. Before it, `bulab` showed
the tree a grammar builds but could not say whether that tree was the one a
compiler expects, and the only LL(1) check was the parser refusing a `predict`
fork when a parse reached it. Now `--ast <schema.json>` checks the tree against
a language's AST JSON and names, for each mismatch, the source position and the
one grammar snippet that made it; and `bulab check --sets` prints every rule's
FIRST and FOLLOW sets and every fork of the grammar with its LL(1) conflicts.
Naming the snippet needed both parsers to announce each snippet before running
it, so the phase reached the generator, the provider interface and `bucle
parse`, and added a parity lane for it.

## Gates

Four gates, answered by the maintainer; their record is in `docs/visions.md`,
*A grammar is enough to see its tree*. DG-BUCLE-LAB-4-C and -D were opened by
the phase itself, when exact provenance proved to need a parser hook.

- **DG-BUCLE-LAB-4-A - the AST JSON through a documented subset.** `bulab`
  reads `batches[].nodes[].name` and each field's `name` and `kind`, and
  ignores the rest, so a shipped AST JSON is a schema unchanged.
- **DG-BUCLE-LAB-4-B - FIRST and FOLLOW at every fork.** FOLLOW is computed in
  core beside the shared FIRST solver; only `bulab` calls it, so `bucle`
  behaves as before. The maintainer's condition: had it changed `bucle.exe`,
  it would have had to reach both parsers through the generator.
- **DG-BUCLE-LAB-4-C - the parser names each snippet as it runs it.** A
  `SnippetSite` goes to an optional observer before every snippet, and
  `GenericNodeSet` reports `created` and `set` events, so each note names the
  one snippet responsible.
- **DG-BUCLE-LAB-4-D - both parsers announce, and a lane compares.** The
  maintainer required parity: the generator writes the sites, `bucle parse
  --trace-snippets` exposes them in both modes, and the frontend parity run and
  a sweep of every source compare them.

The acceptance case runs each shipped grammar under `bulab`. The shipped
grammars carry no `#lexer` lines - their lexers live in their manifests, which
`bulab` does not read - so the maintainer chose a test grammar with the lines
added and the shipped grammar left untouched. It is written as the manifest's
lines plus an `#include` of the shipped grammar rather than a copy of it, so it
cannot drift from what ships.

## What changed

| Piece | Where |
| --- | --- |
| `SnippetSite`, `SnippetObserver`, `grammar_file_leaf` | `include/bucle/compiler/frontend/syntax/snippet_site.hpp`, `src/compiler/frontend/syntax/snippet_site.cpp` |
| The dynamic parser announces each snippet (`setSnippetObserver`) | `include/bucle/compiler/frontend/parser/code_parser.hpp`, `src/compiler/frontend/parser/code_parser.cpp` |
| A site constant per snippet, a `site` column, `runSnippet` at all six execution points | `src/gen/emit_parser_rules.cpp`, `src/gen/emit_code_parser.cpp`, `src/gen/templates/parser/scaffold_class.tpl`, `scaffold_methods.tpl` |
| `Provider::parse_file_observed`, in the three adapters and the bootstrap template | `include/bucle/compiler/frontend/lang/provider.hpp`, `src/compiler/frontend/lang/provider.cpp`, `languages/*/interface/`, `src/gen/templates/init/provider_adapter*.tpl` |
| The regenerated and submitted parsers of BUCHAR, PASCALLI and BUBAS | `languages/*/parser/` |
| `bucle parse --trace-snippets <file>`, both modes | `src/tools/bucle/commands/parse_command.cpp`, `src/cli/cmd/parse_engine.cpp`, `include/bucle/cli/cmd/parse_engine.hpp` |
| `GenericNodeEvents`: `created` and `set` | `include/bucle/compiler/frontend/ast/ast_generic_node.hpp`, `src/compiler/frontend/ast/ast_generic_node.cpp` |
| `compute_follow_sets` | `include/bucle/compiler/frontend/syntax/predict_dispatch.hpp`, `src/compiler/frontend/syntax/predict_dispatch.cpp` |
| The schema reader, the provenance record, the tree and grammar checks | `src/tools/bulab/lab/ast_schema.*`, `schema_check.*` |
| The grammar report | `src/tools/bulab/lab/grammar_sets.*` |
| `check --ast`, `check --sets`, `parse --ast`; every snippet recorded with its rule | `src/tools/bulab/commands/check_command.cpp`, `parse_command.cpp`, `src/tools/bulab/lab/grammar_session.*` |
| The trace compared in every frontend parity run | `tests/harness/bucle_harness/languages/frontend.py` |
| The sweep over every case source | `tests/harness/check_snippet_trace_parity.py` |

**A snippet's site is the grammar element it follows**, as `TNode::origin`
records it: rule, file leaf, line and column. A bracket's closing snippet is
placed at its `[`. The generated parser announces a snippet even when it holds
only `LOG` instructions, which the generator strips, because the dynamic parser
runs those snippets too; `runSnippet` takes a null code pointer for them.

**A generic node is keyed by address**, and a node built in an abandoned
alternative may be freed and its address reused. `created` therefore resets
what `bulab` knew about that address, and every later `set` follows it.

**A fork is every node of the grammar graph with an alternative** that is not
itself another node's alternative: a choice between a rule's alternatives, and
the way into, around or out of a bracket. A branch that can be empty begins
with FOLLOW of its rule, which is how the report shows the dangling `else`.

## Coverage

Eleven `bulab` cases are new:

- `ast_buchar`, `ast_pascalli`, `ast_bubas` - the acceptance: each shipped
  grammar, through its test grammar, parses a small program of its language,
  and the tree keeps the shipped AST JSON with exit 0.
- `ast_calc_ok` - a schema the calculator's tree keeps; field names in any case.
- `ast_calc_mismatch` - all four mismatches, each with its note; the same
  mismatch reported once per snippet, and the `<expr>` and `<term>` snippets
  told apart.
- `ast_check_static` - `check --ast` from the grammar alone.
- `ast_schema_invalid`, `ast_needs_tree` - a refused schema (3) and a grammar
  that builds no tree (2).
- `sets_calc`, `sets_ll1_conflict`, `sets_dangling_else` - an LL(1) grammar, a
  FIRST conflict, and a conflict only FOLLOW shows.

Beyond the cases, the prototype schema check found no mismatch between any
shipped grammar and its AST JSON over every compile source that parses under
`bulab`: 1,773 BUCHAR, 195 PASCALLI and 89 BUBAS sources.

## Files changed

- Core: `snippet_site.hpp`/`.cpp` (new), `code_parser.hpp`/`.cpp`,
  `predict_dispatch.hpp`/`.cpp`, `ast_generic_node.hpp`/`.cpp`,
  `provider.hpp`/`.cpp`; `CMakeLists.txt`.
- Generator: `emit_parser_rules.cpp`, `emit_code_parser.cpp`,
  `templates/parser/scaffold_class.tpl`, `scaffold_methods.tpl`,
  `templates/init/provider_adapter.tpl`, `provider_adapter_header.tpl`.
- Languages: `languages/{buchar,pascalli,bubas}/interface/` adapters;
  `languages/*/parser/` regenerated and submitted.
- CLI: `bucle parse` - `parse_command.cpp`, `parse_engine.cpp`/`.hpp`.
- `bulab`: `check_command.cpp`, `parse_command.cpp`, `grammar_session.*`;
  new `ast_schema.*`, `schema_check.*`, `grammar_sets.*`.
- Tests: `tests/bulab/cases/` - eleven new cases; `tests/harness/
  bucle_harness/languages/frontend.py`; new
  `tests/harness/check_snippet_trace_parity.py`; `tests/harness/README.md`.
- Docs: `docs/cli/bulab.md`, `docs/cli/parse.md`,
  `docs/howto/learn_grammars_with_bulab.md`,
  `docs/references/development/engineering_constraints.md`,
  `python_tooling_reference.md`, `python_tooling_at_situations.md`.
- `docs/visions.md` - DG-BUCLE-LAB-4-A..D.
- `docs/references/phases/cli-bucle-lab.md`, `docs/todo.md` - the phase closed;
  one defect queued.

## Generated files regenerated

- `out/generated/` for BUCHAR, PASCALLI and BUBAS, by the Stable `bucle gen`
  after the generator change; then submitted with `bucle submit --what all`,
  which moved the parser products only (30 files).
- The goldens of the eleven new `bulab` cases, through `run_bulab.py
  --write-missing`; no existing golden moved.

## Validated

- Stable and Dev built, before and after the submit, with no warning in any
  log. `bulab.exe` is 2,853,888 bytes in both trees, 137,728 more than after
  LAB-3; `bucle.exe` is 98,626,560.
- `test.py idempotence`: OK for BUCHAR, PASCALLI and BUBAS (Dev).
- `test.py run <lang> frontend --strategy parity`, with the trace compared:
  BUCHAR 201, PASCALLI 80, BUBAS 30 passed (Dev).
- `test.py run <lang> compile --strategy parity`: BUCHAR 1,812, PASCALLI 272,
  BUBAS 147 passed, none failed (Dev).
- `check_snippet_trace_parity.py`, on Dev and on Stable: every source the
  same in both modes - BUCHAR 2,016 sources and 295,010 snippet runs, PASCALLI
  354 and 25,137, BUBAS 180 and 10,422.
- Frontend parity on Stable as well: BUCHAR 201, PASCALLI 80, BUBAS 30.
- `run_bulab.py`: 38 of 38 on Dev and on Stable. `check_starters.py`: 5 of 5;
  `check_bgsyn_extension.py`: 31 of 31; both on Dev and on Stable.
- `validate_agent_docs.py`, `check_doc_closure.py` and
  `check_shipped_commands.py` over 244 shipped pages, `scan_doc_constructs.py`,
  `check_license_headers.py`, `git diff --check`.
- The harness self-tests: 72 of 73. The failure,
  `test_executable_uses_output_directory_with_staged_fixtures`, fails the same
  on an export of `integration` and is queued.

## Remaining risk

- **The `#lexer` lines of the acceptance grammars repeat the manifests by
  hand.** Nothing compares them; a change to a manifest's
  `generator.lexer.spec` must update `tests/bulab/cases/ast_<lang>/grammar.bgsyn`.
- **A field violation is placed at its node's token**, not at the token the
  parser stood on when the snippet set the field; for an operator node created
  after its operands that is often the following token, as LAB-1 recorded.
- **The schema checks no scalar's `type`** and no required field, by
  DG-BUCLE-LAB-4-A.
- **`analyze_predict_fork` still ignores FOLLOW**: a `predict` fork with an
  empty branch whose FOLLOW meets another branch is accepted as LL(1) and
  dispatches greedily. Changing that changes both parsers and was outside the
  gate's answer.
- **One defect was found and queued with its code to be assigned**: a harness
  self-test still expects the BUCHAR compile to inherit its working directory.
