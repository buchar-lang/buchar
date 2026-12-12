<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-23 - one file per completed phase

**Commit:** `a97f3f56` (2026-09-17)

`docs/done.md` had reached 34,369 lines across 474 entries, and every new entry
was prepended at line 3. Two phases finishing in parallel therefore always
edited one hunk with unrelated hundred-line blocks - a conflict Git cannot
auto-resolve, and one that repeatedly cost more to settle than the work it
recorded. The record is now one file per phase under
`docs/references/development/logs/`, so two completing phases write two files
and merge with nothing to resolve.

The split also surfaced the failure it was meant to prevent: `BUCLE/TOOLCHAIN+`
was present in `done.md` twice, byte-identical but for a trailing blank line,
from a merge nobody caught. One copy was dropped; nothing else was deduplicated.

**DG-UPDATE-23-A - how a phase log is addressed.** Resolved on the maintainer's
choice: by phase identity, `<part>-<code>.md`, over a
`<timestamp>_<code>_<hash>` name, a date-prefixed name, and keeping one
append-only file. Three properties decided it. A log is written with
`**Commit:** pending` and committed afterwards, so a name carrying the hash
would have to be completed by a rename in a later commit than the one it names.
A date or hash in a name is a hand-copied fact no tool can repair without
renaming files and breaking every link to them - the drift DT7 was designed
out of - while the generated index carries both correctly, sourced from Git. And
a phase is addressed as `<part>/<code>` in its branch, its commit subject, its
`todo.md` entry and its specification file; a bare code is not even unique,
since eight codes exist under two or three parts in history. The reasoning sits
in DT5 and DT7 of the work-tracking contract, with the rules it explains, rather
than in a separate design page (DT4).

**The name is the address, and the checks use it.** `generate_phase_index.log_name`
is the single mapping from a phase identity to its file, and the index links and
both freshness checks look files up through it. The first cut of the DT6 check
read each log's title to decide which files were recent, which meant a title
that had stopped parsing removed its own file from the check that exists to
catch it; a deliberately broken title passed. Keying the window on identity
instead makes that impossible, and the same break now fails as it should.

**The index is generated and no longer tracked.** It is derived from Git in
full, so a tracked copy carried no information Git lacked - but two branches
that had both regenerated it conflicted on every merge, the same disease one
scale smaller. It builds to `out/docs/phase_index.md`, which is already ignored,
and each row links to that phase's log. The cost is real and is stated in the
router and the contract: the phase list is not browsable without running the
generator first, and `Codes in use` must be regenerated before a code is chosen.

**A closed specification is kept now, not deleted.** It moves to
`docs/references/development/logs/<part>-<code>.spec.md`, beside the log, where
the reasoning that produced a phase stays with the record of it.

## Migration

474 entries were split mechanically at `^## ` boundaries. Identity came from the
heading where it parsed as `<PART>/<CODE> - <summary>`, and from the Git lookup
the sync tool already implemented where the heading carried a bare code.

| Outcome | Count | Name |
| --- | --- | --- |
| Phase identity resolved | 275 | `<part>-<code>.md` |
| One code claimed by two distinct entries | 24 | `<part>-<code>-<summary>.md` |
| Predates the `<PART>/<CODE>` convention | 174 | `unclassified-<title>.md` |
| Byte-identical to an entry already written | 1 | dropped |

The 24 are pre-existing metadata damage rather than a migration artefact: twelve
codes carry two unrelated entries each, both repaired onto one commit by the
heading lookup years before this phase - `BUCHAR/5-22/F` titles both *block-scoped
lifetime residuals* and *Standard library `unit` declarations*. Both keep their
narrative and neither file claims the code alone, so the index links neither.

Every heading inside an entry was promoted one level so each file has a single
`#` title, with fenced blocks excluded so a `#` comment in a shell snippet was
left alone. No narrative word was changed: the sync tool reports zero repairs
across all 473 files, which is the same clean state `done.md` was in before.

## Files changed

- `docs/done.md` - removed; replaced by 473 files under
  `docs/references/development/logs/`.
- `docs/references/development/phase_index.md` - removed; the generator now
  writes `out/docs/phase_index.md`.
- `tests/docs/sync_done_metadata.py` - renamed to `sync_log_metadata.py` and
  rewritten to repair one log file at a time; it reports, and never applies, a
  rename implied by a repaired title.
- `tests/docs/generate_phase_index.py` - `log_name`, identity-based links, log
  directory as the source of pending phases, `out/` output, `--check` now a
  build smoke test rather than a drift diff.
- `tests/docs/validate_agent_docs.py` - DT5 and DT6 iterate log files over a
  window built from Git; DT7 checks that the index builds; the volatile-snapshot
  sweep skips the log directory as it skipped `done.md`.
- `docs/references/development/work_tracking_contract.md` - DT1, DT3, DT4, DT5,
  DT6, DT7, DT8, the four-documents table, the validator table, and the phase
  workflow.
- `AGENTS.md`, `CLAUDE.md` - *Fast session bootstrap*, *Work tracking and
  completion*, and the branch-naming rule; verified byte-identical.
- `docs/references/development/agent_session_bootstrap_router.md`,
  `readme.md`, `git_pipeline.md`, `validation_commands.md`,
  `live_repository_inventory.md`, `agent_prompt_route_validation.md`,
  `llvm_mingw_toolchain_setup.md` - reference updates.
- 23 language and reference pages under `docs/languages/` and `docs/`, plus
  `docs/todo.md` and `docs/visions.md` - reference updates.
- `docs/references/phases/docs-update-23.md` - moved to
  `docs/references/development/logs/docs-update-23.spec.md` at closure.

## Generated files regenerated

`out/docs/phase_index.md` (451 phases, 253 log links, all resolving). No
compiler product is affected; this phase touches documentation and the
documentation tooling only.

## Validated

- `python tests/docs/validate_agent_docs.py` - OK.
- `python tests/docs/generate_phase_index.py` - wrote `out/docs/phase_index.md`,
  451 phases; every one of the 253 relative log links resolves to a file.
- `python tests/docs/sync_log_metadata.py --check` - 473 logs scanned, 0 titles
  repaired, 0 commit lines repaired, 0 inserted, 208 left unmatched. The
  unmatched count is the legacy set Git cannot resolve, unchanged in kind from
  before the split.
- Negative tests, each restored afterwards: a broken `# ` title in a recent log
  failed DT6; a removed `**Commit:**` line in the same file failed DT5. Both
  had passed silently under the first, title-keyed version of the check.
- `git diff --check` - clean.

Not run: no build or language harness. No C++, CMake, canonical grammar, JSON,
generator template, or test-case file is touched.

## Remaining risk

The phase list is no longer browsable from a clean checkout without running the
generator; this is the accepted cost of untracking the index and is stated in
the router, the contract, and the agent policy.

A log written for a phase whose commit has not landed is outside the DT6 window,
because Git cannot date it, so its title and `**Commit:**` line are the author's
obligation until the commit lands and the window reaches it.

Nothing verifies that every `<part>/<code>:` commit owns a log file. That check
is newly possible - it could not be written against a single document - and the
maintainer deferred it out of this phase.

The 174 `unclassified-*.md` files carry no phase code and are reachable only by
title or content search, exactly as those entries were inside `done.md`.
