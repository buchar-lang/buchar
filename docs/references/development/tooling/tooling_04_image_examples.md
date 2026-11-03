<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 4 - BUCHAR examples -> installer image

## A. Content half (agent, phase worktree, Dev)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
# <bundle>: basic | physics | math | symbolic | data | pde
# <name>: example folder; list: Get-ChildItem examples/buchar/<bundle> -Directory -Name
python tests/examples/check_examples.py --build dev --filter <bundle>/<name>  # [M] iterate on one example; rewrites its results/
python tests/examples/check_examples.py --build dev  # [M] all examples, every config, present mode
python tests/docs/render_snippet_docs.py  # [M] example pages quote results/
python tests/docs/render_snippet_docs.py --check  # [M] pages current
```

Example or bundle added/removed (a DG-INSTALL-1-H change: gate first):

```powershell
# (edit) tests/docs/shipped_docs.py: RENDERED_PAGES (+ EXAMPLE_BUNDLES for a bundle)
# (edit) tests/packaging/image_baseline_buchar.txt: add/remove the image paths
python tests/docs/shipped_docs.py --list --what examples  # [O] confirm the shipped set
python tests/docs/check_doc_closure.py  # [R] links/anchors/assets resolve
python tests/docs/check_shipped_commands.py  # [R] no repo-only commands
python tests/docs/scan_doc_constructs.py  # [R] only allowlisted Markdown
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R] renders in memory
```

Close:

```powershell
python tests/docs/check_license_headers.py  # [R] headers on new files
python tests/runtime/check_reproducible_paths.py --tracked  # [R] no machine paths in consoles/pages
python tests/docs/validate_agent_docs.py  # [M]
# then sheet 2 closing sequence, sheet 3 merge
```

## B. Publication half (maintainer, clean release worktree, Stable)

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
$env:BUCLE_BUILD = "stable"
git status --short  # must print nothing
git log --oneline -1  # the commit to ship
cmake --preset llvm-mingw-release-stable  # reconfigure: regenerates install rules
cmake --build --preset build-llvm-mingw-release-stable
```

Freshness gates:

```powershell
python tests/harness/test.py idempotence --build stable  # [M] submitted sources current
python tests/examples/check_examples.py --build stable  # [M] results/ rewritten byte for byte
python benchmarks/generate_content.py --check  # [M] benchmark content current
python tests/docs/render_snippet_docs.py --check  # [M] generated pages current
git status --short  # must print nothing, else fix in a phase
```

Stage and audit:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [M] out/docs/html-<product>, which the images install
python tests/packaging/install_set.py  # [M] no "missing:" lines
python tests/packaging/install_set.py --list --component examples  # [O] what the examples component holds
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] stage, audit, package, record
$v = (Get-Content (Get-ChildItem out/package/*-release.json | Sort-Object LastWriteTime | Select-Object -Last 1).FullName -Raw | ConvertFrom-Json).version  # the version release.py just recorded
# $v = "0.1.0" 
# <bundle>: basic | physics | math | symbolic | data | pde
Get-ChildItem out/install/$v-buchar/examples/buchar/<bundle> -Name  # [O] eyeball the new example
python tests/packaging/check_sandbox_install.py  # [R] install/use/uninstall in Windows Sandbox
```

Audit fails on `image_baseline_buchar.txt` and every difference is intended:

```powershell
python tests/packaging/check_install_image.py --image out/install/$v-buchar --write-baseline  # never from an image without oneMKL
git diff tests/packaging/image_baseline_buchar.txt  # review; commit it in a phase, restart from a clean commit
```
