<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/HARN-11B - stabilize progress-line field order

**Commit:** `13eb4d6b` (2026-09-04)

The opt-in harness progress line now starts with its graphical bar, follows it
with stable-width completion, percentage, elapsed-time, remaining-time, and
active-count fields, and leaves the variable-length case or check name at the
end. Durations always use `HH:MM:SS`, including the fixed-width `--:--:--`
placeholder before an ETA is available.

**Files changed.** The shared harness progress renderer, its focused and CLI
self-tests, the harness README, and phase records.

**Generated files regenerated.** `docs/references/development/phase_index.md`.

**Validated.** The first self-test run exposed one assertion retaining the old
`current:` layout; after correcting that assertion, all 65 harness self-tests
passed. Python byte-compilation, `git diff --check`, and a focused BUCHAR
frontend hardcoded run with `--show-progress --build dev` also passed. Agent
documentation validation passed after regenerating the phase index.

**Remaining risk.** None identified; the change is isolated to formatting of
the already opt-in progress line.
