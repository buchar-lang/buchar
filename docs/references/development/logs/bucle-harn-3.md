<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-3 - Unified, campaign-oriented, parallel language test harness

**Commit:** `9dccea36` (2026-08-01)

Replaced the three independent language-case implementations with one Python
control panel and shared adapters. The common BUCHAR-style behavioral contract
now covers PASCALLI, BUBAS, and BUCHAR; the former frontend snapshot features
are available to every language, and PASCALLI's semantic/BIR/LLVM observations
are retained as the common opt-in `--deep` layer.

Added parity, hardcoded, dynamic, and campaign strategies; repeatable exact and
substring selection; safe parity-gated golden updates; deterministic parallel
execution with exclusive shared-state cases; fail-fast; phase timing; scoped
idempotence; and aggregate diagnostics. Compatibility commands forward to the
new control panel. All tracked case-directory and README relocations used
`git mv`.

The resulting development workflow uses full hardcoded coverage for backward
consistency and limits the second-mode parity cost to campaign cases, while the
full parity strategy remains available for release validation and changes to
shared compiler infrastructure.

## Files changed

- `tests/harness/test.py` and `tests/harness/bucle_harness/` (new canonical
  control panel, adapters, scheduler, diagnostics, and self-tests)
- `tests/<language>/cases/{frontend,compile}/` (normalized case trees)
- former language harness entry points under `tests/harness/python/` and
  `tests/buchar/harness/` (compatibility shims; duplicate implementations
  removed)
- active harness, parity, workflow, inventory, and language validation docs
- `AGENTS.md` and `CLAUDE.md` (synchronized Build and validation workflow)
- `.vscode/launch.json`, `docs/todo.md`, and `docs/done.md`
- `.gitignore` (Python cache exclusion; obsolete tracked harness caches removed)

## Generated files regenerated

- PASCALLI, BUBAS, and BUCHAR `all` products were generated and submitted in
  both idempotence cycles. The cycles were byte-identical and Dev output matched
  every indexed Stable destination.

## Validated

- Scheduler self-tests and Python syntax compilation passed.
- Full unified diagnostics passed: PASCALLI frontend 2.196 s, PASCALLI compile
  11.070 s, BUBAS frontend 1.306 s, BUBAS compile 1.946 s, BUCHAR frontend
  0.473 s, BUCHAR compile 61.598 s, idempotence 3.808 s; total 82.397 s.
- Full BUCHAR parity passed the complete discovered suite; its 60.941 s
  internal wall time replaced the 212.218 s sequential baseline.
- BUCHAR campaign mode passed the complete hardcoded suite plus two focused
  parity cases in 21.215 s.
- Full PASCALLI `--deep` parity passed the complete discovered compile suite in
  10.143 s.
- Golden-update and every compatibility entry point were exercised on focused
  PASCALLI, BUBAS, and BUCHAR cases.
- `AGENTS.md` and `CLAUDE.md` were confirmed byte-identical; the agent-document
  validator and `git diff --check` passed.

## Remaining risk

Timing values are single-run host measurements and should be treated as
diagnostic baselines rather than stable benchmarks. The harness still starts a
compiler process for each requested case and mode; a persistent or multi-case
compiler protocol could reduce that cost further, but would be a separate
compiler-CLI architecture decision and was intentionally not introduced here.
