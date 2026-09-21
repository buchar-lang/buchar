<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-MATCH — Implicit case-arm closure in `match`

**Commit:** (pending)

**Summary:** Grammar redesigned so `case` and `else` arms use no inner closing
`.`. Body terminates implicitly at the next `case`, `else`, or the single outer
`.` that closes the whole `match` block. Empty case arms (`case N:` with no
statements) are valid and do nothing — not fall-through.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — Added
  `<case_body_opt>` rule (zero-or-more stmts; LL(1)-clean because `case`,
  `else`, `.` are not `<stmt>` starters). Rewrote `<case_item>`: `CaseItemASTNode`
  now created at `case ... :` (early node creation, consistent with all other
  BUCHAR block constructs); `<case_body_opt>` wires BODY; no closing `'.'`.
  Rewrote `<else_opt>`: removed `'.'` from the else arm body.

- `out/generated/languages/buchar/parser/src/rules/buchar_statements.cpp` —
  Regenerated (new `parse_case_body_opt` function; updated `parse_case_item`
  and `parse_else_opt`).

- `languages/buchar/parser/src/rules/buchar_statements.cpp` (and all other
  submitted parser files) — Promoted via `bucle submit --language buchar --what
  parser,lexer`.

- `languages/buchar/sem/src/block_integrity_pass.cpp` — Removed the
  `CaseItemASTNode` BODY null check. Null BODY is valid (empty arm); the node
  IS created early, so this check was no longer meaningful.

- `tests/buchar/sem/t35_match_basic/main.bu` — Removed 3 inner dots (2 case +
  1 else arm). Output unchanged (prints `20`).

- `tests/buchar/sem/t36_match_multiselect/main.bu` — Removed 2 inner dots (2
  case arms). Output unchanged (prints `1`).

- `tests/buchar/sem/t182_missing_dot_case/main.bu` + `expected.stdout.txt` —
  Previously this test had no golden (the single `.` was stolen by the case arm,
  silently discarding the match). With the new grammar the `.` correctly closes
  the outer match; `x=1 → case 1 → print(10)`. Added `expected.stdout.txt`
  containing `10`. Test moved from SKIP to OK.

- `tests/buchar/sem/t191_empty_body_case/main.bu` — Updated source to drop the
  inner `case 1: .` inner dot (now `case 1:` on its own line, outer `.` closes
  match). Removed `expect_error` and `harness.skip` markers. Empty arm is
  valid; program compiles and produces no output (SKIP — no golden for empty
  stdout).

**Generated files regenerated:** Yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what parser` and `--what lexer`.

**Validated:** Dev and stable release presets built clean. 162 OK, 1 SKIP
(t191 empty stdout — no golden), 0 failures. Prior count: 161 OK, 1 SKIP
(t182 no-output-golden), 0 failures. Net: t182 promoted from SKIP to OK.

**Remaining risk:** None for the grammar itself. The `else:` arm empty-body
case was subsequently implemented in the same session (see next entry).

---
