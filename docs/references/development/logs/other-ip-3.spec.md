<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-3 - the purge into `buchar-dev` (IP-M1)

Specification of a completed phase. Log: `other-ip-3.md` beside this file.
Campaign: `docs/references/phases/other-ip.md`, milestone IP-M1.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: completed 2026-12-12.** *What M1 requires permanently* bound
`OTHER/IP-4`, which closed on the same day; it stays the description of every
sync, whose decisions are `DG-IP-A..O`. Narrowed on 2026-12-11 to IP-M1: steps
1-6 of *The R sequence* and their close-out. Step 7, the first publication, and
S6, the regime, moved to `OTHER/IP-4`, so the purged tree is validated before
anything is pushed to a public host.

This phase inherits `OTHER/IP-2`'s open stages, and through it `OTHER/IP-1`'s.
What it inherits is already decided; it carries out those decisions:
- **the decisions:** DG-IP-A..L in `docs/decisions/legal.md` and
  `process.md`, DG-IP-N and DG-IP-O, and DG-IP-M in `build.md`;
- **the tooling:** `src/scripts/windows/publish/`, with its recipe;
- **the rehearsal:** `docs/references/development/logs/other-ip-2.md`, whose
  measurements are the expected shape of the real run;
- **the measurements and reasons:**
  `docs/references/development/logs/other-ip-1.spec.md` (withheld).

Where this specification and a record differ, the record governs.

**Every rewrite and every push is the maintainer's** (DG-IP-O H-a): the
repository's hook refuses `git filter-repo` to an agent in any clone. The
agent's share is preparing each command, reading each report read-only, the
records, and the drafts. Every sync runs in the integration worktree, with its
`out/venv-publish`.

## What is asked

Carry out the first half of the publication `OTHER/IP-1` decided and
`OTHER/IP-2` rehearsed:
- purge the private history once into `pavelm75/buchar-dev`, archiving
  `pavelm75/buchar` in place;
- re-point every cited hash, and re-create every clone and worktree from
  `buchar-dev`;
- validate the purged tree before any phase lands on it.

Publishing the full filtered history of its `main` as `buchar-lang/buchar`, and
the regime that keeps the public copy honest, are `OTHER/IP-4`'s.

## Before R (the rest of `OTHER/IP-1`'s T0)

- **`OTHER/IP-2` is merged and promoted,** so that the real run uses the
  corrected scripts.
- **The legal review** of `LICENSE`, `TRADEMARKS.md`, the compiler-output
  policy and the two contributor agreements, or a knowing decision to ship
  them as the drafts they say they are. Met on 2026-11-19: the maintainer
  ships the first three as they stand, and withholds the contributor
  agreements until reviewed (`DG-LICENCE-9-A`), which `OTHER/LICENCE-9`
  carries; it must be merged and promoted before step 1.
- **The `buchar-lang` GitHub organisation**, with `buchar-lang/buchar` created
  empty and private. Met on 2026-11-19: the organisation exists, owned by
  `pavelm75`; `buchar-lang.org` is its verified domain, by a DNS TXT record at
  Cloudflare; `buchar-lang/buchar` is empty and private. The website
  repository moved into it as `buchar-lang/website`.
- **`pavel@` and `contact@buchar-lang.org` deliver.** A phase of the
  `buchar-lang` website repository sets them up. `SECURITY.md` and
  `CONTRIBUTING.md` name the second. Met on 2026-11-19: both deliver, and
  `pavel@` is a registered address of `pavelm75`, so GitHub links every public
  commit (DG-IP-I) to that account.
- **S1 re-run on the `main` of the day.** It has moved since `OTHER/IP-1`
  measured it, and the purge's map and the publication report must describe
  what is actually pushed.
- **The kept branches are named.** On 2026-12-11 `main` and `integration` were
  level, and three remote branches were not merged into `integration`:
  `claude/BUCHAR/1-20+21`, `claude/BUCHAR/1-89` and `claude/BUCHAR/3-2R`. Each
  is either named in step 1 as in flight, or left to the archive (`DG-IP-A`).

GitHub's push block is step 7's precondition, and moved with it to
`OTHER/IP-4`.

## S1 re-run (2026-12-11)

Read-only, over `main` at `525cd82d3`, which `origin` held too, with the sync's
own scanners from `publish_common.py`. Merging the planning branch,
`DOCS/UPDATE-49`, adds a few commits, all of them descendants of the archives, so each changes
hash and none changes a count below except by that number.

- **History.** 1,829 commits on `main` (456 merges), 1,832 from every ref. One
  identity. Author dates 2025-08-05 to 2026-12-11, offsets `+0100` and `+0200`
  only.
- **The purge's cost.** The same 6 blob ids as the rehearsal, all reachable
  from `main`: five `.git.zip` versions (51.1 MiB the largest) and the harness
  zip. 8 commits touch them; 1,753 hashes change and 76 stay, the same 76
  `OTHER/IP-2` measured.
- **Objects.** 36,354 unique blobs on `main`, 1.60 GiB. None that stays exceeds
  5 MiB; the largest is `docs/done.md` at 1.9 MiB.
