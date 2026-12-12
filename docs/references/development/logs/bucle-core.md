<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/CORE - Dynamic parser error-recovery parity fix

**Commit:** `b904c986` (2026-06-15)

**Summary:** The dynamic (interpretive) parser's failure-path error reporting
diverged from the generated hardcoded parser's in two ways, producing different
error messages for any top-level block construct with a missing closing `'.'`
(e.g. `initialization: stmt` without `.`). Root cause traced to
`code_parser.cpp`'s `analyzeCode()` and `parseCode()`.

Divergence 1 — missing nonterminal-level mismatch recording: when a nonterminal
fails with no alternative, the generated hardcoded parser calls
`rememberMismatch(-1, N.expected, ruleName)`, which records a rule-level mismatch
at the current (shallower) call depth. This causes the error to bubble up to the
shallowest failing rule (`<program_body>` at `start`). The dynamic parser had no
equivalent, so the deepest terminal mismatch from deep inside the grammar
(`'continue'` inside `<stmt>`) was winning instead.

Divergence 2 — missing `got token` line: the hardcoded `reportFailure()` prints
`  got token: id=N` after the error message. The dynamic `parseCode` failure path
called `ErrorAt` which does not.

**Changes:**

- `src/compiler/frontend/parser/code_parser.cpp` — `analyzeCode()`: in the
  "Follow result" block, added a guard `if (s->isNonterminal() && !s->altNode)`:
  when a nonterminal fails with no alternative, records a `pendingErr_` entry at
  the current rule depth with `expected = "<ruleName>"`, mirroring the hardcoded
  generator's `rememberMismatch(-1, N.expected, ruleName)` call. `parseCode()`
  failure path: added `  got token: id=N` output after `ErrorAt` to match
  the hardcoded `reportFailure()` format.

- `tests/buchar/sem/t175_missing_dot_initialization/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t176_missing_dot_finalization/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t177_missing_dot_def/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t180_missing_dot_for/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

- `tests/buchar/sem/t181_missing_dot_type_record/` — Removed `harness.skip`;
  added `expected.error.txt` golden.

**Generated files regenerated:** None — `code_parser.cpp` is canonical core source.

**Validated:** Dev and stable release presets built clean (only `parser.lib`
recompiled). 167/167 BUCHAR harness cases pass (dynamic == hardcoded, 0 SKIP,
0 FAIL), up from 162. PASCALLI (`run_sem.py`) and BUBAS (`run_compile.py`,
`run_parse.py`) harnesses pass with no golden drift.

**Remaining risk:** None. The fix is generic — any language using `code_parser.cpp`
as its dynamic parser benefits automatically.

---
