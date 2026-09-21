<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/AI-ROUTER-LIVE-INVENTORY — Live bootstrap and inventory guidance

**Commit:** pending (2026-07-29)

The agent bootstrap router now covers semantic bridge passes, the two-stage
BUCHAR Symbolic VM, modules/providers, documentation/policy work, source-mode
discovery, and dirty-worktree handling. Fragile PowerShell path globs and copied
symbolic test ranges were removed.

`live_repository_inventory.md` supplies executable PowerShell queries for
harness totals/classes/skips/high-water allocation, feature coverage, canonical
AST/semantic/lowering inventories, semantic hook calls, manifests/generated
indexes, presets/source selectors, and working-tree ownership. Current-count
snapshots and test-number ranges were replaced across active language,
architecture, validation, and development references.

**Files changed** — development router/index/authoring/validation references;
new `docs/references/development/live_repository_inventory.md`; affected
language test/status/lowering/concept references; architecture and
language-integration summaries; documentation indexes; `docs/todo.md`; and
`tests/docs/validate_agent_docs.py`.

**Generated files regenerated** — none; documentation and documentation
validation only.

**Validated** — `python tests/docs/validate_agent_docs.py`; scoped
`git diff --check -- docs tests/docs`; local `.md` link resolution across all
changed Markdown files; live inventory commands against every documented
harness root and all canonical language JSON packages.

**Remaining risk** — the freshness validator intentionally rejects narrow
copied-count phrases, not every possible prose formulation. Historical
`docs/done.md` run totals remain dated evidence. An unrelated pre-existing
`.vscode/launch.json` trailing-space change prevents a clean repository-wide
`git diff --check`.
