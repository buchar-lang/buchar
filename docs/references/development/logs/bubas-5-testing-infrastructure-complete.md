<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/5 - Testing infrastructure — complete

**Commit:** `140542a0` (2026-05-20)
**What was built:**

- `tests/bubas/programs/` — 10 hand-written `.bas` programs covering every statement type
  (LET/PRINT, GOTO, GOSUB/RETURN, FOR/NEXT, FOR STEP, IF/THEN, INPUT/DIM/array,
  DEF FN, string ops, arithmetic/boolean/power expressions).
- `tests/bubas/harness/run_parse.py` — drives `bubas parse --print-ast`, strips
  path-containing header lines, diffs against goldens; exits 0=all pass.
- `tests/bubas/harness/update_golden.py` — bootstraps or refreshes golden `.txt`
  files; `--write-missing` flag for safe incremental updates.
- `tests/bubas/golden/` — 10 golden AST files captured from the live parser.

Three grammar bugs found and fixed during validation:
1. Nested `[nl]* <prog_line>` inside `[ ... ]*` — inner group's altNode overwritten by
   outer `*` exit; fixed by removing the redundant `[nl]*` from the outer loop
   (since `<program_line>` already ends with `nl [nl]*`). Parser regenerated.
2. `<let_statement>` missing subscript support for array assignment (`let a(1) = x`);
   fixed by adding `[<subscript_continuation>]?` after `<identifier>` in the rule.
3. `<numeric_function_call>` used `<numeric_primary>` as argument (rejects `ABS -5`);
   fixed by using `<unary_expression>` instead.

**Validated:** `run_parse.py` 10/10 OK; `run_sem.py` (PASCALLI) OK.

---
