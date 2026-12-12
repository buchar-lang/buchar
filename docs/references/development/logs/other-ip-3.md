<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# OTHER/IP-3 - the private history purged into `buchar-dev`, and checked

**Commit:** `ea234482` (2026-12-12)

**Kind:** other-maintenance

**Features:** none

IP-M1 of the publication campaign. The maintainer ran steps 1-6 of the
specification's *R sequence* on 2026-12-12: the offline bundle, the archive of
`pavelm75/buchar` in place, the empty private `pavelm75/buchar-dev`, the purge,
the hash fix-up and its promotion, the push, and the re-clone. The agent
checked every result read-only and closed the phase on the first branch from
`buchar-dev`.

- **Purged:** the six archive blobs `OTHER/IP-1` inventoried, from every commit
  of the two kept branches, `main` and `integration`. Every other ref was left
  to the archive (`DG-IP-A`).
- **Re-pointed:** every cited commit hash in the tracked tree, by the fix-up
  commit `ea234482a`.
- **Corrected:** a self-test the purge made false, and a host path in a
  self-test fixture.

The first publication and the public regime are `OTHER/IP-4`'s, which the
specification, `docs/references/phases/other-ip-3.md`, still binds.

## What the purge measured

Each check compares the purged mirror, or the clone of `buchar-dev`, with the
pre-purge history.

- **The purge.** 2 refs kept, 483 deleted. 6 blob ids stripped, the same six
  as the rehearsal. 1,832 commits on each kept branch before and after; 1,756
  hashes changed and 76 kept, the 76 `OTHER/IP-2` measured. The tip tree is
  unchanged, and so are every author, committer and date and every commit's
  number of parents, in order. The largest object is 1.9 MiB, and the mirror
  passes `git fsck --connectivity-only`.
- **The offline copy.** The bundle of every pre-purge ref verifies as a
  complete history, 587 refs, and is kept with the commit map in
  `buchar-internal/`.
- **The hash fix-up.** 813 citations in 673 files, on 803 lines. Every changed
  line differs from its original only in hashes, and each one is the map's
  image of the old hash at the same length. No tracked text file still names a
  commit the map changed. The filter specification's three message-replacement
  keys were re-keyed, and the self-test that reads their commits passes.
- **`**Commit:**` lines.** 736 in the tracked tree: 615 name a commit of
  `main`, 112 carry no hash, and 9 name none - the seven `OTHER/IP-1` found
  dangling before the purge (`buchar-dim3`, `-dim5`, `-dim6`, `-dim7` and
  three `unclassified-buchar-*` logs) and two self-test fixtures. That is the
  shape `OTHER/IP-2` measured; none of the seven resolved before the purge
  either, so the fix-up could not repair them.
- **`buchar-dev`.** `main` and `integration` at `ea234482a`, 1,833 commits:
  the 1,832 purged ones and the fix-up. No commit adds a `.zip` file, none of
  the six stripped ids is present, and the canonical clone, the integration
  worktree and the agent worktree on this machine were re-created from it. The
  pre-purge clone and worktrees were moved aside, not deleted.

Two hazards of the run itself, for `OTHER/IP-4`'s:
- Steps 1-4 ran with the output folder set to the integration worktree. The
  mirror, the bundle and the map were moved to `buchar-internal/` before the
  fix-up, and nothing else was affected: the scripts are identical in every
  worktree of one commit.
- Windows PowerShell 5.1's `>` wrote `fixup-diffstat.txt` as UTF-16, as the
  specification warns.

## What changed in the tree

| File | Change |
| --- | --- |
| 673 tracked files | the hash fix-up, commit `ea234482a`, `publish_spec.json` included |
| `src/scripts/windows/publish/test_publish.py` | a name the purge stripped must now be absent from the history, and every other withheld entry present (maintainer's choice, 2026-12-12); the host-path fixture uses a placeholder root |
| `docs/references/phases/other-ip-3.md` | the status line: closed, still binding `OTHER/IP-4` |
| `docs/todo.md` | the queue entry and the wave table's R row removed |

The self-test change is the one deviation from the specification, which did
not foresee it. On `buchar-dev`, `test_every_withheld_entry_names_history`
failed for `.git.zip` and `pascalli_harness_patch_bucle_v2.zip`: they stay
withheld, but no commit holds them any more. The test now asserts their
absence, so a commit made from a pre-purge clone fails it. Run against the
pre-purge clone, the new assertion names both.

The fixture spelled the directory holding the worktrees, which
`check_reproducible_paths.py --tracked` refuses. It had since `OTHER/IP-1`
added it; the test means the same with any drive-rooted root.

## Validated

- The purge and the fix-up, as measured above.
- `python src/scripts/windows/publish/test_publish.py`: 19 passed.
- `python tests/runtime/check_reproducible_paths.py --tracked`: no tracked
  file states a refused root, 12,813 scanned.
- `python tests/docs/validate_agent_docs.py` and
  `python tests/docs/decision_routes.py --check`: OK.

The package scope on the purged tree - Dev and Stable builds and the six
suites under `parity` - is the maintainer's, in the re-created integration
worktree, and nothing lands on `buchar-dev` before it passes.

## Remaining risk

- **The second machine.** Its clones are re-created from `buchar-dev` by the
  maintainer; this phase checked only the first.
- **The pre-purge clones still exist.** Their `origin` is the archived
  repository, which refuses a push; a remote re-pointed by hand to
  `buchar-dev` would upload the old history again. They go once the package
  scope passes.
- **Seven `**Commit:**` lines name no commit**, as before the purge.
