<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-14 - define BUCHAR type and I/O implementation roadmaps

**Commit:** `26ec175b` (2026-08-18)

Converted the `complex`, `variant`, `assoc`, and I/O concepts into scoped
implementation roadmaps for BUCHAR/1-3, 1-16, 1-17, and 1-18. The specifications
record the live compiler/runtime boundaries, dependencies, recommended staging,
decision gates, parity obligations, and deliberately deferred work. The I/O
roadmap treats 1-18 as a campaign to split into raw-file, native-binary,
persistent-stream, and buffered-text implementation phases after its gates.

Reconciled `docs/todo.md` with the phase directory: restored the unqueued open
BUCHAR/1-15 specification, removed stale future-work text for completed phases,
updated BUCHAR/7-2 to its remaining scope, and completed the open-gate inventory.

**Files changed** — the BUCHAR I/O concept; phase specifications for BUCHAR/1-3,
1-16, 1-17, and 1-18; `docs/todo.md`; this completion record; and the generated
phase index.

**Generated files regenerated** — `docs/references/development/phase_index.md`.

**Validated** — documentation validation and `git diff --check` passed; the new
phase specifications passed a trailing-whitespace scan. No compiler build or
language harness was required for documentation-only work.

**Remaining risk** — all new architectural gates remain open and must be
approved before implementation. BUCHAR/1-18 must be split before code work. The
completed, unlinked `buchar-1-13.md` specification remains as historical residue
and was not deleted in this phase.
