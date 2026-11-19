<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-2 - the publication rehearsed, its tooling corrected, and the release hash decided

**Commit:** `442d0da9` (2026-11-19)

**Kind:** other-maintenance

**Features:** none

The phase rehearsed the publication `OTHER/IP-1` decided and built, on
throwaway clones, and settled the one gate that waited on the rehearsal:

- **Rehearsed:** the purge, the hash fix-up, a first publication into a
  throwaway repository, a repeat and a negative control (S4), then a build of
  the published tree and its six suites.
- **Corrected:** six defects in the publication scripts and their recipe, all
  found by the rehearsal.
- **Decided:** `DG-IP-M`, which commit a release binary names.
- **Prepared:** the public home. The `buchar-lang` organisation exists with
  `buchar-lang.org` as its verified domain, `buchar-lang/buchar` is created
  empty and private, and both `buchar-lang.org` addresses deliver.

The purge, the first publication and the public repository's settings are
the maintainer's and cannot run on a phase branch, because the purge rewrites
every hash in every clone. They move to `OTHER/IP-3`, which inherits this
phase's specification.

## What the rehearsal measured

The maintainer ran the rehearsal in the integration worktree; the agent checked
every result read-only, against the purged private history and the current
one.

- **The purge.** 2 refs kept, 457 deleted. 6 blob ids stripped: the six
  still-reachable rows of `OTHER/IP-1`'s inventory, the 102 MiB one having
  left every ref before. 1,766 commits before and after; 1,690 hashes changed,
  exactly the descendants of the 8 commits that touched a zip, and 76 kept.
  The tip tree and every author, committer and date are unchanged. The largest
  surviving object is 1.9 MiB.
- **The hash fix-up.** 773 citations on 763 lines in 645 files, each line
  differing from its original only in mapped hashes; no text file still names
  a changed commit. Of 707 `**Commit:**` lines, 590 now name a purged commit,
  108 carry no hash, and 9 name no commit of `main`: the seven `OTHER/IP-1`
  found dangling before the purge, and two self-test fixtures. The filter
  specification's three message-replacement keys were re-keyed.
- **The first publication.** Verified and pushed: 1,766 commits. Every
  `Private-Commit:` trailer is distinct and names a private commit; the parent
  structure is preserved; names and both dates are unchanged on every commit
  (`DG-IP-H`); the one identity is the `DG-IP-I` address. 1,759 messages are
  the private one plus the trailer, 3 are the `DG-IP-E` replacements, and 4
  differ only in a cited hash the engine re-pointed to the right public commit.
  The tip tree is the private tip minus exactly the withheld paths, 40 of them,
  none under `tests/`. The report listed 13 messages for reading by keyword.
- **The repeat** gave the same public tip with no new commit. **The negative
  control** - one more withheld path - was refused by the ancestor guard with
  exit status 1, and the public tip did not move.
- **The published tree.** A fresh clone of the rehearsal's public repository
  built Stable, generated, built Dev, and passed the six suites under `parity`
  with no failure: BUCHAR 210 frontend and 1,902 compile cases, PASCALLI 93 and
  379, BUBAS 33 and 152. The tree stayed clean. `bucle --version` printed
  `0.1.197`, build `1766`, commit `b79aec8c1e`.

The engine also rewrites an abbreviated hash cited in a commit message, within
the same pass: four private messages in the purge, and their public
counterparts in the publication. Each now names the right commit of its own
history.

## What the rehearsal corrected

- `purge.py` handed `git-filter-repo` a relative ids file after changing into
  the mirror, and failed after deleting the refs but before rewriting.
- `sync.py` resolved `--source` and `--work` but not a local `--public`, which
  git then read from inside the sync's clone.
- `sync.py` wrote the publication report only after the push question,
  against `DG-IP-G`; it now writes it first and the question names it.
- The README's setup ran the self-tests with the system Python, and they never
  import the engine, so they passed where no engine was installed. The setup
  now runs them with the venv's Python and prints the engine's version.
- `purge.py --dry-run` skipped the engine check its docstring says it runs; it
  now runs it.
- The rehearsal recipe did not remove the mirror's `origin`. Until the private
  repository is archived, a push from the mirror would reach it; the recipe now
  removes the remote and checks.

## Decision

`DG-IP-M` (`docs/decisions/build.md`), resolved on 2026-11-19 as **(C)**: a
release binary keeps the private hash, and the `Private-Commit:` trailer links
it to the public commit. The rehearsal showed that the version, the build
number and the release number are the same on both sides and only the hash
differs. It also showed that a public clone cannot build the installer image,
whose provider packs come from withheld sources. `docs/cli/version.md` tells
the reader how to find the public commit.

## What changed in the tree

| File | Change |
| --- | --- |
| `src/scripts/windows/publish/purge.py` | the ids file resolved before the change of directory; the engine check in a dry run |
| `src/scripts/windows/publish/sync.py` | a local `--public` resolved; the report written before the push question |
| `src/scripts/windows/publish/README.md` | the setup checks the engine; the rehearsal removes the mirror's `origin` |
| `docs/decisions/build.md` | `DG-IP-M` |
| `docs/cli/version.md` | *A release names a commit of the development repository* |
| `docs/references/phases/other-ip-3.md` | the successor's specification, inherited from this phase's |
| `docs/todo.md` | the queue entry and the wave table moved to `OTHER/IP-3` |

## Validated

- The rehearsal, as measured above, and the six suites built from the
  published tree.
- The publication self-tests: 19 passed, with the pinned engine installed;
  the engine check refuses under a Python without it.
- `python tests/docs/validate_agent_docs.py`, `check_doc_closure.py`,
  `check_shipped_commands.py` and `decision_routes.py --check`: OK.

## Remaining risk

- **Four corrections have not run yet.** The report before the push question,
  the setup's engine check, the dry run's engine check and the recipe's
  `origin` guard were made after the rehearsal step that would exercise them
  (the guard was run by hand). They first run in `OTHER/IP-3`, which uses the
  merged scripts.
- **The rehearsal's hashes are not the real run's.** `main` moves before the
  purge, so its map and its public tip differ; only the method carries over.
