<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/3-2Z1 - make dimension selection deterministic and add stress runs

**Commit:** `8d9e8a2c` (2026-08-16)

Removed the self-aliasing lifetime defect in `@dimcheck` listing selection.
Both exact and replay-time-unknown selection used to assign a `DimValue` from
an element owned by the destination itself; replacing the destination's parts
invalidated the source mid-copy. The selected child is now detached before its
owner is replaced, making nested `@part` and subscript dimensions deterministic
in both compilation modes.

The unified harness now accepts `--stress-level N`. It repeats the complete
selected run sequentially, labels every iteration, retains normal case
parallelism within an iteration, stops between iterations under `--fail-fast`,
and reports aggregate iteration counts. Sequential outer repetition reuses all
ordinary adapters and comparisons without letting repeated cases race over
their output directories. The approved rationale lives in `docs/visions.md`.

**Files changed** — BUCHAR `symbolic_pass.cpp`; the shared harness CLI, README,
and new CLI self-tests; cross-language validation rationale and phase tracking.

**Generated files regenerated** — local PASCALLI Dev products were refreshed
to remove a stale fixed-string parser before shared validation. No tracked
generated language product changed. The phase index was regenerated.

**Validated** — the BUCHAR/dev release build passed. Two preliminary build
invocations hit short process time limits without compiler diagnostics; the
longer rerun completed successfully. Before the fix, repeated t682 compilation
reproduced 5/40 hardcoded and 9/40 dynamic failures. After the fix, direct runs
passed 40/40 in each mode, and the real harness stress command passed all 40
complete parity iterations. All eight harness self-tests, Python syntax checks,
and CLI help passed. The first cross-language parity run failed one PASCALLI
frontend and eight compile cases because its local Dev parser predated fixed
strings; after regeneration and rebuild, complete parity passed PASCALLI 36
frontend/99 compile, BUBAS 15 frontend/15 compile, and BUCHAR 2 frontend/681
compile cases. PASCALLI generation idempotence passed two cycles and all 76
indexed Dev/Stable files matched.

**Remaining risk** — repetition raises confidence but cannot mathematically
prove the absence of every nondeterministic defect. The formerly reproducible
t682 failure has no residual occurrence across the focused stress run or the
complete parity gate, and no phase-specification deviation remains.
