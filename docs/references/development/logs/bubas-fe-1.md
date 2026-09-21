<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUBAS/FE-1 - close stale frontend AST-dump golden report

**Commit:** `559c30d5` (2026-08-11)

The reported defect was already fixed before this phase was queued. Commit
`2c26a8dc` regenerated every active BUBAS frontend AST golden through the
harness after double rendering changed from six-decimal padding to the shortest
round-tripping representation. The later harness migration preserved those
corrected snapshots. Current goldens therefore already use values such as
`value=10` and `value=0.5`; no printer or golden change was required.

**Files changed:** Removed the obsolete queue entry and phase specification;
recorded this administrative closure in `docs/done.md`.

**Generated files regenerated:** `docs/references/development/phase_index.md`.

**Validated:** The Stable release preset configured successfully and was
up-to-date. Full BUBAS frontend and compile parity passed in hardcoded and
dynamic modes; the focused `t01_let_print` frontend snapshot also passed.
Documentation validation and diff checks passed.

**Remaining risk:** The Dev build lacks generated BUBAS parser/lexer products,
so validation used the submitted Stable language sources explicitly. This is an
unrelated workspace-generation condition, not an FE-1 defect.
