<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/LICENCE-9 - Withhold the draft contributor agreements from the first publication

**Commit:** `6e538085` (2026-11-19)

**Date:** 2026-11-19

**Kind:** other-maintenance

**Features:** none

An intermezzo before `OTHER/IP-3`'s R sequence. It discharges the last open
legal item of IP-3's *Before R*, and it takes no part of R itself. The phase was
decided and completed in one session and took no queue entry.

- **Decided:** `DG-LICENCE-9-A` (`docs/decisions/legal.md`). The five
  `docs/legal/cla-*.md` files are withheld from every public commit until a
  qualified lawyer has reviewed them, and a contributor asks for the agreement
  at `contact@buchar-lang.org`.
- **Recorded for IP-3:** the maintainer ships `LICENSE`, `TRADEMARKS.md` and
  the compiler-output policy as they stand. `BUCHAR/INSTALL-6` and
  `OTHER/SIGN-2` G3b move after the rewrite, and their branches start from
  the purged `buchar-dev`.

## What changed

- **The filter.** A new withhold group in `publish_spec.json` names the five
  files exactly: both forms, the privacy notice and both review notes. A
  pattern such as `cla-*` was avoided on purpose. The reviewed agreement will
  be published under a new file name, because withdrawing a path from the
  list later would rewrite already-published commits, and the sync's ancestor
  guard refuses that.
- **`CONTRIBUTING.md`.** It keeps why the agreement exists and the principles
  of its reciprocal undertaking. It no longer quotes clause 4, restates
  draft-specific terms, links the forms, or says they are published as
  drafts. A new *How to sign* section states that a pull request is accepted
  only after signing, how to ask for the agreement, and that the privacy notice
  comes with it.
- **The documents that point at the forms.** The pull-request template, the
  documentation index, `PROVENANCE.md` and `COPYRIGHT`'s list of what the
  public copy withholds were changed to match.
- **The queue.** The R/P3/P4 package order in `docs/todo.md`, IP-3's
  *Before R* line, and the publishing-track sentence on the maintainer's
  legal review were updated. IP-3's specification records the legal item as
  met.

Outside the tree, the agent wrote a handout for the `buchar-lang` website
repository's agent: find and remove any link to or copy of the five files
before `buchar-lang/buchar` goes public. It also drafted a run sheet for
IP-3's R sequence, to be read in that phase.

## Files changed

- `src/scripts/windows/publish/publish_spec.json`: the
  `contributor_agreements_DG-LICENCE-9-A` withhold group.
- `CONTRIBUTING.md`: the agreement section rewritten as above.
- `.github/pull_request_template.md`: the agreement is asked for, not sent.
- `COPYRIGHT`: the agreements under review named among what the public copy
  withholds.
- `PROVENANCE.md`: the agreements are no longer called published drafts.
- `docs/readme.md`: the five index entries removed.
- `docs/decisions/legal.md`: the `DG-LICENCE-9-A` record.
- `docs/references/phases/other-ip-3.md`: *Before R*'s legal item met.
- `docs/todo.md`: the package order, IP-3's *Before R* line, the
  publishing-track sentence.
- `docs/references/development/logs/other-licence-9.md`: this record.

## Generated files regenerated

`python tests/docs/generate_phase_index.py` regenerated
`out/docs/phase_index.md` and `out/docs/decision_index.md`; the latter lists
`DG-LICENCE-9-A`. No compiler product, language guide or rendered page needed
regeneration.

## Validated

- **The publication self-tests:** `test_publish.py` with the
  publication venv, 19 tests, OK. The spec loader reads 33 withheld entries,
  the five among them, and each of the five exists.
- **The new group against the history, read-only.** `withheld_matcher`, the
  sync's own predicate, was run over all 16,691 paths ever on `main`, once with
  the committed specification and once with the changed one:
  - exactly the five files are newly withheld, and nothing is released;
  - `filter_repo_paths_lines` passes the five unchanged;
  - six commits on `main` touch them, three of them merges, and none becomes
    empty. The sync keeps empty commits anyway (`--prune-empty never`), so
    the commit count and `0.1.N` are unaffected.

  The filter itself was not run. The repository's hook refuses
  `git filter-repo` to an agent (`DG-IP-O`), so the group is first exercised
  by IP-3's step 7, whose verification refuses any withheld path left in the
  history.
- **A trial of IP-3's S1 measurement on `main` at `972092b03`**, by
  `OTHER/IP-1`'s read-only measurement script:
  - 1,772 commits;
  - 1,696 hashes the purge changes;
  - the same six archive blob ids, and no other object over 5 MiB;
  - one identity on every commit;
  - 605 `**Commit:**` lines in 596 files and 775 further tokens in 647 files
    naming a changed hash;
  - 13 tip files with host paths: the five tracked exceptions, five naming
    the toolchain directory (`DG-IP-D`), and three withheld.

  The message scan's only hits new since `OTHER/IP-1` are that phase's and
  `OTHER/IP-2`'s own commit messages, for the keyword "private". Both were read
  and are benign. This is a baseline for the run on the day, not that run.
- **The documentation checks:** `validate_agent_docs.py`,
  `check_doc_closure.py` (263 pages), `check_shipped_commands.py`,
  `decision_routes.py --check` and `check_license_headers.py`: OK.
- **Not run:** no build or language harness, because no build wiring, compiler
  input or generated product changed. Only `docs/legal/compiler-output.md`
  ships in the install image, and the image does not pin `COPYRIGHT`'s
  contents.

## Remaining risk

- **Old versions stay public.** Earlier versions of `CONTRIBUTING.md` quote and
  summarise the drafts. They stay in the published history, as do the logs of
  `OTHER/LICENCE-7`, `OTHER/LICENCE-8` and `DOCS/UPDATE-47` and their commit
  messages, whose links to the forms will lead nowhere. The maintainer accepted
  this.
- **The website is unchecked.** The `buchar-lang` website was not inspected
  from this repository; the handout transfers that check.
- **The agreements are still drafts.** Until the review ends, each contributor
  receives version 0.3 privately, with its privacy notice. The privacy
  notice's providers and retention must be settled before the first signature
  is collected, as `DOCS/UPDATE-47` recorded.
- **No deviation** from the maintainer's instructions.
