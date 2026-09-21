<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-T - Validation test suite (cut / recover / predict / predict!) ✓ DONE (2026-06-21)

**Commit:** `b2b1f66a` (2026-06-21)

**Summary:**

Exhaustive, golden-validated demonstration that every SYNERR marker behaves
correctly at every live site, with the headline property enforced by the
harnesses: **hardcoded == dynamic == golden, byte-identical** diagnostics. No
engine/grammar/generator change — test cases plus one harness assertion.

Decision gates (resolved 2026-06-21):

- **BUBAS error cases skipped.** BUBAS has no error-case harness path
  (`bubas_frontend.py` handles success only); its markers (`predict` on
  `<statement>`, `cut` on `let … =`) are pure dispatch/commit — accepted language
  unchanged — and remain covered by the positive parity harnesses. A BUBAS error
  harness is deferred (pairs with PASCALLI/L11).
- **PASCALLI harness strengthened.** The error path asserted only location +
  offending lexeme, so it could not catch a regression in the `While matching
  rule: …` localization or the `expected one of { … }` set — the actual SYNERR
  wins. `run_case` now also compares the full `expected.diagnostics.txt` for
  **both** modes, making hardcoded == dynamic == golden a hard assertion.
- **Coverage exhaustive per marker site.**

Coverage:

- **BUCHAR** (`tests/buchar/sem/`, `run_compile.py`, full-log H==D==golden):
  t215–t218 `cut` at all 4 decl sites (`let :=`, `let : type =`, `var :=`,
  `var : type` → `let_decl_fork`/`var_decl_fork`); t219/t220 `predict`
  commit-after-predict localization (`if`/`while` missing `:` → `if_stmt`/
  `while_stmt`); t221 `predict!` `expected one of {types}` at a return-type site;
  t222 `recover` 3-error sequence. (t212–t214 already existed.)
- **PASCALLI** (`tests/pascalli/cases/errors/`, `run.py`, full diagnostic
  H==D==golden): `synerr_cut_{simple,array,field,deref}_assign` (all 4 assignment
  forms → `after_ident_statement_forking`); `synerr_predict_while_missing_do`
  (commit-after-predict → `while_statement`); `synerr_predict_bang_bad_type`
  (`expected one of {types}` → `type_specification`).

**Files changed:**

- `tests/harness/python/pascalli_frontend.py` — `run_case` compares the full
  `expected.diagnostics.txt` for both modes.
- 8 new BUCHAR cases `tests/buchar/sem/t215…t222/` (`main.bu`, `expect_error`,
  `expected.error.txt`).
- 6 new PASCALLI cases `tests/pascalli/cases/errors/synerr_*/` (`main.pas`,
  `expect.error`, `expected.{diagnostics,got,loc}.txt`).
- 11 regenerated PASCALLI `expected.diagnostics.txt` goldens that predated SYNERR
  and still carried the old misleading diagnostics (the staleness the strengthened
  harness exposed); each confirmed hardcoded == dynamic.
- `docs/todo.md` — SYNERR-T phase recorded and marked DONE.

**Generated files regenerated:** No compiler/generator artifacts — only test
goldens, captured from real compiler output and parity-confirmed.

**Validated (release dev binary):** BUCHAR `run_compile.py` full suite OK (11
SYNERR error cases); PASCALLI `run.py errors` OK (6 new + 11 regenerated);
PASCALLI `run_sem.py` OK (sem/bir/ll/stdout parity intact); BUBAS
`run_bubas_compile.py` OK.

**Remaining risk:** the full PASCALLI `run.py` / BUBAS `run_bubas_frontend.py`
still report the **pre-existing** `value=N.000000`→`value=N` float-format AST-dump
staleness on ~30 success-path goldens (identical in both modes — zero parity
breaks; unrelated to SYNERR, untouched here). A separate AST golden refresh, not
part of this phase.
