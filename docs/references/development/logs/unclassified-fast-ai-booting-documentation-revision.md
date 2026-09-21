<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Fast AI booting documentation revision

**Commit:** (pending, 2026-07-16)

Replaced fixed documentation bundles with a prompt-oriented, command-driven
bootstrap route. `AGENTS.md` is the canonical policy and `CLAUDE.md` is its
byte-identical mirror; both now contain the same decision-gate and educational
guidance while retaining safety, parity, language-boundary, build, and coding
rules in a substantially smaller prompt.

- Added `agent_session_bootstrap_router.md`, which gathers current facts from
  harnesses, canonical contracts, and source instead of trusting status prose.
- Added compact, harness-derived AI syntax guides for PASCALLI, BUBAS, and
  BUCHAR using the requested topic structure and one subsection level.
- Simplified language and development entry pages and repaired the two known
  links to deleted documentation.
- Added `tests/docs/validate_agent_docs.py` to enforce policy identity, router
  presence, and required language-guide structure.
- Recorded representative prompt routes and their source/validation targets.

**Generated files regenerated:** no.

**Validated:** agent-policy identity and required sections; all three AI-guide
structures; required router/guide paths; local links in newly created and
revised startup/navigation pages; `git diff --check`.

**Remaining risk:** guide snippets were copied from active harness cases but
were not recompiled in this documentation-only pass. The validator checks
guide structure and policy synchronization, not every Markdown link or example
against a compiler binary. Existing unrelated worktree deletions remain
untouched.
