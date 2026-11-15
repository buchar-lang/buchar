<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 13 - Editor extensions and plug-ins -> web export

The website's editor downloads are not built from the tree. `release.py` makes
them from the staged image's `editors/` (`editor_packages.py`, DG-WEB-7-A):
one `buchar-<version>-editor-<adapter>.zip` per adapter and the `.vsix` as is.
The record lists them, and `web_export.py` copies them into `release/editors/`.
So every editor download needs a release cut. `web_export.py` refuses a record
that lists no editor download.

## A. Content half (agent, phase worktree, Dev)

Sheet 12, part A: the same adapters, builds and checks. Then sheet 2 closing
sequence, sheet 3 merge.

The `.vsix` and Pulsar package a phase builds stay under `out/`. They are
checks, never the published downloads; part B rebuilds both from the release
commit.

## B. Publication half (maintainer, clean release worktree, Stable)

```powershell
# <integration>: the integration worktree (git worktree list)
Set-Location <integration>
$env:BUCLE_BUILD = "stable"
git status --short  # must print nothing
cmake --preset llvm-mingw-release-stable  # [M] reconfigure: reads the .vsix name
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

Editor inputs, release record, export:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [M] release input: image docs
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar  # [M] the .vsix download's source
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1  # [M] the Pulsar zip's grammar
python tests/packaging/install_set.py  # [M] no "missing:"
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] "editors: 6 downloads, equal to editors/"
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # [M] the version the configure fixed (sheet 00); release.py printed the same
Get-ChildItem out/package/editors -Name  # [O] 5 zips + 1 .vsix
python src/scripts/windows/packaging/web_export.py --build stable `
    --release-record out/package/buchar-$v-win-x64-release.json --replace             # [M] -> out/web-export/$v/buchar/release/editors/
Get-ChildItem out/web-export/$v/buchar/release/editors -Name  # [O] the same six files
python tests/packaging/test_editor_packages.py  # [O] editor download unittest
```

Signed release instead: `--trust release` on a tree with the signing
certificate; `check_signatures.py` then runs inside `release.py` `[M]`.

Site and proof:

```powershell
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
Set-Location <buchar-lang>
# <integration>: the integration worktree (git worktree list)
python tools/import/import_export.py <integration>\out\web-export\$v --replace  # import
python tools/import/import_export.py --verify $v  # every file matches the manifest
out\venv-site\Scripts\python.exe tools/build/build_site.py --unpinned $v  # dev build; Development page links each download
Set-Location <integration>
# <buchar-lang>: the buchar-lang site worktree (its path on this machine)
python tests/packaging/check_release_current.py --build stable --site <buchar-lang>  # [M] "6 editor downloads equal editors/"
```

`check_release_current.py` fails on the editor downloads: `editors/` changed
after the cut, or a `.vsix` or Pulsar package was stale when it was cut.
Rebuild both editor inputs, then rerun from `release.py`.
