<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 1 - Phase start on a fresh branch

## Maintainer: create the branch

```powershell
# <canonical>: the canonical checkout on main (git worktree list)
git -C <canonical> fetch --all --prune  # refresh origin/* refs only
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
# <phase>: <agent>/<PART>/<CODE>; agent: claude | codex; PART: BUCLE | BUCHAR | PASCALLI | BUBAS | DOCS | MSVSC | CLI | OTHER; CODE: from out/docs/phase_index.md
git -C <agent-worktree> switch -c <phase> integration  # new phase branch from integration (G1)
```

## Agent: check the worktree

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
git worktree list  # confirm which worktree this is
git status --short  # must print nothing
git branch --show-current  # <agent>/<PART>/<CODE>, never main/integration
git merge-base --is-ancestor integration HEAD; $?  # True = based on current integration
```

## Agent: regenerate and build Dev

```powershell
$env:BUCLE_BUILD = "dev"  # [M if both trees built] for env-only scripts
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
foreach ($lang in "buchar", "pascalli", "bubas") { & $bucle gen --language $lang }  # [M] stale out/generated otherwise
cmake --build --preset build-llvm-mingw-release-dev  # [M] Dev compiler matching the branch
```

No `bucle.exe` in either tree yet: build `build-llvm-mingw-release-stable` first, use its `bucle.exe` to generate, then build Dev.

## Agent: phase bookkeeping

```powershell
python tests/docs/generate_phase_index.py  # [M] rebuild out/docs/phase_index.md
code out/docs/phase_index.md  # read "Codes in use" - is <CODE> free?
# (edit) add the capped phase entry to docs/todo.md, with its line:
#   **Kind:** feature-implementation | fix | other-maintenance   (DT11)
# (edit) a gate the phase opens: code DG-<CODE>-<letter>, forecast Route (DR4)
# <governing-path>: the file or folder the gate's likely answer would change
python tests/docs/decision_routes.py <governing-path>  # [M if a gate opens] prints the Route
python tests/docs/validate_agent_docs.py  # [M] todo.md changed
```

If the validator reports stale log metadata (DT5):

```powershell
python tests/docs/sync_log_metadata.py --check  # show the pending -> hash repairs
python tests/docs/sync_log_metadata.py  # [M] apply them
python tests/docs/generate_phase_index.py  # [M] index again
python tests/docs/validate_agent_docs.py  # [M] must pass now
```

## Agent: optional baselines

```powershell
# <lang>: buchar | pascalli | bubas | all
# <suite>: frontend | compile | all
python tests/harness/test.py run <lang> <suite> --strategy hardcoded --jobs auto --build dev  # [O] inherited failures
python tests/docs/render_snippet_docs.py --check  # [O] generated pages current
python benchmarks/generate_content.py --check  # [O] benchmark content current
```

Do not run `test.py idempotence` here - it rewrites `languages/<lang>/`.
