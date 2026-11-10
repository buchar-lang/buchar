<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 3 - Merge a phase into integration, validate, promote

## Merge

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
git status --short  # must print nothing
# <phase>: <agent>/<PART>/<CODE>; agent: claude | codex; PART: BUCLE | BUCHAR | PASCALLI | BUBAS | DOCS | MSVSC | CLI | OTHER; CODE: from out/docs/phase_index.md
git merge --no-ff <phase>  # one merge commit per phase (G2)
```

## Regenerate and build both trees

```powershell
$env:BUCLE_BUILD = "dev"
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
foreach ($lang in "buchar", "pascalli", "bubas") { & $bucle gen --language $lang }  # [M] integration's out/generated predates the merge
cmake --build --preset build-llvm-mingw-release-dev  # [M] Dev
cmake --build --preset build-llvm-mingw-release-stable  # [R] Stable, what a release uses
```

## Validate (G3)

```powershell
python tests/harness/test.py run all all --strategy parity --jobs auto --build dev  # [M] all six suites (at least the phase's)
# <lang>: buchar | pascalli | bubas | all
# <suite>: frontend | compile | all
python tests/harness/test.py run <lang> <suite> --strategy hardcoded --jobs auto --build stable  # [R if the phase submitted]
python tests/docs/validate_agent_docs.py  # [M if todo/log/decision home/catalogue/AGENTS conflict resolved by hand; R otherwise]
python tests/harness/test.py idempotence --build dev  # [R] submitted Stable sources current
git status --short  #     must print nothing (idempotence prints OK regardless)
python tests/examples/check_examples.py --build dev  # [R if example output may have changed]
git status --short  #     must print nothing
python benchmarks/generate_content.py --check  # [R] benchmark content current
python tests/harness/test.py diagnose --build dev  # [O] timings; also rewrites Stable trees
```

## Resolve a conflict in a derived or routed file

```powershell
# generated page in conflict (an implementation_status.md, a guide): never hand-merge
git checkout --theirs -- <page>  # take either side; the render rewrites it
python tests/docs/render_snippet_docs.py  # [M] regenerate from the merged catalogue and masters
# <lang>_features.json in conflict: merge by hand - one feature per line, keep both phases' lines
# decision home in conflict: two appended records - keep both
# record added to a deleted file (docs/visions.md): move it to the home this prints
# <governing-path>: the record's **Governs** path, or the file its answer changes
python tests/docs/decision_routes.py <governing-path>
python tests/docs/decision_routes.py --check  # [M] after any of the above
```

Something left changed -> fix forward with a commit on integration.
Validation failed and `main` not moved yet -> `git reset --hard ORIG_HEAD` (the only sanctioned unwind).

## Record the phase hashes in the logs

```powershell
python tests/docs/sync_log_metadata.py --check  # show pending -> hash repairs
python tests/docs/sync_log_metadata.py  # [M] apply
python tests/docs/generate_phase_index.py  # [M] phase index and decision index
python tests/docs/validate_agent_docs.py  # [M] must pass
git add docs/references/development/logs  # stage the repaired logs
# <PART>: BUCLE | BUCHAR | PASCALLI | BUBAS | DOCS | MSVSC | CLI | OTHER
# <CODE>: the phase code, e.g. UPDATE-33 (out/docs/phase_index.md)
git commit -m "DOCS: record <PART>/<CODE> commit hashes, regenerate index"
```

## Promote and publish (G4, G5)

```powershell
# <canonical>: the canonical checkout on main (git worktree list)
git -C <canonical> merge --ff-only integration  # main moves only by fast-forward
git -C <canonical> push origin main
# <integration>: the integration worktree (git worktree list)
git -C <integration> push origin integration
```

`--ff-only` refused -> diagnose with `git log --oneline integration..main`; never retry without the flag.

## Retire the phase branch (G6)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
# <next-phase>: <agent>/<PART>/<CODE>; agent: claude | codex; PART: BUCLE | BUCHAR | PASCALLI | BUBAS | DOCS | MSVSC | CLI | OTHER; CODE: from out/docs/phase_index.md
git -C <agent-worktree> switch -c <next-phase> integration  # frees the old branch
# <canonical>: the canonical checkout on main (git worktree list)
# <phase>: <agent>/<PART>/<CODE>; agent: claude | codex; PART: BUCLE | BUCHAR | PASCALLI | BUBAS | DOCS | MSVSC | CLI | OTHER; CODE: from out/docs/phase_index.md
git -C <canonical> branch -d <phase>  # -d refuses unmerged work
git -C <canonical> push origin --delete <phase>
```
