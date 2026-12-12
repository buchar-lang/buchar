<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-11 - opt-in harness progress reporting

**Commit:** `648c4200` (2026-09-04)

The unified harness now accepts `--show-progress` on `run`, `update`,
`diagnose`, and `idempotence`. A single refreshable console line shows a
graphical completion bar, the current case or check, elapsed time, and an ETA;
parallel runs also state how many other cases are active. The scheduler exposes
only task lifecycle events, leaving rendering and timing in a separate observer.
Without the switch, existing reporting is unchanged.

**Files changed.** The unified harness CLI, scheduler, diagnostic and legacy
subprocess bridges; a new shared progress renderer; harness self-tests; and the
harness README plus phase records.

**Generated files regenerated.** `docs/references/development/phase_index.md`.

**Validated.** `python -m unittest discover -s tests/harness/selftest -p
"test_*.py"` passed all 64 tests; `python -m compileall -q
tests/harness/bucle_harness` passed; a focused BUCHAR frontend hardcoded run
with `--show-progress --build dev` passed; nested `diagnose buchar-frontend
--show-progress --build dev` passed both parity cases; and `git diff --check`
passed. The first agent-document validation found the generated phase index
stale; regeneration followed by the final validation passed.

**Remaining risk.** The live idempotence command was not executed because its
documented contract can synchronize generated files into the Stable language
trees; its progress/capture bridge is covered by a subprocess self-test.
