<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Process decisions

Resolved decision gates whose answer lives in the agent policy, work tracking
and the development contracts. A record is appended and never rewritten; only
its **Status** changes. How a record is routed here: [Decision Record
Contract](../references/development/decision_record_contract.md). How to read
one: [the decision record](readme.md).

## Validation commands are named, runnable contracts

**Governs:** `docs/references/development/validation_commands.md` · **Status:** superseded by DG-UPDATE-48-A

A checked-in command is part of the repository interface: it must select a
build whose provenance is known and it must name an entry point that still
exists. A command that silently finds whichever build happens to be present is
not reproducible validation, while a command naming a deleted tree is not
documentation at all.

### DG-UPDATE-48-A - one page owns which validation a situation requires

**Governs:** `docs/references/development/python_tooling_reference.md` · **Phase:** `DOCS/UPDATE-48` · **Resolved:** 2026-12-11 · **Status:** in force

Resolved: **(A) `python_tooling_reference.md` owns which check a situation
requires and every switch it takes.** Six pages stated validation commands -
`AGENTS.md`, the session router, `validation_commands.md`, the tooling
reference, the tooling-by-situation page and `parity_and_validation.md` - and
they had drifted: the broad gate of `validation_commands.md` named four of the
six suites the tooling reference makes mandatory for a shared-infrastructure
change. The tooling reference already claimed precedence over the situations
page and was the strictest. `validation_commands.md` is removed, its per-layer
`bucle` checks moved to the router; `parity_and_validation.md` keeps the parity
contract and links out for commands. The principle of the record this one
supersedes stands: a checked-in command selects a build of known provenance and
names an entry point that exists.

Rejected: **(B) `validation_commands.md` as the one command page**, because it
held the stale gate and would have had to absorb the tooling reference's
situation table. Rejected: **(C) keep all six**, which keeps the drift.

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

## Publication is a sync from the private repository

**Governs:** `docs/references/development/git_pipeline.md` · **Status:** in force

The repository the agents and the maintainer work in is private. A public copy
is derived from its `main` by a sync only the maintainer pushes
(`DG-IP-J`, in `legal.md`). The two records below govern the repositories that
arrangement needs, and the routine that keeps it honest.

### DG-IP-A - the private repository is purged once into a fresh one, and the original is archived

**Governs:** `docs/references/development/git_pipeline.md` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **the junk blobs leave the private history once, in a fresh private
repository `pavelm75/buchar-dev`.** The original `pavelm75/buchar` is archived
under its own name, read-only and never deleted.

The R sequence, all of it the maintainer's:
1. **Quiesce.** Every package is merged, and the in-flight phase branches are
   named.
2. **Bundle.** An offline `git bundle --all` is written.
3. **Archive.** `pavelm75/buchar` is archived.
4. **Create.** An empty `buchar-dev` is created.
5. **Purge.** The purge runs on a mirror clone of the archive, keeping only
   `main`, `integration` and the named in-flight branches.
6. **Fix up.** The hash map is applied in a fix-up commit.
7. **Push and re-clone.** The result is pushed, and every clone and worktree
   on both machines is re-created from it.

The scripts are deterministic and rehearsed by an agent on throwaway clones
first, so the real run must reproduce the rehearsal's hashes. Archiving under
the old name does three things at once:
- it keeps the name;
- it keeps the only place where the pre-purge hashes resolve;
- it refuses every push, including one from a clone that step 7 missed.

Rejected: **(A1) force-updating the existing remote**, which leaves every old
clone able to push the blobs and the old history back. Rejected: **(A2)
developing in the public copy and freezing the private one**, whose premise
`DG-IP-J` reverses. Rejected: **(A3) rewriting the canonical repository in
place**, which destroys the only unrewritten copy in the operation that makes
the rewritten one. Rejected: **renaming the original to an archive name**,
which frees the old name for a repository with unrelated history.

### DG-IP-G - the regime after publication

**Governs:** `docs/references/development/git_pipeline.md` · **Phase:** `OTHER/IP-1` · **Resolved:** 2026-11-18 · **Status:** in force

Resolved: **the guard sits in the sync, and a human confirms each
publication.** The private tree legitimately tracks every withheld path, so a
checker that fails on a tracked withheld file cannot be the guard.

- **The sync refuses** a public result that contains any of:
  - a path the filter specification withholds;
  - a blob over 5 MiB;
  - a credential shape;
  - a host path outside `DG-IP-D`'s exceptions, matched by patterns as well as
    the live roots.
