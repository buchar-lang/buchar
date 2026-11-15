<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 6 - BUCHAR examples -> web export

The export copies `examples/buchar/<bundle>/` as committed and re-renders the
example pages. There is no partial export: the tail below always rewrites
everything.

## A. Content half (agent, phase worktree, Dev)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
# <bundle>: basic | physics | math | symbolic | data | pde
# <name>: example folder; list: Get-ChildItem examples/buchar/<bundle> -Directory -Name
python tests/examples/check_examples.py --build dev --filter <bundle>/<name>  # [M] iterate; rewrites results/
python tests/examples/check_examples.py --build dev  # [M] all examples
python tests/docs/render_snippet_docs.py  # [M] example pages quote results/
python tests/docs/render_snippet_docs.py --check  # [M]
# example/bundle added: (edit) shipped_docs.py + image_baseline_buchar.txt, then:
python tests/docs/check_doc_closure.py  # [R]
python tests/docs/check_shipped_commands.py  # [R]
python tests/docs/scan_doc_constructs.py  # [R]
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py --check  # [R]
python tests/docs/validate_agent_docs.py  # [M]
```

Preview of the export (optional):

```powershell
python src/scripts/windows/packaging/web_export.py --build dev --out local/tmp/web-export --replace  # [O] no record: publishable false
python tests/packaging/check_release_current.py --build dev --export-root local/tmp/web-export  # [O] example checks are the evidence; record checks fail by design
```

Then sheet 2 closing sequence, sheet 3 merge.

## B. Publication half (maintainer, clean release worktree, Stable)

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
$env:BUCLE_BUILD = "stable"
git status --short  # must print nothing
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

Freshness gates:

```powershell
python tests/harness/test.py idempotence --build stable  # [M]
python tests/examples/check_examples.py --build stable  # [M] the export copies results/ as committed
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py --check  # [M]
git status --short  # must print nothing
```

Release record, export, site, proof:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [M] release inputs (image docs)
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar  # [M] .vsix
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1  # [M] Pulsar package
python tests/packaging/install_set.py  # [M] no "missing:" lines
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] the record to bind to
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # [M] the version the configure fixed (sheet 00); release.py printed the same
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json --replace             # [M] out/web-export/$v
# <bundle>: basic | physics | math | symbolic | data | pde
Get-ChildItem out/web-export/$v/buchar/examples/buchar/<bundle> -Name  # [O] eyeball the example
```

```powershell
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
Set-Location <buchar-lang>  # site worktree, its own README rules
# <integration>: the integration worktree (git worktree list)
python tools/import/import_export.py <integration>\out\web-export\$v --replace  # import
python tools/import/import_export.py --verify $v  # every file matches the manifest
out\venv-site\Scripts\python.exe tools/build/build_site.py --unpinned $v  # dev build of the site
```

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
python tests/packaging/check_release_current.py --build stable --site <buchar-lang>  # [M] record, export, examples, import all HEAD + clean
```
