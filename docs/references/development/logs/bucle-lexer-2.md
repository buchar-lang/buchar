<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/LEXER-2 - one rule for a byte-order mark after the file's start

**Commit:** `8cd7ead8` (2026-11-02)

Found by `BUCLE/LEXER-1`. `SourceStack` strips a UTF-8 byte-order mark from a
file's first physical line, but `LexerEngine::skipTrivia` and `nextSymbol`
also ate `EF BB BF` at column 1 of every line, while the same bytes mid-line
were refused. `1 +` followed by `<U+FEFF>2` on the next line parsed, with `2`
at column 4; `1 + <U+FEFF>2` on one line did not.

## Outcome

The two line-start eaters are gone. A mark at the start of the file is still
dropped by `SourceStack` - one strip per loaded file and per in-memory text,
so an included file keeps its own - and U+FEFF anywhere after it is an
ordinary `Unexpected character` at its own position, at a line's start as
mid-line. The engine is shared by the generated and the interpreting lexer
and by every language, so the rule holds in every mode.

No gate opened: no tracked lexer input carries `EF BB BF` after its first
byte (the three tracked files that do are JavaScript and Python), so no
source or golden relied on the eater.

## What changed

- `src/compiler/frontend/lexer/lexer_engine.cpp`: the column-1 checks in
  `skipTrivia` and `nextSymbol` removed.
- Tests: `bulab` case `bom_line_start_error` - a mark at the start of line 10
  is refused at `10:1` with exit 4.
- `docs/todo.md`: the entry removed.

## Validation

- Stable built, the three languages generated with it, Dev built - both
  without warnings. `test.py idempotence --build dev`: BUCHAR, PASCALLI and
  BUBAS match the Stable tree.
- A probe through `bulab parse` on Dev: a mark at the file's start parses as
  before; at the start of line 2 and mid-line, both are refused with the same
  `Unexpected character` at the mark (`2:1` and `1:5`).
- `run_bulab.py`: 40 cases on Dev and on Stable. `check_starters.py --build
  dev`: 5 starters. `check_bgsyn_extension.py --build dev`: 31 checks,
  including its file-start byte-order-mark extent.
- The six language suites under `--strategy parity --build dev`: BUCHAR compile
  1812, BUCHAR frontend 201, PASCALLI compile 272, PASCALLI frontend 80, BUBAS
  compile 147, BUBAS frontend 30 - all passing, no golden changed.
- `check_license_headers.py`, `validate_agent_docs.py` and `git diff --check`
  pass.

## Remaining risk

- A third-party source that carries a byte-order mark at the start of a later
  line - two files concatenated with their marks kept, for instance - is now
  refused where it lexed before.
- The new case was recorded with the fix in place; the behaviour before it is
  the measurement `BUCLE/LEXER-1` queued, not a re-run here.
