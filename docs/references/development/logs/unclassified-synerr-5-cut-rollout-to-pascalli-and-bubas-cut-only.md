<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# SYNERR-5 — cut rollout to PASCALLI and BUBAS (cut-only) ✓ DONE (2026-06-20)

**Commit:** (pending)

**Summary:**

Rolled out the SYNERR-2 `cut` commit point to the PASCALLI and BUBAS grammars,
giving both languages the same localized syntax-error attribution BUCHAR gained in
SYNERR-2. Decision gate (2026-06-20): **cut-only** rollout — `recover(...)` is
deferred for these two languages. Reason verified in the recovery handler
(`src/gen/emit_parser_rules.cpp`): a `recover(...)` node captures a *single*
`recDepth = vm_.stackSize()` per rule invocation, so per-statement recovery
requires a right-recursive statement list (BUCHAR's SYNERR-1 `<stmt_seq>`).
PASCALLI's `<compound_statement_end_forking>` and BUBAS's `<statement_sequence>`
are bracket loops (one invocation for the whole list); a `recover(...)` there would
discard the entire list prefix on the first error. Extending recovery to them needs
a right-recursion restructure first — tracked as a follow-up, not part of SYNERR-5.
`cut` has no such dependency.

**Grammar changes:**

- PASCALLI `<after_ident_statement_forking>`
  (`languages/pascalli/grammar/modules/pascalli_statements.bgsyn`): `cut` after
  each assignment `':='` (simple, array-element, field, deref), before `<rvalue>` —
  4 cut nodes. Once `:=` is seen the statement commits to an assignment, so a bad
  RHS reports `Expected <rvalue>, got '…'` at the exact column instead of the old
  backtracking artifact `Expected 'unit'. While matching rule: unit_declaration`.
- BUBAS `<let_statement>`
  (`languages/bubas/grammar/modules/bubas_statements.bgsyn`): `cut` after `'='`,
  before `<expression>` — 1 cut node. A bad RHS reports `Expected <expression>,
  got token#…` localized to the value position.

`cut` never changes the accepted language (it only converts a committed soft-fail
into a localized hard-fail), so this is failure-path only — no accepted-language
change in either language.

**Validated (release dev preset + stable preset):**

- Cut localization + parity proven by hand for both languages: a bad RHS produces
  byte-identical dynamic and hardcoded diagnostics
  (PASCALLI `4:8 Expected <rvalue>, got ';'`; BUBAS `1:12 Expected <expression>,
  got token#2`).
- `run.py` (PASCALLI frontend incl. `tests/pascalli/cases/errors/`): all `cases/
  errors/` diagnostic goldens unchanged by cut; the remaining AST FAILs are a
  pre-existing `value=N.000000`→`value=N` float-format golden staleness on the
  fixed-string branch (every diff is float-format; **zero** dynamic≠hardcoded
  parity breaks). Same pre-existing staleness in `run_bubas_frontend.py`.
- `run_bubas_compile.py` OK; `run_sem.py` OK; `tests/buchar/harness/run_compile.py`
  OK (no BUCHAR regression).
- `check_regen_idempotence.py` OK — all three languages idempotent (cycle 2 ==
  cycle 1) and dev gen output == stable tree (pascalli 74 / bubas 45 / buchar 59).
- Stable preset (`build-clang-cl-release-(buchar/stable)`) builds clean after
  submit.

**Remaining (follow-up, not SYNERR-5):** extend `recover(...)` multi-error
recovery to PASCALLI/BUBAS by restructuring their statement lists to
right-recursion (the SYNERR-1 pattern). Pre-existing float-format golden staleness
on this branch is out of scope and left untouched.
