<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 5 - Documentation -> installer image

## A. Content half (agent, phase worktree)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
```

Master changed (AI guide, getting_started, coming_from..., diagnostics_and_pitfalls, by-example/error/example/benchmark pages), or a case a guide cites:

```powershell
# <suite>: frontend | compile
# <case>: case folder name or suite-relative path; list: Get-ChildItem tests/buchar/cases/<suite> -Recurse -Directory -Name
python tests/harness/test.py run buchar <suite> --strategy parity --case <case> --build dev  # [M] cited case passes
python tests/docs/render_snippet_docs.py  # [M] regenerate pages
python tests/docs/render_snippet_docs.py --check  # [M] current
```

Page added/removed (DG-INSTALL-1-H change: gate first, unless the page is of a family the table admits - book, error, example, benchmark):

```powershell
# (edit) tests/docs/shipped_docs.py: RENDERED_PAGES + REASON
# (edit) tests/packaging/image_baseline_buchar.txt
python tests/docs/shipped_docs.py --list  # [O] shipped set, reading order
python tests/docs/shipped_docs.py --reasons  # [O] why each page ships
```

Error page added (one documented diagnostic code):

```powershell
# (edit) docs/languages/buchar/authoring/errors/<code>_master.md: coded compile-error snippet, case-diagnostic, compile-pass repair
# (edit) languages/buchar/diagnostics/buchar_diagnostics.json: "documented": true
# (edit) shipped_docs.py RENDERED_PAGES; image_baseline_buchar.txt: errors/<code>.html and markdown/.../errors/<code>.md
python tests/diagnostics/check_diagnostic_codes.py  # [M] documented == has a master
python tests/docs/render_snippet_docs.py  # [M] page and index row
```

Shipped-docs checks, in order:

```powershell
python tests/docs/check_doc_closure.py  # [R] links/anchors/assets resolve inside the set
python tests/docs/check_shipped_commands.py  # [R] commands a reader can run
python tests/docs/scan_doc_constructs.py  # [R] allowlisted Markdown, sane tables
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R] render in memory
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [R] real render -> out/docs/html-<product>
python tests/docs/check_rendered_image.py --stage  # [R] image layout resolves, Markdown byte-identical
python tests/docs/check_rendered_image.py --preview  # [O] keep out/docs/preview-buchar to read in a browser
```

Renderer, constructs or shell layout changed:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --self-test  # [R]
python tests/docs/scan_doc_constructs.py --write  # [O] out/docs/markdown_constructs.md
```

Close:

```powershell
python tests/runtime/check_reproducible_paths.py --tracked  # [M if a page quotes a command/diagnostic]
python tests/docs/validate_agent_docs.py  # [M]
git diff --check  # [R]
# then sheet 2 closing sequence, sheet 3 merge
```

## B. Publication half (maintainer, clean release worktree, Stable)

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
$env:BUCLE_BUILD = "stable"
git status --short  # must print nothing
cmake --preset llvm-mingw-release-stable  # reconfigure: install rules
cmake --build --preset build-llvm-mingw-release-stable
```

Freshness gates:

```powershell
python tests/harness/test.py idempotence --build stable  # [M]
python tests/examples/check_examples.py --build stable  # [M]
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py --check  # [M]
git status --short  # must print nothing
```

Stage and audit:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [M] each image installs whatever is in its out/docs/html-<product>
python tests/packaging/install_set.py  # [M] no "missing:" lines
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] stage + audit (incl. check_rendered_image --root)
# $v = "<version release.py printed>"
$v = (Get-Content (Get-ChildItem out/package/*-release.json | Sort-Object LastWriteTime | Select-Object -Last 1).FullName -Raw | ConvertFrom-Json).version  # the version release.py just recorded
# $v = "0.1.0" 
python tests/packaging/check_sandbox_install.py  # [R] Sandbox: docs present after install
```

Audit fails on `image_baseline_buchar.txt` (pages added/removed on purpose):

```powershell
python tests/packaging/check_install_image.py --image out/install/$v-buchar --write-baseline
git diff tests/packaging/image_baseline_buchar.txt  # review; commit in a phase; restart
```
