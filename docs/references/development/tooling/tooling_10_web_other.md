<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 10 - Other web-export content

| Export section | Source | Part |
| --- | --- | --- |
| `buchar/docs/` user, reference, CLI, how-to, legal pages; AI guide | masters (AI guide + 3 user pages) or hand-written | A |
| `identity/` web artwork | `graphics/web/` | B |
| `identity/licenses/` | `licenses/` as the build stages it | C |
| `buchar/release/` record, checksums, editor downloads, winget | `release.py` | D |
| `tools/buchar_lexer.py` standalone Pygments lexer | `tests/docs/buchar_lexer.py`, written by `web_export.py` itself | Export |

## A. Pages and the AI guide (agent, phase worktree)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
# <suite>: frontend | compile
# <case>: case folder name or suite-relative path; list: Get-ChildItem tests/buchar/cases/<suite> -Recurse -Directory -Name
python tests/harness/test.py run buchar <suite> --strategy parity --case <case> --build dev  # [M if a guide-cited case changed]
python tests/docs/render_snippet_docs.py  # [M if a master changed]
python tests/docs/render_snippet_docs.py --check  # [M]
python tests/docs/check_doc_closure.py  # [R] shipped-docs checks ...
python tests/docs/check_shipped_commands.py  # [R]
python tests/docs/scan_doc_constructs.py  # [R]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [R]
python tests/docs/check_rendered_image.py --stage  # [R] ... end
python tests/runtime/check_reproducible_paths.py --tracked  # [M if a page quotes a command/diagnostic]
python tests/docs/validate_agent_docs.py  # [M] also: guide prose ceiling, keywords, banned phrases
```

## B. Web artwork (agent, phase worktree)

```powershell
# (edit) a logo master SVG
python -m venv out\venv-graphics  # once: the pipeline's environment
out\venv-graphics\Scripts\python.exe -m pip install -r src/scripts/windows/graphics/requirements-graphics.txt  # once: Pillow at its pin
powershell -File src/scripts/windows/graphics/build_icons.ps1  # [M] rasterise -> graphics/icons/, graphics/web/ (Inkscape)
# (copy by hand) VS Code extensions' icon.png if they must change
python tests/editors/check_buchar_syntax.py --build dev  # [R] icon.png equals graphics/web/
git status --short  # review regenerated images
```

## C. Licences (agent, phase worktree)

```powershell
python tests/runtime/check_license_notices.py --build dev  # [M if a file joins sysroot, licenses/ or NOTICE]
python tests/docs/check_license_headers.py  # [R if files were added]
python tests/docs/validate_agent_docs.py  # [M]
# then sheet 2 closing sequence, sheet 3 merge
```

## D. Release section and editor downloads (maintainer, clean release worktree, Stable)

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
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [M] image docs
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar  # [M] nothing rebuilds it on its own
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1  # [M] same
python tests/packaging/install_set.py  # [M] no "missing:"
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] stage, audit, package, editors, record
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # [M] the version the configure fixed (sheet 00); release.py printed the same
# <https-url>: the https URL the installer is published at
python src/scripts/windows/packaging/winget_manifest.py --release out/package/buchar-$v-win-x64-release.json --installer-url <https-url>  # [O] publishable record only
python tests/packaging/test_editor_packages.py  # [O] editor download unittest
```

Signed release instead: `--trust release` on a tree with the signing certificate;
`check_signatures.py` then runs inside `release.py` `[M]`.

## Export, site, proof (maintainer; ends every part A-D)

```powershell
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json --replace   # [M] docs, examples, release/, identity/, tools/, manifest
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
Set-Location <buchar-lang>
# <integration>: the integration worktree (git worktree list)
python tools/import/import_export.py <integration>\out\web-export\$v --replace  # import
python tools/import/import_export.py --verify $v  # every file matches the manifest
out\venv-site\Scripts\python.exe tools/build/build_site.py --unpinned $v  # dev build of the site
Set-Location <integration>
python tests/packaging/check_release_current.py --build stable --site <buchar-lang>  # [M] everything HEAD, clean; downloads = editors/
```
