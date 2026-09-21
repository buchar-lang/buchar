<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR-MATCH-ELSE — Empty `else:` arm in `match`

**Commit:** (pending)

**Summary:** Extended the BUCHAR-MATCH grammar so `else:` arms, like `case`
arms, accept zero or more statements. An empty `else:` body is now valid and
executes as a no-op.

**Changes:**

- `languages/buchar/grammar/modules/buchar_statements.bgsyn` — Added
  `<else_body_opt>` rule (same zero-or-more pattern as `<case_body_opt>`;
  wires OTHERWISE directly onto the MatchASTNode already on the stack; LL(1)-clean
  because `'.'` is not a `<stmt>` starter). Updated `<else_opt>` to call
  `<else_body_opt>` instead of `<stmt_list>`; removed the outer action block
  (wiring is now handled inside the rule). Updated comment block at the top of
  the match section.

- `out/generated/languages/buchar/parser/src/rules/buchar_statements.cpp` —
  Regenerated (new `parse_else_body_opt` function; updated `parse_else_opt`).

- `languages/buchar/parser/src/rules/buchar_statements.cpp` — Promoted via
  `bucle submit --language buchar --what parser`.

- `tests/buchar/sem/t192_empty_body_else/main.bu` + `expected.stdout.txt` —
  New test: `x=5` misses `case 1:`, hits empty `else:` (no-op), then
  `print(99)` outside the match. Output: `99`.

**Generated files regenerated:** Yes — `bucle gen --language buchar`, then
`bucle submit --language buchar --what parser`.

**Validated:** Dev and stable release presets built clean. Harness: 163 OK,
1 SKIP (t191 empty stdout), 0 failures.

**Remaining risk:** None.

---
