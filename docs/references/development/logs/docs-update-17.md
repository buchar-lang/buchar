<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-17 - revise the BUCHAR/7-2C roadmap for direct solvers provider

**Commit:** `118b9a4f` (2026-08-28)

- Revised [buchar-7-2.md](E:\\Pavel\\Sandbox\\buchar-codex\\docs\\references\\phases\\buchar-7-2.md) with the detailed 7-2C provider architecture, deployment model, rationale, repository policy, sequencing, and acceptance criteria.
- Files changed: docs/references/phases/buchar-7-2.md
- Generated files regenerated: None retained; regeneration exposed an unrelated baseline index update.
- Validated: git diff --check passed. Documentation validation reports the pre-existing stale phase_index.md finding DT7.
- Remaining risk: DG-7-2-C-A remains explicitly gated before implementation; the oneMKL/LLVM-MinGW compatibility spike remains pending. No builds or runtime tests were needed for this documentation-only revision.