- **It then writes a publication report**, and pushes only after the
  maintainer confirms it. The report lists every path new since the previous
  publication, and the subject-scan and message-scan hits over the new commits.
  It is the check for a sensitive new document no rule foresaw.
  `docs/references/phases/` is withheld as a directory, so new open
  specifications need no rule.
- **When and by whom.**
  - The maintainer syncs after a promotion to `main` when they choose, and
    always before a release tag. A skipped sync leaves the public copy stale,
    not wrong.
  - An agent may run the sync as a dry run into a scratch clone and hand over
    the report. The push is the maintainer's.
- **The public repository.**
  - A ruleset on `main`: no force-push, no deletion, and pushes only by the
    maintainer.
  - Issues on, triaged into the private queue.
  - Pull requests may be opened and are never merged there.
  - Discussions off.
- **No public CI at first.** The build needs the maintainer's toolchain, and
  four documentation checks read the withheld `docs/todo.md`. The private tree
  stays the validated one, and each publication report names the validations
  its commits passed.
- **The agent policy gains one rule:** never add the public repository as a
  remote, and never push to it.

Rejected: **a sync obligatory after every promotion.** M1 is cumulative, so
the obligation buys nothing a sync before each tag does not. Rejected: **a
public CI subset at publication.** It is a later phase, after the presets are
portable, because a check that fails on every public commit teaches readers to
ignore it.

### DG-IP-5-D - the signing commands stay internal when the release recipe is published

**Governs:** `docs/references/development/installer_from_scratch.md` · **Phase:** `OTHER/IP-5` · **Resolved:** 2026-12-12 · **Status:** in force

The question: the release recipe gained a command sheet for publishing the
GitHub release, and the maintainer asked whether tooling sheet 14,
`tooling_14_code_signing.md` in `buchar-internal/docs/signing/`, should join
it. The recipe is tracked and is not withheld, so the next sync publishes it.
The sheet holds no secret - the thumbprint and subject are public, and it
never records a PIN. It splits into the maintainer's machine and token (the
toolchain, group policy, the smart-card driver, the PIV slots, the vendor,
renewal) and the release itself (the signed configure, the signed cut, the
clean-machine and SmartScreen checks, the return to unsigned).

Resolved: **keep the whole sheet internal**, as `OTHER/SIGN-2` chose. The
recipe goes on saying where each part falls in the release, and names the
sheet without linking it. The notes describe the maintainer's environment,
the subject `DG-LICENCE-B` withholds, and the release half is only a few
commands around the recipe's own steps.

Rejected: **publishing the release half**, parts C to F, with the machine and
token half kept internal, and **publishing the whole sheet**, which would
also have reversed `OTHER/SIGN-2`'s choice for the token and the machine.

## The agent policy has one copy

### DG-UPDATE-48-C - `CLAUDE.md` and `GEMINI.md` import `AGENTS.md` rather than mirror it

**Governs:** `AGENTS.md` · **Phase:** `DOCS/UPDATE-48` · **Resolved:** 2026-12-11 · **Status:** in force

Resolved: **(A) one-line imports.** `CLAUDE.md` holds `@AGENTS.md` and
`GEMINI.md` holds `@./AGENTS.md`, each under the license header and nothing
else. Claude Code documents an import as the way a repository with an
`AGENTS.md` reaches it, and loads the imported file whole at session start;
Gemini CLI's memory import processor reads the same form; Codex reads
`AGENTS.md` itself. The three byte-identical copies had to be edited together,
and an optimisation of one tool's file could not land without the others. The
validator now requires each file to hold exactly its import, so a rule written
into one of them, which would reach that tool alone, fails the check. An import
costs the same context as the text it imports; the saving comes from
shortening `AGENTS.md`.

The shipped drop-in under `docs/authoring/for-ai/` keeps its generated mirrors
(DG-INSTALL-1-I): its user is told to keep whichever of the three their tool
reads, and an import file copied alone would bring nothing.

Rejected: **(B) `CLAUDE.md` imports and `GEMINI.md` is replaced by
`.gemini/settings.json` naming `AGENTS.md`**, which adds a configuration folder
and depends on how Gemini CLI resolves several context names, on which its
documentation and secondary sources disagree. Rejected: **(C) no `CLAUDE.md`,
relying on Claude Code reading `AGENTS.md` itself**, which only recent versions
do and only when no `CLAUDE.md` exists. Rejected: **(D) keep the byte-identical
mirrors.**
