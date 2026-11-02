<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/PARSER-1 - `Undefined symbol` at the first reference

**Commit:** `fb387061` (2026-11-02)

Found by `CLI/BUCLE-LAB-3`. The grammar parser's undefined-nonterminal check
runs after the last rule and reported at the parser's current position, so
`Undefined symbol` named the grammar's final `;` wherever the reference stood.
`bucle gen`, `bucle parse` and `bulab` share the parser, and VS Code's Problems
panel showed the error on the wrong line.

## Outcome

The diagnostic names the first reference to the undefined rule, underlined
with its `<` and `>`, in the file that holds it - an included module's
reference is reported in that module. A rule first met as a reference takes
the reference's site as its `origin` until its definition records its own, so
a defined rule's origin is unchanged. `<start>` is the one rule that can be
undefined with no reference; it keeps the old position, since there is no
site to name.

No gate opened: the check, its message and exit code are unchanged; only the
position moved.

## What changed

- `src/compiler/frontend/syntax/syntax_parser.cpp`: `FactorNode` records the
  first reference on a rule that has no origin yet; the undefined check
  reports at that origin through `reportErrorAt`.
- Tests: `bulab` case `grammar_error` moves from `11:31` to `11:23`; new case
  `grammar_error_first_reference` - a rule used on lines 12 and 14 of a 15-line
  grammar is refused at `12:11`. `tests/editors/check_bgsyn_extension.js`
  expects column 23.
- `docs/todo.md`: the entry removed.

## Validation

- Stable built, the three languages generated with it, Dev built - both
  without warnings.
- A probe through `bulab parse` on Dev: a reference mid-file is reported at its
  own line, one inside an included module at the module's file and line, and
  an unreferenced undefined `<start>` at the last token as before.
- `run_bulab.py`: 41 cases on Dev and on Stable. `check_starters.py --build
  dev`: 5 starters. `check_bgsyn_extension.py --build dev`: 31 checks.
- `test.py idempotence --build dev`: BUCHAR, PASCALLI and BUBAS match.
- The six language suites under `--strategy parity --build dev`: BUCHAR compile
  1812, BUCHAR frontend 201, PASCALLI compile 272, PASCALLI frontend 80, BUBAS
  compile 147, BUBAS frontend 30 - all passing, no language golden changed.
- `check_license_headers.py`, `validate_agent_docs.py` and `git diff --check`
  pass.

## Remaining risk

- An include chain is not printed above the diagnostic: `reportErrorAt` names
  the module's own file and position, as the source parser's `ErrorAt` does.
