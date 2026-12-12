<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-4 - the first publication and the public regime (IP-M2)

Specification of a completed phase. Log: `other-ip-4.md` beside this file.
Campaign: `docs/references/phases/other-ip.md`, milestone IP-M2.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

**Status: completed 2026-12-12**: `buchar-lang/buchar` published, verified
and public. Step 7 of `OTHER/IP-3`'s *R
sequence* and its stage S6, moved here on 2026-12-11.

Inherited, already decided: `DG-IP-F`, `-H`, `-I` and `-J` in
`docs/decisions/legal.md`, `DG-IP-G` in `process.md`, and `DG-IP-O` in
`repository.md`. The publication model, *What M1 requires permanently*, stays
in `other-ip-3.spec.md`, and binds this phase as written there. The commands are the
tracked recipe's, `src/scripts/windows/publish/README.md`, *The real run*.

## What is asked

- **Publish** the full filtered history of `buchar-dev`'s `main` into
  `buchar-lang/buchar`, created empty and private (`DG-IP-J`).
- **Verify** it from a fresh clone, by the checks `OTHER/IP-2` ran.
- **Make it public**, and apply the settings `DG-IP-G` chose.
- **Put the agent-policy rule in force** before the first push.

## Entry conditions

1. **`OTHER/IP-3` is closed.** Every clone was re-created from `buchar-dev`, and
   the purged tree passed the package scope.
2. **This phase's own branch is merged and promoted**, so the policy rule and
   the settings sheet are on the `main` that is published.
3. **GitHub's push block is off.** `pavelm75` keeps its addresses private and
   blocks command-line pushes that expose them. With the block on, GitHub
   refuses the push (`GH007`), because every public commit carries `pavel@`.
   Turn off *Block command line pushes that expose my email*; *Keep my email
   addresses private* may stay on. The rehearsal could not catch this: its
   syncs pushed to a local bare repository.

## The agent's share, before the push

- **The agent-policy rule (`DG-IP-G`).** `AGENTS.md`, *Development and Git
  safety*, gains one rule: never add the public repository as a remote, and
  never push to it. `git_pipeline.md` carries its detail: a publication is a
  maintainer's sync, run after a promotion when they choose and always before a
  release tag, and an agent's share is a dry run into a scratch clone at most,
  with the report handed over. Run `python tests/docs/validate_agent_docs.py`.
- **The settings sheet**, for the maintainer to apply after the flip. Where
  `DG-IP-G` speaks, the sheet follows it:
  - a ruleset on `main`: no force-push, no deletion, pushes by the maintainer
    only;
  - Issues on, triaged into the private queue; Discussions off;
  - pull requests may be opened and are never merged there;
  - no workflow, so no public CI.

  Where it does not, the sheet proposes and the maintainer decides when
  applying, as settings rather than gates: the description and topics; the
  website field, `https://buchar-lang.org`; a social preview from
  `graphics/web/`; the wiki and projects off; GitHub's private vulnerability
  reporting off, because `SECURITY.md` names the one channel.
- **The verification checklist**, read-only, from `other-ip-2.md`'s
  measurements.
- **The SuperLU pack script's Dev check.** On the integration worktree
  re-created by `OTHER/IP-3`, `build_superlu_provider.ps1` with its default
  `-Build dev` fetched and built SuperLU and only then failed: `out/generated/`
  was empty, so the Dev configure skipped every frontend and the install rules
  found no `buchar` target. Before fetching anything, the script checks that
  each language's generated parser and lexer sources exist when `-Build dev`
  is chosen, and otherwise stops, naming the regeneration in the generation
  contract's *Before the First Dev Build of a Phase* and `-Build stable` as the
  alternative. Validate both: with `-Build dev` on a tree without
  `out/generated/` it stops at once, and on a generated tree it runs as before.

## The maintainer's share

1. Run the first sync into `buchar-lang/buchar` with `--first --push`,
   unpiped: it writes the publication report, names it, and asks for the first
   twelve characters of the new tip. Read the report first.
2. Hand the agent the public repository's address for the checklist.
3. When the checklist passes, flip the repository public and apply the sheet.

**Windows PowerShell 5.1** shows a refusal on stderr as a `NativeCommandError`,
writes UTF-16 through `Tee-Object` and `>`, and may hold back a prompt piped
through `Tee-Object`.

## The checklist

Read-only, on a fresh clone of the public repository under `local/tmp/`; it is
never pushed from.

- Every public commit carries a distinct `Private-Commit:` trailer naming a
  commit of `buchar-dev`'s `main`, and the parent structure is the private one.
- Names, author dates and committer dates are unchanged on every commit
  (`DG-IP-H`); the one identity is the `DG-IP-I` address.
- No path the filter specification withholds is in any commit; the tip tree is
  the private tip minus exactly the withheld paths.
- The three `DG-IP-E` replacements fired, and every other message is the
  private one plus its trailer, or differs only in a re-pointed hash.
- No object over 5 MiB.
- The public clone configures, builds Stable, regenerates, builds Dev, and
  passes the six suites under `parity` (`OTHER/IP-2` did this on the
  rehearsal's copy; the tree has moved since). `bucle --version` prints the
  private build's version and build number with the public tip's hash, whose
  trailer names the private commit: nothing in the build reads the trailer,
  as `OTHER/IP-2` measured. Only a release, built privately, names the private
  commit (`DG-IP-M`). Corrected on 2026-12-12; this said the public build names
  the private commit.

## What follows

- **The website.** `SITE/LAUNCH-1` gains the public repository: its address,
  `SECURITY.md` as `security.txt`'s `Policy:`, and its `DG-INIT-1-B` revisit
  settled by this one. A handout, not an edit (`other-ip.md`).
- **Records that wait for publication.** `DG-WEB-6-B` and `DG-WEB-7-A`'s
  deferred E3 say they are revisited when the source is public. This phase
  names them in its log for the maintainer to schedule; it does not reopen
  them.

## What this phase must not do

Reopen a gate `OTHER/IP-1` or `OTHER/IP-2` resolved. Push from an agent
worktree, or add the public repository as a remote anywhere. Flip the
repository public before the checklist passes. Delete or un-archive
`pavelm75/buchar`.

## Validation

- The checklist, item by item, with the commit counts and the report's name.
- `python tests/docs/validate_agent_docs.py` and
  `python tests/docs/decision_routes.py --check` after the policy edit.
- After the flip: an anonymous clone succeeds, a push to `main` by any other
  account is refused by the ruleset, and the repository shows no workflow.

## Remaining risk

- **A published history cannot be unpublished.** Anything that reaches a public
  host may be cloned, cached and indexed within minutes; the report is the last
  reading before it does.
- **The content scan finds shapes, not meaning.** A sentence that discloses
  something without matching a pattern is found only by reading.
- **The report before the push question runs for the first time here**
  (`OTHER/IP-2`'s fourth correction).
- **Every later publication is a sync.** One skipped leaves the public copy
  stale, not wrong; a filter specification changed without care is refused by
  the ancestor guard, and recovering means a deliberate force-push to a public
  repository.
