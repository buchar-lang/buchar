<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-1 - Optional `;` separator + block-closer changed to `::` (branch `synerr-1`)

**Commit:** `6b47ca9a` (2026-06-18)

**Summary:**

Delivered optional trailing `;` (PASCALLI-style separator semantics) for BUCHAR
statement lists, and fixed the catastrophic missing-`;` cascade. Achieving this
required two coordinated changes:

1. **Separator model for `<stmt_list>`** — `;` is now a loop-owned separator,
   required *between* consecutive simple statements but **optional before a block
   closer**. Implemented as a right-recursive `<stmt_seq>` (`<simple_stmt>
   <after_simple>` | `<block_stmt> <block_tail>`) handling BUCHAR's mixed
   termination (simple statements vs. `::`-terminated blocks / block-glue). The
   `;` was moved out of every simple statement/declaration tail
   (`return_stmt_tail`, `postfix_stmt_tail`, `let`/`var` forks,
   `var_type_init_opt`, `tuple_decl_value_tail`, `break`/`continue`); the shared
   `<let_decl>`/`<var_decl>` are now terminator-less, with `<top_decl>` supplying
   the `;` at top level so the top-level declaration list is unchanged.

2. **Block-closer token changed `.` → `::`** (developer decision, Option D). This
   was the *enabling prerequisite*: `.` was overloaded as block-closer **and**
   member-access **and** float decimal, so a statement ending in an expression
   could not be followed directly by a block-closing `.` (the expression's postfix
   suffix greedily ate the `.`). No parser lookahead can disambiguate, because
   member names are arbitrary identifiers — `<expr> . <identifier>` is
   token-identical for member-access and block-close-then-statement. Changing the
   block closer to `::` removes the clash entirely (`:` opens a block, `::` closes
   it); `.` is now purely member-access / float.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — `<stmt>` split into
  `<simple_stmt>`/`<block_stmt>`; new `<stmt_seq>`/`<after_simple>`/
  `<after_simple_semi>`/`<block_tail>`; `;` removed from `return_stmt_tail`,
  `postfix_stmt_tail`, `break`/`continue`; block-closer `'.'` → `'::'`.
- `languages/buchar/grammar/modules/buchar_declarations.bgsyn` — `;` removed from
  `let`/`var` fork subtrees; `<top_decl>` supplies `;` for top-level `let`/`var`;
  block-closer `'.'` → `'::'` (module/init/final/using/rules/def-body/record).
- `src/compiler/frontend/syntax/terminal_catalog.cpp` — added `::` to the
  multi-char operator munch list (`COLON_COLON`); generic operator infrastructure.
- member-access `'.'` (`buchar_expressions.bgsyn`) unchanged.
- 127 `.bu` sources swept (own-line block-closer `.` → `::`): tests, stdlib,
  playground.
- BUCHAR lexer + parser regenerated; full test suite re-goldened.
- `tests/buchar/sem/t197_*` repurposed from a missing-`;` expect-error case (now
  valid under optional `;`) into `t197_optional_trailing_semi` (positive test).

**Generated files regenerated:** Yes — BUCHAR lexer (`TK_COLON_COLON`) + parser.

**Validated:**
- `python tests/buchar/harness/run_compile.py` — **180/180 OK**, dynamic ==
  hardcoded for every case.
- `python tests/harness/python/run_sem.py` (PASCALLI) — OK (shared
  `terminal_catalog`/`CodeParser` changes inert for `.`-using languages).
- Optional trailing `;` confirmed in both modes: `print(k)` as the last statement
  with no `;` before `::` compiles and runs (`10 [meter]`).
- main4.bu's "unknown dimension" cascade is gone (clean parse).

**Remaining risk / follow-up:**
- **Language-syntax change:** every block now closes with `::` instead of `.`.
  Docs/examples outside the test corpus may still show `.`. PASCALLI/BUBAS
  unaffected (they don't use `::`).
- **Mid-statement** missing `;` (`let k = 10  print(k)`) now reports a localized
  but coarser `Expected <stmt>, got '::'` (the separator model can't distinguish
  "missing `;`" from "last statement" without lookahead) — a trade-off vs.
  SYNERR-2's `expected ';'` for that case. The last-statement cascade, the
  original pain, is fully resolved.
- Lives on branch `synerr-1`; merge to main is the developer's call.

---
