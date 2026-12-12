<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/UPDATE-30 - the queue holds only what schedules work

**Commit:** `5b5737de` (2026-10-11)

`docs/todo.md` had grown to 1334 lines, and every session reads it. About 200
of them were standing constraints that no open phase owned - rules about
runtime fragments, ARC, the harness and the release image. About 340 were the
locked deferred section, kept in full there because most of its phases have no
specification file. The rest was the open queue. Gates were listed in one
table that mixed the release track with language work and omitted most of the
open phases' own gates.

## How the material was sorted

DT3's three kinds plus a fourth this phase adds to the contract: a **standing
constraint**, which binds whoever next touches a layer and belongs to no open
phase. It went to one of three documents, chosen by the layer it binds:

| Destination | What it holds |
| --- | --- |
| `docs/references/development/engineering_constraints.md` | Runtime fragments and the ABI, core types and lowering, the harness and goldens, paths and reproducibility, measurement |
| `docs/languages/buchar/implementation_constraints.md` | BUCHAR semantics, the symbolic VM, lowering and ARC, runtime, and where the benchmark records are |
| `docs/references/development/release_constraints.md` | The release command, signatures, clean-machine evidence, the distribution layout, legal and provenance, what a release ships without |

The three `io/plot/` constraints joined the library constraints in
`stdlib_module_tree.md`, the precedent for exactly this move. The deferred
section's entries moved verbatim into
`docs/references/phases/deferred-until-first-release.md`, with heading levels
shifted, so the only record of each finding survives; `todo.md` keeps one table
with each phase's classes and gate.

What stayed in `todo.md` is what schedules work: the planning rules, the
exclusion-class table, the worktree plan, every open phase entry unchanged, the
unowned defects and backlog, and two gate tables - one for language and
compiler development, one for publishing, distribution and licensing - each
with a classes column, so a gate's answer can be read against the waves it can
move. The two parts are separate sections, as are their gates.

## Corrections made while sorting

- **Two contradictory clean-machine paragraphs.** One said the run was no
  longer owed (`INSTALL-3` delivered S6), the other that it was owed before
  release. Both facts survive in `release_constraints.md` as what each tool
  proves; the "owed" claim, which `INSTALL-3` overtook, does not.
- **`BUCHAR/1-56` had landed** while three documents still named it as open:
  the wave table's "the `1-56` gate", the benchmark specification's "`input()`
  truncates a line at 4095 bytes", and the deferred `1-32` entry's
  "`input`'s 4096-byte truncation".
- **Gates the old table omitted** - those of `1-54`, `1-57`, `1-63`, `1-64`,
  `1-66`, `1-60`, `PASCALLI/APPEND-1` and `BUCLE/OPT-2` - are now listed with
  their classes, copied from each entry.
- **`1-60`'s class is inferred.** Neither its entry nor its specification
  assigns one; it edits the expression grammar, so it is listed in class G and
  marked as inferred. Its other classes are left unassigned.
- **The wave table's maintainer column** named DG-6-3-A, which is resolved;
  what it meant is the `6-5` gate, and it now says so.

## Files changed

- `docs/todo.md` - rewritten as described, 1334 to 546 lines.
- `docs/references/development/engineering_constraints.md` - new.
- `docs/references/development/release_constraints.md` - new.
- `docs/languages/buchar/implementation_constraints.md` - new.
- `docs/references/phases/deferred-until-first-release.md` - new.
- `docs/languages/buchar/stdlib_module_tree.md` - three `io/plot/` constraints.
- `docs/references/phases/buchar-benchmark.md` - the stale `input()` clause.
- `docs/references/development/agent_session_bootstrap_router.md` - the
  universal first step names the three constraint documents and the deferred
  file; the Lowering and Runtime routes name their sections.
- `docs/references/development/readme.md`, `docs/languages/buchar/readme.md` -
  index entries for the new documents.
- `docs/references/development/work_tracking_contract.md` - DT3's sorting
  table gains the standing-constraint row.
- `docs/references/development/logs/docs-update-29.md` - this log.

## Generated files regenerated

`out/docs/phase_index.md`.

## Validated

- `validate_agent_docs.py`: OK, including DT1 and DT2 over the new
  `todo.md`.
- `check_license_headers.py`: every file carries its header.
- `check_reproducible_paths.py --tracked`: no tracked file states a refused
  root.
- `git diff --check`: clean.
- Every relative link and anchor in the changed documents resolves, and every
  repository path they quote in backticks exists.
- Every sentence of the previous `todo.md` was searched for in the new set; the
  ones not found verbatim were each either condensed, a recap, a stale claim
  listed above, or the closed `6-8` entry.

## Remaining risk

- **Phase logs still say "see `todo.md`"** for constraints that now live
  elsewhere. DT5 forbids rewriting a log, as `DOCS/UPDATE-27` found for its
  archived specifications, so those references now point one hop short.
- **`agent_critical_implementation_notes_memory.md` overlaps the new
  constraint documents** and has no inbound link; parts of it are stale (it
  recommends `git checkout --`, which the agent policy forbids). It was left
  alone rather than merged, because reconciling it is a separate judgement.
- **The planning rules were condensed** from paragraphs that carried their
  history; the measurements behind them are in the phase logs the old text
  named, not in the new one.
- **Shares a worktree with `BUCHAR/6-8`.** Both phases edit `docs/todo.md`, so
  separating them at commit time is by hunk; `6-8`'s queue edits are subsumed by
  this rewrite.
