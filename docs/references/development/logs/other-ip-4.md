<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-4 - `buchar-lang/buchar` published, verified and made public

**Commit:** `0d5e58fa` (2026-12-12)

**Kind:** other-maintenance

**Features:** none

IP-M2 of the publication campaign. The full filtered history of
`buchar-dev`'s `main` is published as `buchar-lang/buchar`, checked from a
fresh clone against the private `main`, and public, with the regime `DG-IP-G`
chose.

- **Prepared** by the agent, and merged before the push in the phase's first
  commit:
  - the agent-policy rule;
  - the publication section of the Git pipeline;
  - the first-publication recipe, the verification checklist and the settings
    sheet;
  - a correction to the SuperLU pack script.
- **Published** by the maintainer with the first sync, which verified its
  result and wrote its report before asking.
- **Verified** by the agent, read-only, item by item, including the published
  tree's build and its six suites.
- **Made public** by the maintainer, who then applied the settings sheet.

## What the first publication measured

The sync's report is `out/publish/2026-12-12/report.md` in the integration
worktree: verdict *verified*, no refusals. Private tip `2d33978a8`, public tip
`70a6f37b2`, 1,837 commits, every one new. It listed 16 messages to read by
keyword, and all were read before the push:
- 9 were read in `OTHER/IP-1`; two of them carry its `DG-IP-E` replacements.
- 3 match the pump-probe keyword only through the phase code in their
  subjects, which `DG-IP-E` keeps.
- 4 are new since then (`DOCS/AIEVAL-TRANSFER`, `DOCS/UPDATE-47`, `OTHER/IP-2`
  and `DOCS/UPDATE-49`). Each names a mechanism or a withheld file and no
  value.

`OTHER/LICENCE-2`'s employer condition on publication reads as history: `DG-IP-K`
records it met.

The checklist, on a fresh clone of the public repository with its remote
removed, against the private `main`:

| Check | Result |
| --- | --- |
| Refs | `HEAD` and `refs/heads/main` only |
| Commits | 1,837 public, 1,837 private, the report's count |
| `Private-Commit:` trailers | on every commit, distinct, naming exactly the private `main`'s commits |
| Parents | each commit's are the images of its private commit's, in order |
| Names, author and committer dates | unchanged on every commit (`DG-IP-H`) |
| Addresses | one, the `DG-IP-I` address |
| Withheld paths | none among the 16,611 paths the public history ever held; neither stripped archive name |
| Tip tree | the private tip tree minus exactly its 51 withheld paths: 12,763 of 12,814 |
| Messages | the 3 `DG-IP-E` replacements fired; 1,833 are the private message plus its trailer, 4 differ only in a hash re-pointed to the right public commit |
| Largest object | 1.9 MiB |

The 51 withheld paths are the S1 re-run's 45 and the six campaign
specifications `DOCS/UPDATE-49` added under `docs/references/phases/`.

The published tree, built from that clone: Stable configured and built, the
three languages regenerated, Dev configured and built, and the six suites
passed under `parity` - BUCHAR 210 frontend and 1,938 compile cases, PASCALLI
93 and 379, BUBAS 33 and 152, no failure. The clone's tree stayed clean.
`bucle --version` printed `0.1.205`, build `1837`, commit `70a6f37b27`: the
private build's version and build number with the public tip's hash.

## What changed in the tree

| File | Change |
| --- | --- |
| `AGENTS.md` | rule 20, under *Publication*: never add the public repository as a remote, never push to it |
| `docs/references/development/git_pipeline.md` | *Publication*: outside the pipeline, the maintainer's sync after a promotion and before every release tag, one-way flow, no public CI; *Deliberate Omissions* no longer says "no public distribution" |
| `src/scripts/windows/publish/README.md` | *The first publication*, *Verifying the public copy* and *The public repository's settings* |
| `src/scripts/windows/providers/build_superlu_provider.ps1` | `-Build dev` checks every Dev-mode language's generated parser and lexer sources before fetching, and otherwise stops, naming regeneration or `-Build stable` |
| `docs/references/development/logs/other-ip-4.spec.md` | the specification, moved from `docs/references/phases/` |
| `docs/references/development/logs/other-ip-3.spec.md` | `OTHER/IP-3`'s specification, moved from `docs/references/phases/` now that no open phase inherits it |
| `docs/todo.md` | the queue entry removed; the wave table, the campaign paragraphs and three dependents' waits updated; `DG-IP-5-A..C` carried from the finished P3 row to P4 |

The SuperLU check came from re-creating the integration worktree in
`OTHER/IP-3`. There, the script's default `-Build dev` fetched and built SuperLU
and only then failed, because `out/generated/` was empty.

## Deviations from the specification

- **The checklist's version line was wrong.** It said a build from the public
  clone names the private commit. Nothing in the build reads the trailer, so
  the build names the public commit, as `OTHER/IP-2` measured and this
  phase's build confirmed. The specification and the recipe were corrected
  before the push. A release names the private commit because it is built
  privately (`DG-IP-M`).
- **The checklist is a document, not a script.** Under `DG-IP-O` H-a every
  sync is the maintainer's, so a verifier could not be exercised before a
  public copy existed. The agent ran the checks read-only when the clone was
  handed over.
- **The phase was committed twice.** The preparation had to be on `main`
  before the push. `DG-IP-4-A`, raised when the maintainer asked whether every
  commit owes a log, was answered *keep the phase open*: the preparation was
  committed without a log, and this log closes the phase.

## Validated

- The checklist and the published tree's build and suites, as above.
- After the flip, by the maintainer: the repository is public and the settings
  sheet is applied.
- `python tests/docs/validate_agent_docs.py`,
  `python tests/docs/decision_routes.py --check`,
  `python tests/docs/check_doc_closure.py`,
  `python tests/docs/check_license_headers.py`,
  `python tests/runtime/check_reproducible_paths.py --tracked` and
  `python src/scripts/windows/publish/test_publish.py` (19 passed).
- The SuperLU script: on a tree without `out/generated/`, `-Build dev` stopped
  at once and fetched nothing; on a regenerated tree, the full run built,
  configured, built the adapter and staged the pack.

## For the maintainer to schedule

- **`DG-WEB-6-B`** keeps the technology pages to architecture until the source
  is published. It is published now.
- **`DG-WEB-7-A`'s deferred E3**, the `.vsix` on Open VSX and the VS Code
  Marketplace, waited for the same.
- **`SITE/LAUNCH-1`** receives the public repository's address, `SECURITY.md`
  as `security.txt`'s `Policy:`, and `DG-INIT-1-B`'s revisit, settled here: a
  handout to the website repository.

This phase reopens none of them.

## Remaining risk

- **A published history cannot be unpublished.** From the flip on, anything
  in it may be cloned, cached and indexed.
- **The content scan finds shapes, not meaning.** Each sync's report is the
  prompt to read what is new; its confirmation is the maintainer's.
- **Every later publication is a sync.** A skipped one leaves the public copy
  stale, not wrong. A filter specification changed without care is refused by
  the ancestor guard, and recovering means a deliberate force-push.
- **The next sync publishes the two moved specifications**, as `DG-IP-B` asks
  of a completed phase's. Its report lists them as new paths.
- **The after-flip checks** were applied in GitHub's interface. The agent
  could not query them, so an anonymous clone and the ruleset rest on the
  maintainer's reading.
