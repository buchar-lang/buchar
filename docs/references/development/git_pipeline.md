<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Git Pipeline

This page defines how a completed development phase moves from an agent
worktree to the published `main` branch.

It is maintainer-facing. Agents never run any command on this page; agent
obligations are in `AGENTS.md` / `CLAUDE.md` under `Development and Git
safety`, which this page details.

Related references:

* `AGENTS.md` / `CLAUDE.md`, section `Development and Git safety`
* [Python Tooling Reference](python_tooling_reference.md)
* [Regeneration Workflow](regeneration_workflow.md)

## Topology

The repository uses one canonical clone and three additional worktrees. They
share a single object database and a single set of refs.

| Role | Owned branch | Purpose |
| --- | --- | --- |
| Canonical repository | `main` | Pristine reference copy; never edited |
| Agent worktree (Claude) | `claude/<part>/<phase>` | Phase implementation |
| Agent worktree (Codex) | `codex/<part>/<phase>` | Phase implementation |
| Integration worktree | `integration` | Merge, conflict resolution, validation |

Discover the actual paths with `git worktree list`; never assume a filesystem
path. The same layout may exist on more than one development machine, with no
guarantee that the paths agree.

Two consequences follow from the shared object database:

1. A commit created in any worktree is immediately visible to all of them. No
   push, pull, or copy occurs between worktrees. The only network boundary in
   this pipeline is `origin`.
2. A branch may be checked out in exactly one worktree at a time. Git refuses a
   second checkout. Merging *from* a branch checked out elsewhere is permitted;
   only checkout is exclusive.

## Branch Roles

`integration` is the baseline. Every phase branch starts here, every phase
merges back here, and this is the only branch whose history is shaped by
merges.

`main` is the canonical line. It advances only by fast-forward from
`integration` and never receives a merge of its own, so the two branches are
either identical or `main` is strictly behind.

`<agent>/<codebasepart>/<phasecode>` carries exactly one phase. The naming rule
is in `Development and Git safety`, rule 5. A phase branch is never reused and
is retired once promoted.

`archive/*` holds retired snapshots kept for reference. Archive branches are
never merged and never promoted.

## Promotion Rules

**G1 — Phase branches start at `integration`.** Never at `main`, and never at
another phase branch. `integration` is the newest validated baseline; `main`
may lag it.

**G2 — Phase branches merge into `integration` with `--no-ff`.** The merge
commit is the durable record that a phase landed as a unit, and it is what
allows `git revert -m 1 <merge>` to withdraw an entire phase in one operation.
A fast-forward would dissolve the phase into indistinguishable commits.

**G3 — Validation runs in the integration worktree after the merge and before
`main` moves.** Build the release preset and run the language harnesses
required by [Python Tooling Reference](python_tooling_reference.md). Cross-phase
conflicts between the two agents surface here and are resolved here.

**G4 — `main` advances only by `git merge --ff-only integration`.** The flag
cannot create a commit and cannot rewrite history. A refusal is genuine
information: it means `main` holds a commit `integration` does not, which the
workflow forbids. Diagnose with `git log --oneline integration..main` rather
than retrying without the flag.

**G5 — `origin` is the only synchronization channel.** Publish both
`main` and `integration`. `origin/main` is the canonical published line, and
`origin/integration` is the off-machine backup of the merge ledger.

**G6 — Retire the phase branch after promotion.** A branch checked out in a
worktree cannot be deleted, so retirement pairs naturally with creating the
next phase branch in that worktree. Delete with `git branch -d`; the lowercase
form refuses to delete unmerged work and that refusal is the safety check.

**G7 — On multiple machines, create a phase branch once.** Create it on one
machine and publish it with `git push -u`. On the other machine, plain
`git switch <name>` creates the tracking branch automatically, because no local
branch of that name exists yet. Creating the same name on two machines
produces two unrelated branches that will refuse to fast-forward into each
other. An in-progress phase branch must be published to be resumable
elsewhere.

## Command Sequence

Paths below are illustrative; resolve real ones with `git worktree list`.

Stage 1 — start a phase.

