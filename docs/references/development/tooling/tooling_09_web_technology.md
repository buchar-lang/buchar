<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 9 - Technology pages (`docs/technology/`) -> web export

Hand-written, no master. Architecture only: no source excerpt, no repository
path (DG-WEB-6-B) - only commands are machine-checked, the rest is on you.

## A. Content half (agent, phase worktree)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
# (edit) docs/technology/<page>.md
python tests/docs/check_doc_closure.py  # [R] links/anchors resolve inside the shipped set
python tests/docs/check_shipped_commands.py  # [R] no repo-only paths in commands
python tests/docs/scan_doc_constructs.py  # [R] allowlisted Markdown
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R] render in memory
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [R] real render
python tests/docs/check_rendered_image.py --preview  # [R] read it in a browser from out/docs/preview-buchar
python tests/runtime/check_reproducible_paths.py --tracked  # [M if the page quotes a command/diagnostic]
```

Page added/removed (DG-INSTALL-1-H change: gate first):

```powershell
# (edit) tests/docs/shipped_docs.py RENDERED_PAGES + REASON; tests/packaging/image_baseline_buchar.txt
python tests/docs/shipped_docs.py --list  # [O] confirm the set
# then repeat the checks above
```

Preview in the export layout, then close:

```powershell
python src/scripts/windows/packaging/web_export.py --build dev --out out/web-export --replace  # [R] preview export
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
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
python tests/harness/test.py idempotence --build stable  # [M] freshness gates ...
python tests/examples/check_examples.py --build stable  # [M]
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py --check  # [M]
git status --short  # ... must print nothing
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1
python tests/packaging/install_set.py  # [M] no "missing:"
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] record
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # [M] the version the configure fixed (sheet 00); release.py printed the same
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json --replace             # [M] re-renders docs incl. technology
# site: import_export.py <export> --replace; import_export.py --verify $v; build_site.py --unpinned $v  (in <buchar-lang>)
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
python tests/packaging/check_release_current.py --build stable --site <buchar-lang>  # [M]
```
