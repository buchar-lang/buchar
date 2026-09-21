<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# HARNESS-DIAG-1 — Test harness timing baseline

**Commit:** pending (2026-08-01)

Added opt-in phase timing to the BUCHAR compile parity harness. Its seconds
table separates hardcoded compilation, dynamic compilation, compiled-program
execution, and the residual result collection/parity/golden comparison work,
with operation counts for each phase.

Added a sequential diagnostics entry point for the canonical PASCALLI frontend
and semantic/compile harnesses, BUBAS frontend and compile harnesses, BUCHAR
compile parity harness, and regeneration-idempotence check. It continues after
individual failures, reports every return status, supports repeatable `--suite`
selection, and prints wall-clock durations and a total in seconds.

## Files changed

- `tests/buchar/harness/run_compile.py`
- `tests/harness/python/diagnose_timings.py` (new)
- `tests/harness/python/README.md`
- `docs/done.md`

## Generated files regenerated

- PASCALLI, BUBAS, and BUCHAR `all` products were generated and submitted twice
  by the idempotence harness. Both cycles were byte-identical and produced no
  tracked generated-file changes.

## Validated

- Focused BUCHAR timing run: `t01_hello_int` passed with all four phase rows.
- Full BUCHAR compile parity suite passed: 503 cases, 503 compiles per mode, 668
  executable runs; 212.218 seconds internally attributed and 212.586 seconds
  observed by the diagnostics runner.
- PASCALLI frontend and semantic/compile harnesses passed.
- BUBAS frontend and compile harnesses passed.
- Full two-cycle regeneration idempotence and Dev/Stable equivalence passed for
  PASCALLI, BUBAS, and BUCHAR.
- Python syntax checks and `git diff --check` passed.

## Remaining risk

The measurements are single-run wall-clock diagnostics, not statistically
stable benchmarks. Compiler process startup, filesystem work, and host load are
intentionally included; repeated baselines are required before attributing a
performance change. The result/golden phase is measured as the residual harness
time after compilation and executable runs, so it also includes small amounts
of per-case orchestration and status-output cost.
