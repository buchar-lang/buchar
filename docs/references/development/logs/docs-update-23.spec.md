<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-23 - one file per completed phase

The specification this phase was built from, kept beside its log (DT5 step 6).
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: closed.** The phase landed as
[`docs-update-23.md`](docs-update-23.md). DG-UPDATE-23-A is answered, and its
reasoning is recorded in DT5 and DT7 of the work-tracking contract, with the
rules it explains.

## What is asked

`docs/done.md` had grown to 34,369 lines across 474 entries, and every new entry
was prepended at line 3. Two phases finishing in parallel therefore edited one
hunk with unrelated 100-line blocks - a conflict Git can never auto-resolve, and
the resolver has to reconstruct intent rather than pick a side. The record is
split into one file per phase so that two completing phases touch two different
files and merge without a conflict to resolve.

The read cost that justified a single file is unchanged by the split: the log
was searched for a named phase and never read whole, and a directory of files
named for their phase is searched the same way.

## DG-UPDATE-23-A - how a phase log is addressed

**Resolved: by phase identity, `<part>-<code>.md`.** The maintainer chose it
over a `<timestamp>_<code>_<hash>` name, over a date-prefixed name, and over
keeping one append-only file.

Three properties decided it:

1. **The commit hash cannot be in the name.** A log is written with
   `**Commit:** pending`; the maintainer commits afterwards. A name carrying the
   hash must therefore be completed by a rename in a later commit than the one
   it names, and every link to it breaks when integration rehashes.
2. **A name is not a second authority.** DT7 exists because the index is
   generated from commit subjects and so cannot drift. A date and hash baked
   into a filename is a hand-copied fact no tool can repair without renaming
   files and rewriting links; the generated index carries both correctly.
3. **A phase is addressed as `<part>/<code>` everywhere else** - branch, commit
   subject, `todo.md` entry, spec file, index row. Anything else has to be
   looked up, and the bare code is not unique: eight codes (`CORE`, `DOCS`,
   `PASCALLI`, `TESTS`, `TEST`, `LOWER`, `EXAMPLES`, `1-2`) exist under two or
   three parts in history.

Chronology is not lost: it lives in the generated index, sourced from Git.

## What the phase builds

**The log directory.** `docs/references/development/logs/<part>-<code>.md`, one
file per completed phase, lowercase, mirroring the existing
`docs/references/phases/<part>-<code>.md` convention. The file opens with
`# <PART>/<CODE> - <summary>` and carries the `**Commit:**` line and the
structured summary the agent policy requires.

**No aggregate.** `docs/done.md` is removed rather than regenerated. A tracked
aggregate would conflict on every parallel regeneration - the defect being
removed - and an untracked one would be a second copy of the record. Searching
the record is `grep -r` across the directory.

**The index is generated, not tracked.** `phase_index.md` is built from Git and
was tracked, so two branches that both regenerated it conflicted on every merge.
It moves to `out/docs/phase_index.md`, which is already ignored, and each row
links to the phase's log file. A session that needs `Codes in use` regenerates
it first; the command is in the bootstrap router and in the agent policy.

**A closed specification is kept, beside its log.** A phase specification was
deleted at closure, which discarded the reasoning that produced the work. It
moves to `docs/references/development/logs/<part>-<code>.spec.md` instead, where
it sorts next to the log and cannot collide with it.

## Migration

474 entries, split mechanically at `^## ` boundaries. Identity comes from the
heading when it parses as `<PART>/<CODE> - <summary>`, and from the Git lookup
`sync_done_metadata.py` already implements when the heading carries a bare code.

| Outcome | Count | Name |
| --- | --- | --- |
| Phase identity resolved | 275 | `<part>-<code>.md` |
| One code claimed by two distinct entries | 24 | `<part>-<code>-<summary>.md` |
| Predates the `<PART>/<CODE>` convention | 174 | `unclassified-<title>.md` |
| Byte-identical to an entry already written | 1 | dropped |

The 24 are pre-existing metadata damage, not a migration artefact: twelve codes
carry two unrelated entries each, both repaired onto one commit by the heading
lookup - `BUCHAR/5-22/F` names both *block-scoped lifetime residuals* and
*Standard library `unit` declarations*. Both keep their narrative; neither file
claims the code alone. The single dropped entry is `BUCLE/TOOLCHAIN+`, present
twice and byte-identical but for a trailing blank line - one record stored
twice, which is the merge artefact this phase exists to prevent.

Every heading inside an entry is promoted one level so the file has a single
`#` title, fenced blocks excluded so a `#` comment in a shell snippet is left
alone. No narrative word changes.

## Tooling

| Tool | Change |
| --- | --- |
| `generate_phase_index.py` | reads `pending` phases from the log directory; writes `out/docs/phase_index.md`; links each row to its log |
| `sync_done_metadata.py` | repairs the heading and `**Commit:**` line per file instead of per section |
| `validate_agent_docs.py` | DT5/DT6 iterate log files; DT7 runs the generator rather than diffing a tracked file; the volatile-snapshot sweep skips the log directory as it skipped `done.md` |

## Out of scope

Rewriting any entry's narrative; retrofitting a phase code onto the 174
pre-convention entries; the per-phase coverage check the maintainer deferred
(every `<part>/<code>:` commit having exactly one log file); any change to
`docs/todo.md` beyond removing this phase.
