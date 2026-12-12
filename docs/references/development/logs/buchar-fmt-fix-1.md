<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/FMT-FIX-1 - a comment never splits an expression

**Commit:** `9d3da1a9` (2026-11-03)

Found by `PASCALLI/FMT-FIX-3`: `buchar fmt` printed `@simplify(a * `, then a
trailing comment of the previous line on its own, then the rest of the
expression, in 15 corpus sources.

## Outcome

A comment stands on its own line directly above the statement after it, and
no expression is split by one, in every language. The `@` operator written as
a statement places its comments as every other statement does, so a file's
leading comments no longer drift below its first `@log` or `@text`.

## Decisions

- **DG-FMT-FIX-1-A, the package and a guarantee in `FmtContext`**
  (`docs/visions.md`). The cause was confirmed: the `@` statement placed no
  comments, so a call inside it did, and `emit_comments_before` broke the line
  wherever that call stood. Calls and member access place comments because
  each also stands as a statement, so the same splice reached a call on any
  continuation line of a multi-line expression. `SymbolicASTNode` now places
  its comments, and `emit_comments_before` places nothing mid-line, leaving
  them for the next hook that opens a line.

## What changed

- `src/fmt/fmt_context.cpp`, `include/bucle/fmt/fmt_context.hpp`:
  `emit_comments_before` returns at once when the line is open.
- `languages/buchar/fmt/buchar_fmt.json`: `SymbolicASTNode` opens with
  `emit_comments_before`.
- Regenerated all three languages with the Stable `bucle.exe` and submitted
  BUCHAR: of the indexed products, only `buchar_formatter.cpp` changed.
- R8 of `fmt_system_reference.md` states the mid-line rule.
- New fmt case `expression_comments.bu`: trailing comments after `@`
  statements, a leading comment before one, an `@` statement inside a body,
  and comments before a call, an argument and a member access on continuation
  lines. No existing golden changed.

## Validation

- Corpus formatted before and after the change, all three languages: 57
  BUCHAR outputs changed, each a source with an `@` statement and each only by
  comments moving, with every comment kept; no PASCALLI or BUBAS output moved.
  The 15 known sources were the ones leaving trailing whitespace; the other 42
  placed a comment after a `(`, or left leading comments below the first `@`
  statement. No formatted line ends in whitespace.
- The new case fails under the pre-change formatter and formats to itself.
- Stable built, generated, submitted, Dev and Stable built; no warnings.
- `run_fmt.py` under Dev and Stable: BUCHAR 18, PASCALLI 12, BUBAS 6, all
  passing.
- `check_fmt_roundtrip.py --build dev` and `--build stable`: BUCHAR 2,201,
  PASCALLI 378, BUBAS 142 round-trip, none failed.
- Dev and Stable format the whole corpus to identical bytes.
- `test.py idempotence --build dev`: BUCHAR, PASCALLI and BUBAS idempotent.

## Remaining risk

- The BUCHAR, PASCALLI and BUBAS language suites were not run: no compile path
  reads the formatter, and the only submitted product that moved is
  `buchar_formatter.cpp`.
- Blank lines between top-level BUCHAR items are still not kept; that is
  existing layout, not this defect.
