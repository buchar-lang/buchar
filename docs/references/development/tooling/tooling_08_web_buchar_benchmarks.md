<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 8 - BUCHAR benchmarks (linear_solve) -> web export

One `--record` runs speed + accuracy + quality; it refuses `--mode`, `--lanes`, `--repeats`.
oneMKL lane is optional on the page (DG-WEB-4-A); recording without it drops the lane.

## A. Explore / change (agent, phase worktree, Dev)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build dev  # SuperLU pack + preset reconfigure (once)
python benchmarks/buchar/linear_solve/run.py --build dev --mode speed --sizes 40,80  # [O] explore one mode
python benchmarks/buchar/linear_solve/run.py --build dev --mode accuracy --sizes 40,80 --max-iterations 2000  # [O]
python benchmarks/buchar/linear_solve/run.py --build dev --onemkl --sizes 40,80  # [O] with the oneMKL lane
python benchmarks/buchar/linear_solve/run.py --build dev --sizes 40,80 --json local/tmp/ls.json  # [O] rows as JSON
```

Changed the benchmark or its page: record (dirty, re-made at release), draw, render, validate:

```powershell
python benchmarks/buchar/linear_solve/run.py --build dev --onemkl --sizes 20,40,80,160 --max-iterations 2000 --record ultra5-238v  # [M]
python benchmarks/generate_content.py  # [M]
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py  # [M]
python tests/docs/render_snippet_docs.py --check  # [M]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R]
python tests/docs/validate_agent_docs.py  # [M]
# then sheet 2 closing sequence, sheet 3 merge
```

## B. Re-recording for a release (reference machine, clean worktree, Stable)

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
git status --short  # must print nothing
powershell -File src/scripts/windows/providers/build_superlu_provider.ps1 -Build stable -SkipFetch -SkipSuperluBuild  # [M] adapter for Stable (drop the skips on first run)
cmake --build --preset build-llvm-mingw-release-stable
python tests/providers/check_direct_providers.py --build stable  # [R] providers work
python tests/providers/check_onemkl_provider.py --onemkl-root "C:\Program Files (x86)\Intel\oneAPI\mkl\latest"  # [R] oneMKL adapter works
python benchmarks/buchar/linear_solve/run.py --build stable --onemkl `
  --sizes 20,40,80,160 --max-iterations 2000 --record ultra5-238v                      # [M] the published record
python benchmarks/generate_content.py  # [M] tables + iterative/direct/accuracy/quality figures
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py  # [M] linear_solve page
python tests/docs/render_snippet_docs.py --check  # [M]
python tests/docs/validate_agent_docs.py  # [M]
git status --short  # record + content + page = the change to commit
```

Commit and merge (sheets 2-3). Usually done together with sheet 7 B.

## C. Publication half

Identical to sheet 7, part C (freshness gates, release record, `web_export.py`,
site import, `check_release_current.py --site`).