- **Citations.** 704 `**Commit:**` lines, 83 of them `pending`; 612 name a
  commit whose hash changes, and 809 hex tokens in all.
- **The tip.** 12,806 tracked files, 45 withheld: `OTHER/IP-2`'s 40 and
  `OTHER/LICENCE-9`'s five.
- **Since `OTHER/IP-1`'s scope** (`f9c98913d`, 68 commits, 1,040 new published
  blobs): no credential shape, no host path outside `DG-IP-D`'s exceptions,
  and two messages with a report keyword. Both name a mechanism and no value:
  `DOCS/UPDATE-47`'s *counsel-review notes*, files `DG-LICENCE-9-A` withholds,
  and `OTHER/IP-2`'s *empty private repository*.
- **Refs.** 95 local branches, 485 remote-tracking, one Codex checkpoint ref.
  The purge keeps only the branches step 1 names.
- **The tooling.** The 19 self-tests pass under the venv's Python, with
  `git-filter-repo` 2.47.0 as pinned.

## The agent's share

- **Before R, done as `DOCS/UPDATE-49`:** the campaign plan (`other-ip.md`
  and its phases' specifications), the S1 re-run as a read-only scan of
  `main`, the publication self-tests with the venv's Python, and the kept
  branches, `main` and `integration` only (maintainer, 2026-12-12). That
  branch is merged and promoted before step 1, like every other.
- **After R, on a branch the maintainer creates from `buchar-dev`:** the
  close-out below. It is the first phase on the purged history, and the only
  one in its package.

## Two scheduling constraints this phase imposes on everything else

**S5 cannot share a wave with anything.** A rewrite invalidates every commit
hash in the canonical repository and all three worktrees simultaneously, so a
branch in flight beside it loses its base. Work scheduled in the wave before
must be *merged*, not merely finished. This is the same shape as DG-SIGN-1-A -
it belongs to the maintainer and to no column - and it is why the publication
track ends the wave table rather than running through it.

**No release tag may be cut before S5.** `OTHER/SIGN-3` G4 produces a
downloadable release and `DOCS/WEB-1` assumes release tags in two of its
options. A tag created before the rewrite points at a commit that will not
survive it, and a download page written against that tag breaks on the day
the repository goes public. Either the release is tagged after the push, or
the tag is recreated on the rewritten history and the page written against
the second one. DG-IP-F decided it: the first release tag is cut on the public
`main` after the first publication.

## The R sequence (S5)

R is the maintainer's. Each step has a script in `src/scripts/windows/publish/`,
rehearsed in `OTHER/IP-2`, and the agent checks each result read-only. Every
script is deterministic, so a rehearsal and the real run of the same inputs
give the same hashes, and a difference is a finding.

1. **Quiesce.** Every package is merged, and the in-flight phase branches are
   named. Both machines' worktrees are clean. `git bundle create --all` writes
   an offline copy, kept in `buchar-internal/`.
2. **Archive.** Mark `pavelm75/buchar` archived (read-only), under its own
   name. Do not delete it: it is the only place where the pre-purge hashes
   still resolve. Being archived, it refuses every push, including one from a
   clone that was missed in step 6.
3. **Replace.** Create an empty private `pavelm75/buchar-dev` with no README,
   licence or `.gitignore`, so the first push needs no force. Branch rules,
   secrets, deploy keys and webhooks are re-created there.
4. **Purge.** Run the purge script on a fresh mirror clone of the archive,
   with the mirror's `origin` removed first. It
   deletes the zip blobs by id with `--prune-empty never`, so the commit count
   and every `0.1.N` stay the same, and keeps only the branches named in step 1.
   It writes the old-to-new hash map next to the bundle.
5. **Fix-up.** `fixup_hashes.py` applies the map to every tracked file that
   cites a hash (rehearsal: 773 citations in 645 files), its own filter
   specification included, as working-tree edits on `integration`. The
   maintainer commits them, and they are promoted as usual. The engine already
   rewrites an abbreviated hash cited in a commit message, within the same pass
   (rehearsal: four messages); the tracked files are the part the map is
   applied to afterwards.
6. **Push and re-clone.** Push the kept branches to `pavelm75/buchar-dev`.
   Then re-create every clone and worktree on both machines from it. **Never
   push from an old clone**: that would upload the blobs and the old history
   again.
7. **First publication.** `OTHER/IP-4`'s, after this phase's close-out
   (`other-ip-4.spec.md` beside this file).

**Windows PowerShell 5.1** shows a refusal on stderr as a `NativeCommandError`,
writes UTF-16 through `Tee-Object` and `>`, and may hold back a prompt piped
through `Tee-Object`.

## What M1 requires permanently

- **Determinism.** The same private `main` and the same filter specification
  always give the same public commits, so the identity rewrite (DG-IP-I) is
  applied by every sync, not only the first. Dates pass through unchanged
  (DG-IP-H).
- **A link to the private commit.** Every public commit carries a
  `Private-Commit: <hash>` trailer. A `**Commit:**` line in a published log
  names a private hash, and `git log --grep` on the trailer finds its public
  counterpart. Empty commits are kept, so `0.1.N` is the same number on both
  sides. A release binary names a private hash too (DG-IP-M).
- **A one-way flow.** No pull request is merged on GitHub. The maintainer
  applies an accepted contribution privately, under the CLA, and the next sync
  publishes it.
- **Dangling links are expected.** A published file that links to a withheld
  one is accepted, and the public `README.md` explains why.
- **Every sync runs the scans**: withheld paths, host paths, blob sizes and
  message content, over the new public commits.

## Stages

Ordered by dependency. S1-S3 were `OTHER/IP-1`'s and S4 `OTHER/IP-2`'s.

* **S5 - the purge and the push to `buchar-dev`.** Maintainer only: steps 1-6
  of *The R sequence*.
* **S5C - the close-out.** The agent, on the first branch from `buchar-dev`:
  - read-only checks of the purge against its map and the rehearsal's
    measurements: commit count and dates unchanged, no stripped blob reachable,
    the kept refs exactly the ones named;
  - no tracked text file names a commit the map changed, and the
    `**Commit:**` lines resolve as `OTHER/IP-2` measured;
  - this phase's log, with the fix-up commit's hash.

  The maintainer then runs the package scope in the re-created integration
  worktree, which is this phase's *Validation*.

S6, the regime, is `OTHER/IP-4`'s.

## What this phase must not do

Not reopen a gate `OTHER/IP-1` or `OTHER/IP-2` resolved; a change to one is a
new gate. Re-open `DG-LICENCE-B`'s choice of a filtered history, or its finding that the
agent policy files and phase logs are an asset. Its premise that the public
repository is the development repository is revised by the maintainer's
direction of 2026-11-18, and that is the only part reopened. Publish before the
provenance question `DG-LICENCE-C` closed is closed. Run any ref-writing or
remote-writing command from an agent worktree - every one of S5 is the
maintainer's, and the repository's Git safety rules admit no exception for a
publication; under DG-IP-O even a rehearsal rewrite is the maintainer's, and a
rehearsal clone is never pushed. Delete the pre-rewrite record
before the rewritten one is verified, or delete the archived `pavelm75/buchar`
at all.

## Validation

Measurement, before and after. The before-state is `OTHER/IP-1`'s S1, re-run
on the `main` of the day (it has moved since); the after-state is the same
scans over the rewritten clone, the sync's own refusals and report, and the
checks the rehearsal ran (`other-ip-2.md`).

```powershell
# the junk-blob inventory, largest first
git rev-list --objects --all |
  ForEach-Object { $_ -split ' ',2 } | Out-Null   # see S1 script
git cat-file --batch-all-objects --batch-check='%(objectsize) %(objectname)'

# host paths in tracked files, at the tip. BUCLE/REPRO-2 owns this scan;
# the blob-level half below is still this phase's, because a checker over
# the working tree cannot see a path that only an old commit carries.
python tests/runtime/check_reproducible_paths.py --tracked

# the withheld paths, over every commit rather than the tip
git log --all --diff-filter=A --name-only --pretty=format:

# the published tree still builds
cmake --preset llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

Acceptance: no object over 5 MiB; no host path at the tip outside DG-IP-D's
exceptions, which publish historical ones as they are; zero withheld paths in
any commit; every commit date unchanged (DG-IP-H), with the commit count
unchanged; the two new checkers pass; and the rewritten tree configures,
builds and passes the six language suites. The last matters more than it
looks - it is the only evidence that DG-IP-B's withholding did not remove
something the build needs.

## Remaining risk

- **A rewrite is irreversible once pushed.** The archived `pavelm75/buchar`
  and the offline bundle are the recovery path (DG-IP-A).
- **A published history cannot be unpublished.** Anything that survives the
  filter and reaches a public host may be cloned, cached and indexed within
  minutes. The rehearsal was the place a mistake was cheap.
- **The content scan can only find what it is asked for.** A pattern list
  finds host paths and known token shapes; it does not find a sentence in a
  log that discloses something by meaning rather than by form. Reading the
  published document set is the only answer, and it is expensive.
- **Three of `OTHER/IP-2`'s corrections first run here:** both engine checks
  and the recipe's `origin` guard. The fourth, the report before the push
  question, first runs in `OTHER/IP-4`.
- **M1 is a standing obligation.** A sync skipped after a promotion leaves
  the public copy stale, not wrong. A filter specification changed without care
  can produce public commits that do not descend from the previous tip, and
  the ancestor guard refuses those rather than publishing them. Recovering then
  means a deliberate force-push to a public repository.
- **An old clone can undo the purge.** A clone or worktree that predates step 6
  of *The R sequence* still holds the blobs and the old history. Its `origin`
  is the archived repository, which refuses the push, so the danger is a
  remote re-pointed by hand to `buchar-dev`. Re-cloning everywhere is the
  guard.
- **A withheld path is refused only if the filter names it.** A sensitive new
  document no rule foresaw passes every refusal; the publication report is the
  prompt to read it, and its confirmation is the maintainer's.
