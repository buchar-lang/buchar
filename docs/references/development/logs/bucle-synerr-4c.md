<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/SYNERR-4c - predictive dispatch rollout to PASCALLI and BUBAS ✓ DONE (2026-06-20)

**Commit:** `970c527d` (2026-06-20)

**Summary:**

Rolled the SYNERR-4/4b predictive-dispatch markers out to PASCALLI and BUBAS. The
engine is generic, so this is grammar annotations + regenerate + validate (no engine
change), mirroring the SYNERR-5 cut rollout.

- **PASCALLI `<statement>`** → `predict` (11 branches: `begin`/identifier-led/`goto`/
  `if`/`case`/`while`/`repeat`/loop-control/`for`/`new`/`dispose`; LL(1)). Speed +
  commit-after-predict localization.
- **PASCALLI `<type_specification>`** → `predict!` (mandatory). A bad type now reports
  `Expected one of { <identifier>, <number>, '(', '^', 'procedure', 'function',
  'integer', … 'record' }, … While matching rule: type_specification` instead of a
  backtracking artifact. (Verified LL(1) — the `$`/subrange/enum branches don't
  actually overlap.)
- **BUBAS `<statement>`** → `predict` (all distinct keywords; LL(1)).

Accepted language unchanged (LL(1) guarantee). No existing goldens churned:
PASCALLI `cases/errors/` diagnostics were unaffected, and the only `run.py` /
`run_bubas_frontend.py` diffs are the pre-existing `value=N.000000`→`value=N`
float-format AST-dump staleness (unrelated; **zero** dynamic≠hardcoded parity breaks).

**Files changed:**

- `languages/pascalli/grammar/modules/pascalli_statements.bgsyn` (`predict` on
  `<statement>`), `languages/pascalli/grammar/modules/pascalli_types.bgsyn`
  (`predict!` on `<type_specification>`).
- `languages/bubas/grammar/modules/bubas_statements.bgsyn` (`predict` on
  `<statement>`).

**Generated files regenerated:** Yes — `bucle gen`/`submit` for PASCALLI (74 files)
and BUBAS (45 files). BUCHAR unchanged.

**Validated (release dev + stable):** PASCALLI `run.py` (no parity breaks; only the
pre-existing float staleness) + `run_sem.py` OK; BUBAS `run_bubas_compile.py` OK,
`run_bubas_frontend.py` (no parity breaks); `predict!` "expected one of {types}"
verified byte-identical dynamic == hardcoded; `check_regen_idempotence.py` OK
(dev == stable: pascalli 74 / bubas 45 / buchar 59); stable preset builds clean
(no `#error` ⇒ all rolled-out forks are LL(1); one transient page-file OOM during the
parallel stable compile resolved on resume).

**Remaining (later):** DG-D1 "automatic everywhere" (drop the explicit markers; treat
every disjoint fork as predictive).
