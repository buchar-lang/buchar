<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-2 - the copyright holder and the publication scope

**Commit:** `992914a1` (2026-09-20)

Stage L2 of the `OTHER/LICENCE` campaign. It resolves the two gates that block
every later stage and changes no artefact: the outcomes and their reasoning are
recorded in `docs/visions.md` under DT4, the queue entry keeps the constraints
that still bind open work, and the campaign specification marks both gates
closed.

**`DG-LICENCE-A` - the copyright holder.** Resolved to **Pavel Mokry, the
natural person, sole holder of every component.** A copyright notice is
declaratory, but a licence grant needs a grantor who can hold rights, and
`North Bohemian Computing Factory` - named in 1,068 banners and four MIT
`LICENSE` files - is not a legal person, so the grant would name a licensor a
review cannot identify. Trading as a sole trader supplies no second person,
because a sole trader's business name is the natural person's own name. The
record supports the person: all 980 commits carry one author at a personal
address, the history begins 2025-08-05, and the Wolfram sources feeding the
standard library already read `:Copyright: by Pavel Mokry`. A sole holder also
keeps the path to a future company open, since economic rights move in one
contract and published grants survive a change of owner.

Four riders bind later stages: source banners spell the holder without
diacritics and the prose files with them, because L4 rewrites roughly 1,500
files by script; the year is the years of the work in the file, so 2025-2026
for code, with the 1995 origin moved to `README.md`; the project names belong to
`DG-LICENCE-E`'s trademark policy and never to a copyright line; and publication
waits on a written no-claim statement from the maintainer's employer, because
Czech law places the exercise of economic rights in an employee work with the
employer and extends that regime to computer programs.

**`DG-LICENCE-B` - publication scope.** Resolved to **a filtered history**: one
`filter-repo` pass at publication keeps the real single-author commit record for
the published paths, removes the withheld paths and the junk blobs from every
commit, and leaves the public repository as the development repository with a
small private one holding the withheld documents.

Two findings from this phase's own history survey decided it. First, the choice
was never between rewriting and not rewriting: the history carries six
`.git.zip` blobs - complete nested copies of the repository's own object store -
and the largest is 106,986,792 bytes, or 102.0 MiB, above the 100 MiB per-file
limit a public host enforces, so a full-history push is refused before any
policy question arises. Second, L1's premise was too broad. `docs/visions.md`
carries no commercial content and `docs/todo.md` carries one sentence of it;
every other match for commercial vocabulary is the word "paid" used about
compile cost. The monetization strategy lives in
`docs/languages/buchar/licencing_concept.md` alone, so the withhold list is
three documents rather than most of `docs/`.

Withheld: the licensing concept, the campaign specification, and `docs/todo.md`,
replaced publicly by a derived `ROADMAP.md` at L6. Purged from every commit: the
six `.git.zip` blobs, fourteen or more `.claude/settings.local.json` versions
carrying a host user name and 72 local paths, `session_claude.txt`, and a stray
harness archive. Published: the 489 phase logs, `docs/visions.md`, the agent
policy files, and the language guides, tests and examples. Two constraints
follow - commit messages survive a path filter, so the pass includes a message
scan of 980 subjects, one of which quotes the Cholesky finding verbatim; and the
push is the campaign's last act, after L3 closes the provenance question and L4
and L5 have written `LICENSE`, `COPYRIGHT` and `NOTICE`.

**Files changed**

- `docs/visions.md` - new section *A public release needs one licensor and one
  act of publication*, carrying both resolved gates with their reasoning and
  rejected options, per DT4.
- `docs/todo.md` - the `OTHER/LICENCE` queue entry: L2 recorded as delivered,
  `-A` and `-B` removed from the open list, and the standing constraints the
  resolved gates place on L4, L6 and publication.
- `docs/references/phases/other-licence.md` - status paragraph, the two gate
  entries, the L1/L2 stage lines, and the L4 banner rule and L6 list updated to
  carry the decided outcomes.
- `docs/references/development/logs/other-licence-2.md` (this file).

**Generated files regenerated**

- `out/docs/phase_index.md`, by `tests/docs/generate_phase_index.py`.

**Validated**

- `python tests/docs/validate_agent_docs.py`.
- `python tests/docs/generate_phase_index.py`.
- `git diff --check`; all four files are LF and the two new or rewritten ones
  are ASCII.
- No source, build, generated or test artefact was touched, so no compiler build
  or language harness run applies to this phase.

**Remaining risk**

- No legal review has occurred. Both decisions are structural, and the wording
  of the grant, the employer no-claim statement, and the trademark policy need a
  qualified reviewer before release.
- The employer no-claim statement is unobtained. Until it exists, the sole-holder
  decision rests on the authorship record rather than on a document.
- The history filter is specified but unrun, and it writes refs, so it is the
  maintainer's to execute. Its message scan has not been performed; only the
  presence of internal phase codes in 980 subjects is established.
- `DG-LICENCE-C` remains open and still blocks any Apache-2.0 grant over
  `buchar_direct_chol_rt.c`, and with it L3.
- The withhold list was derived from a vocabulary scan of `docs/`, not from a
  reading of all 36,276 log lines. A commercially sensitive sentence inside an
  individual phase log would not have been caught.
