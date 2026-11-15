<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 7 - Cross-language benchmarks -> web export

Chain: `run.py --record` -> `results/<machine>.json` -> `generate_content.py` ->
`content/` -> `render_snippet_docs.py` -> page -> `web_export.py`.
Needs NumPy; C++ compiler is read from the tree's `CMakeCache.txt` (`--cxx` otherwise).

## A. Adding or changing a benchmark (agent, phase worktree, Dev)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
# <name>: chudnovsky | dijkstra | heat2d | interpreter | knucleotide | lu | mandelbrot | matmul | nbody | spectralnorm | symbolic_jacobian
# <small-size>: chudnovsky --digits 1000 | dijkstra --sizes 100 | heat2d --sizes 100 | interpreter --sizes 10000 | knucleotide --lengths 100000 | lu --sizes 100 | mandelbrot --sizes 200 | matmul --sizes 100 | nbody --steps 1000 | spectralnorm --sizes 100 | symbolic_jacobian --sides 22
python benchmarks/cross_language/<name>/run.py --build dev <small-size>  # [R] iterate; every lane must agree
python benchmarks/cross_language/<name>/run.py --build stable <small-size>  # [R] both trees agree
python benchmarks/cross_language/<name>/run.py --build dev --trials 10 --record ultra5-238v  # [M for a new page] dirty record - re-recorded at release
python benchmarks/generate_content.py  # [M] draw content/ from records
python benchmarks/generate_content.py --check  # [M] content current
python tests/docs/render_snippet_docs.py  # [M] render benchmark pages
python tests/docs/render_snippet_docs.py --check  # [M]
python tests/docs/render_snippet_docs.py --self-test  # [R] negative controls
python tests/docs/test_render_snippet_docs.py  # [R] unittest
```

New page: (edit) master under `docs/languages/buchar/authoring/benchmarks/cross_language/`,
method master table, `benchmarks/cross_language/README.md`, `shipped_docs.py`,
`image_baseline_buchar.txt`, tooling reference row. Then:

```powershell
python tests/docs/shipped_docs.py  # [R] counts
python tests/docs/check_doc_closure.py  # [R]
python tests/docs/check_shipped_commands.py  # [R]
python tests/docs/scan_doc_constructs.py  # [R]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --self-test  # [R]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [R] copies figures beside pages
python tests/docs/check_rendered_image.py --stage  # [R]
python tests/docs/check_license_headers.py  # [R]
python src/scripts/windows/packaging/web_export.py --build dev --out out/web-export --replace  # [R] preview export
python tests/packaging/check_release_current.py --build dev --export-root out/web-export  # [R] figures exported unchanged
# <program.exe>: a built lane: local/tmp/benchmarks/<name>/buchar/<lane>.exe or local/tmp/benchmarks/<name>/cpp/<lane>.exe (run.py builds them)
# <size>: one size the benchmark accepts, e.g. the number in its <small-size>
# <trials>: repetitions inside the program, e.g. 3
python src/scripts/windows/profiling/sample_profile.py --build dev -- <program.exe> <size> <trials>  # [O] explain a gap
python tests/docs/validate_agent_docs.py  # [M]
# then sheet 2 closing sequence, sheet 3 merge
```

## B. Re-recording for a release (reference machine, clean worktree, Stable)

Same machine name as the existing records (two records = refused). Machine idle.
Record everything first, render after (pages would make later records dirty).

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>  # or a phase worktree branched from the release baseline
git status --short  # must print nothing
cmake --build --preset build-llvm-mingw-release-stable
Get-ChildItem benchmarks/cross_language/*/results -Name  # confirm the machine name
$machine = "ultra5-238v"
$benchmarks = Get-ChildItem benchmarks/cross_language -Directory |
  Where-Object { Test-Path (Join-Path $_.FullName "run.py") }  # every benchmark folder, recorded or not
"$($benchmarks.Count) benchmarks: $($benchmarks.Name -join ', ')"  # confirm the list
$failed = @()
$benchmarks | ForEach-Object {
  python "benchmarks/cross_language/$($_.Name)/run.py" --build stable --trials 10 --record $machine
  if ($LASTEXITCODE -ne 0) { $failed += $_.Name }
}   # [M] every benchmark, default (full) sizes
if ($failed) { Write-Error "NOT recorded: $($failed -join ', ') - stop, investigate" } else { "all $($benchmarks.Count) recorded" }
python benchmarks/generate_content.py  # [M] content/ from the new records
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py  # [M] pages
python tests/docs/render_snippet_docs.py --check  # [M]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R]
python tests/docs/validate_agent_docs.py  # [M]
git status --short  # records + content + pages = the change to commit
```

A lane WRONG/FAILED -> no record written; investigate, never edit a record.
Commit and merge the records (sheets 2-3), then release from the commit that carries them.

## C. Publication half (maintainer, clean release worktree, Stable)

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
$env:BUCLE_BUILD = "stable"
git status --short  # must print nothing
cmake --preset llvm-mingw-release-stable  # [M] reconfigure: records this commit and the version $v
cmake --build --preset build-llvm-mingw-release-stable
python tests/harness/test.py idempotence --build stable  # [M]
python tests/examples/check_examples.py --build stable  # [M]
python benchmarks/generate_content.py --check  # [M] benchmark gate
python tests/docs/render_snippet_docs.py --check  # [M]
git status --short  # must print nothing
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1
python tests/packaging/install_set.py  # [M] no "missing:"
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] record
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # [M] the version the configure fixed (sheet 00); release.py printed the same
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json --replace             # [M] export incl. pages + figures
# site: import_export.py <export> --replace; import_export.py --verify $v; build_site.py --unpinned $v  (in <buchar-lang>)
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
python tests/packaging/check_release_current.py --build stable --site <buchar-lang>  # [M] records clean, current, figures = content
```