```powershell
git -C <canonical> fetch --all --prune
git -C <agent-worktree> switch -c <agent>/<part>/<phase> integration
```

Stage 2 — seal the agent's work. The agent leaves the worktree uncommitted;
the maintainer reviews, stages, and commits. The commit subject begins with
`<part>/<phase>:`, matching `docs/todo.md` and the phase log name.

```powershell
git -C <agent-worktree> diff
git -C <agent-worktree> add -A
git -C <agent-worktree> diff --cached
git -C <agent-worktree> commit
git -C <agent-worktree> push -u origin <agent>/<part>/<phase>
```

Stage 3 — integrate and validate, from the integration worktree.

```powershell
git -C <integration> merge --no-ff <agent>/<part>/<phase>
```

Then build the release preset and run the harnesses in that worktree. On
failure, fix forward with an additional commit on `integration`; do not unwind
the merge once `main` has moved.

Stage 4 — promote and publish.

```powershell
git -C <canonical>   merge --ff-only integration
git -C <canonical>   push origin main
git -C <integration> push origin integration
```

Stage 5 — retire the phase branch.

```powershell
git -C <agent-worktree> switch -c <agent>/<part>/<next-phase> integration
git -C <canonical> branch -d <agent>/<part>/<phase>
git -C <canonical> push origin --delete <agent>/<part>/<phase>
```

## Publication

The public repository, `buchar-lang/buchar`, is derived from this one and is
no part of the pipeline above (`DG-IP-G`, `DG-IP-J`). Every public commit is a
filtered copy of a commit of the private `main`, with a `Private-Commit:`
trailer naming it. Nothing flows back.

- **It is no clone's remote.** No clone or worktree has it as a remote, and
  nothing reaches it except through the sync,
  `src/scripts/windows/publish/sync.py`, whose recipe is that directory's
  `README.md`. `origin` stays the only synchronization channel (G5).
- **The maintainer syncs** after a promotion to `main` when they choose, and
  always before a release tag. A skipped sync leaves the public copy stale,
  not wrong. The sync writes a publication report first, and pushes only after
  the maintainer has read it and typed the first twelve characters of the new
  public tip.
- **An agent's share is a dry run at most.** It prepares the sync's command
  for a scratch directory, the maintainer starts it (`DG-IP-O`), and the agent
  reads the report. An agent never adds the public repository as a remote and
  never pushes to it (`AGENTS.md`, rule 20).
- **A release tag exists only there.** Publishing a GitHub release creates
  `v<version>` on the public commit whose trailer names the release's commit
  (`DG-IP-5-A`); this repository carries no tag.
- **The flow is one way.** A pull request opened on the public repository is
  never merged there. An accepted contribution is applied privately, under the
  contributor agreement, and reaches the public copy with the next sync.
- **There is no public CI.** The private tree is the validated one; each
  publication report names the phase logs new in it, whose validations its
  commits passed.

## Recovery

`git fetch` is always safe: it updates `origin/*` refs only and never touches a
working tree. Prefer explicit `fetch` followed by `merge --ff-only` over `pull`
so nothing merges implicitly.

If Stage 3 validation fails and `main` has not yet moved, running
`git reset --hard ORIG_HEAD` inside the integration worktree returns
`integration` to its pre-merge position. Git sets `ORIG_HEAD` before a merge.
Nothing
is lost because the phase branch still holds every commit. This is the only
destructive command sanctioned by this page, and it is confined to the
integration worktree.

`git reflog` records every position `HEAD` has held for roughly ninety days,
including positions no branch points at. Most apparently lost commits are
recovered with `git reflog` followed by `git branch <rescue-name> <sha>`.

Never force-push a published branch. Where a forced update is genuinely
required, `--force-with-lease` refuses to overwrite work that appeared since
the last fetch.

## Deliberate Omissions

This model has no release branches, no hotfix branches, no version tagging
scheme, and no continuous-integration gate. The project has a single
maintainer, and its public copy is derived by a sync rather than developed in
(see *Publication*), so that ceremony would add process
without adding a check. Revisit this page if the project gains external
contributors, published releases, or automated build gating.
