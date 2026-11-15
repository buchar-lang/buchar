<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Process decisions

Resolved decision gates whose answer lives in the agent policy, work tracking
and the development contracts. A record is appended and never rewritten; only
its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Validation commands are named, runnable contracts

**Governs:** `docs/references/development/validation_commands.md` · **Status:** in force

A checked-in command is part of the repository interface: it must select a
build whose provenance is known and it must name an entry point that still
exists. A command that silently finds whichever build happens to be present is
not reproducible validation, while a command naming a deleted tree is not
documentation at all.

## A decision has one home, and the home is computed

### DG-UPDATE-42-A - where a resolved decision gate is recorded

**Governs:** `docs/references/development/decision_record_contract.md` · **Phase:** `DOCS/UPDATE-42` · **Resolved:** 2026-11-10 · **Status:** in force

Resolved: **(A) split the old design document by purpose, and route every
record by a computed rule.** `docs/visions.md` held two documents with
opposite lifecycles: a vision, which must be edited to stay true, and a
decision log, which must never be rewritten. Its first part had gone stale and
contradicted itself on where the Symbolic VM runs; its second had grown to some
150 records across every subject. The principles moved to
`docs/design_principles.md`, with no status markers. The records moved to
eighteen topic homes under `docs/decisions/` and to
`docs/languages/<lang>/decisions.md`. The maintainer required the destination
of a new record to be unambiguous, so a record's home is the row of a routing
table whose prefix is the longest one matching its **governing path**, the
path a later change would edit to reverse the decision. `decision_routes.py` is
the one implementation, and the validator checks every record that names its
governing path.

Rejected: **(B) one renamed file**, which fixes the name and keeps a
5,000-line document that cannot be browsed. Rejected: **(C) one file per gate**,
the classic ADR shape, which means several hundred files across core and the
languages, and splits grouped gates such as DG-WEB-1-K..N awkwardly. Rejected:
**(D) a preamble only**, which fixes neither the name nor the contradictions.

## Policy states what the tree does

### DG-UPDATE-42-C - P6's statement of which artefacts each harness compares

**Governs:** `AGENTS.md` · **Phase:** `DOCS/UPDATE-42` · **Resolved:** 2026-11-10 · **Status:** in force

Resolved: **correct the rule.** P6 said that PASCALLI checks
sem/BIR/LLVM/stdout and that this artefact set must not be attributed to BUBAS
or BUCHAR. Since then the BUCHAR adapter gained `--deep`, and BUCHAR and BUBAS
cases carry semantic, BIR and LLVM IR goldens of their own. P6 now says that
every language's compile harness compares diagnostics, runtime exit and stdout
between the modes, that `--deep` adds the three dumps for every language, and
that how many cases pin a deep golden differs by language.

Rejected: **delete the sentence**, which would drop the warning that one
language's golden coverage says nothing about another's, the part of it that
stays true.

## Downstream projects report through a mailbox

### DG-SETUP-PUMP-PROBE-1-C - a downstream project files BUCHAR defects in the sibling mailbox `buchar-feedback/`

**Governs:** `docs/references/development/agent_session_bootstrap_router.md` · **Phase:** `OTHER/SETUP-PUMP-PROBE-1` · **Resolved:** 2026-11-12 · **Status:** in force

Resolved: **(C4) a plain folder `buchar-feedback/` beside the canonical
checkout**, outside Git, not confidential, backed up by the maintainer. One
folder per report, named `<yyyy-mm-dd>-<project>-<slug>` so that no counter is
needed; the reporting project writes `report.md` and `repro/`, a BUCHAR agent
writes `triage.md`, and neither edits the other's file. Its `README.md` carries
the protocol and both templates, as an issue form would. The shape is an issue
with comments, so moving to issue reporting on the website changes the
transport and keeps the record. Each triage reviews which report fields were
decisive, missing or unused, which makes the offline channel the test of what
the web form must ask.

Rejected: **(C2) `buchar-internal/feedback/`**, chosen first and withdrawn
before anything was written: that folder's policy makes all its content
confidential, so a triaged defect could not be quoted into a `docs/todo.md`
entry, and it forbids a new top-level folder; widening who writes beside
credentials and legal material was a cost with no return. Rejected: **(C1) an
outbox in the downstream repository**, because triage would mean BUCHAR
writing into that tree and a second downstream project would need a second
outbox. Rejected: **(C3) an inbox in BUCHAR's tracked tree**, because the
downstream agent would write into one of four BUCHAR worktrees and every
report would be published with the source.

## A recipe reads the release version from the build tree

### DG-INSTALL-9-B - a recipe takes `$v` from `release.py --print-version`

**Governs:** `docs/references/development/installer_from_scratch.md` · **Phase:** `BUCHAR/INSTALL-9` · **Resolved:** 2026-11-15 · **Status:** in force

The release version moves with the release number (`DG-INSTALL-9-A`), so a
recipe can no longer write it down. The recipes read it three ways: typed as
`0.1.0`, copied from `release.py`'s header, and taken from the newest
`*-release.json` by modification time.

Resolved: **(B1) `release.py --build <tree> --print-version`**, which prints
`CPACK_PACKAGE_VERSION` from that tree's `CPackConfig.cmake` - the value every
cut reads - and nothing else. Every recipe sets
`$v = python src/scripts/windows/packaging/release.py --build stable --print-version`
after the configure that fixes the version, so the value is known before the
cut and is the cut's by construction. `--trust` becomes required to cut rather
than to run.

Rejected: **(B2) a `Select-String` over `CPackConfig.cmake` in each recipe**.
It reads the same value without code, but copies a regex into a dozen sheets.

Rejected: **(B3) the newest `*-release.json`**. Once one version per day
accumulates it chooses by modification time between products, between days
and over a record a failed cut left, and it reads the cut's output rather than
its input.

Rejected: **(B4) the first line of `buchar version` from the build tree**. It
gives the same string but ties folder naming to the CLI's output format.
