<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# 12 - Editor extensions and plug-ins -> installer image

Authority: `docs/editors/buchar.md` and `docs/editors/vscode.md` for the
builds; `installer_from_scratch.md` step 5 for the release inputs. Node.js,
which packages the `.vsix`, and the editors the checks run under:
[Editors Toolchain Setup](../editors_toolchain_setup.md).

| Editor | Source | Build | Image path (`editors/`) |
| --- | --- | --- | --- |
| VS Code / VSCodium | `editors/vscode/buchar-language-bu/extension/` | `build_vsix.ps1` -> `out/editors/vscode/*.vsix` | `buchar-language-bu-<version>.vsix` |
| Pulsar | `editors/pulsar/language-buchar/` + the VS Code TextMate grammar | `build_package.ps1` -> `out/editors/pulsar/` | `pulsar/language-buchar/` |
| GNU Emacs | `editors/emacs/buchar-mode.el` | none; `build_package.ps1` byte-compiles a check copy | `emacs/` (source, never `.elc`) |
| Vim / Neovim | `editors/vim/buchar/` | none | `vim/buchar/` |
| Kate, KWrite, Qt Creator | `editors/ksyntaxhighlighting/buchar.xml` | none | `ksyntaxhighlighting/` |
| Notepad++ | `editors/notepadpp/buchar-notepadpp-udl.xml` | none | `notepadpp/` |
| BG (grammar authors) | `editors/vscode/bucle-grammar-bg/`, `editors/notepadpp/bg-*` | `build_vsix.ps1 -Extension bg` | not shipped |

Nothing rebuilds the `.vsix` or the Pulsar package on its own. Install rules
check for both only at install time, so `release.py`'s stage step fails with
the command to run. The `.vsix` file name is read from the extension's
`package.json` at configure time, and that file is not a configure dependency.

## A. Content half (agent, phase worktree, Dev)

```powershell
# <agent-worktree>: your phase worktree, Claude's or Codex's (git worktree list)
Set-Location <agent-worktree>
$env:BUCLE_BUILD = "dev"
# (edit) the adapter under editors/; VS Code and Pulsar share syntaxes/buchar.tmLanguage.json
python tests/editors/check_buchar_syntax.py --build dev  # [M] every adapter, fixtures, icons, $buchar matcher
```

Per editor, after its adapter changed:

```powershell
# <extension>: all | buchar | bg
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension <extension>  # [M if VS Code] -> out/editors/vscode/
# <extension>: all | buchar | bg
powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1 -Extension <extension> `
    -ExtensionsDir local/tmp/vscode-ext -UserDataDir local/tmp/vscode-user                 # [O] clean profile, not yours
code --extensions-dir local/tmp/vscode-ext --user-data-dir local/tmp/vscode-user editors/buchar/fixtures  # [O] look at both fixtures
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1  # [M if Pulsar or the TextMate grammar] -> out/editors/pulsar/
Push-Location out/editors/pulsar/language-buchar; pulsar -p link --dev; Pop-Location  # [O] then: pulsar --dev
vim -Nu NONE -n -i NONE -es -S tests/editors/check_buchar_vim.vim  # [M if Vim] exit 0 = pass
nvim --headless -u NONE -n -i NONE -S tests/editors/check_buchar_vim.vim  # [R if Vim] Neovim
emacs --batch -Q -l tests/editors/check_buchar_emacs.el  # [M if Emacs] ERT suite
powershell -File src/scripts/windows/editors/emacs/build_package.ps1  # [R if Emacs] byte-compiles cleanly -> out/editors/emacs/
# Kate / Notepad++: no build; check_buchar_syntax.py parses both XML files
```

An editor's command is not on `PATH`: its line cannot run. Say so in the phase
report; do not count it as passed.

Extension icon changed (sheet 10 B regenerates `graphics/web/`):

```powershell
Copy-Item graphics/web/extension_icon_buchar_128.png editors/vscode/buchar-language-bu/extension/icon.png  # [M] hand copy
Copy-Item graphics/web/extension_icon_bucle_128.png editors/vscode/bucle-grammar-bg/extension/icon.png  # [M] hand copy
python tests/editors/check_buchar_syntax.py --build dev  # [M] icon.png equals graphics/web/
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1  # [M] an older .vsix keeps the old icon
```

Shipped VS Code extension version changed (`"version"` in its `package.json`):

```powershell
# (edit) tests/packaging/image_baseline_buchar.txt: editors/buchar-language-bu-<new>.vsix
# (edit) docs/editors/vscode.md: the example file names
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar  # [M] new file name
cmake --preset llvm-mingw-release-dev  # [R] the install rules take the .vsix name from configure
```

Editor adapter added or removed (DG-INSTALL-1-J / DG-EDITORS-A: gate first):

```powershell
# (edit) tests/packaging/install_set.py: EDITORS
# (edit) src/scripts/windows/packaging/editor_packages.py: SECTIONS
# (edit) docs/editors/installed_editor_support.md: the adapter's section
# (edit) src/scripts/windows/packaging/buchar_sandbox_gate.ps1: $EditorFiles
# (edit) tests/editors/check_buchar_syntax.py: ADAPTERS
# (edit) tests/packaging/image_baseline_buchar.txt: add/remove the image paths
python tests/packaging/test_editor_packages.py  # [M] one download per adapter, each with an install note
python tests/packaging/install_set.py  # [M] no "missing:" lines
```

`docs/editors/*.md` changed: sheet 5 content half (the installed page ships).

Close:

```powershell
python tests/packaging/test_editor_packages.py  # [R if editor_packages.py or install_set.py changed]
python tests/docs/check_license_headers.py  # [R] headers on new files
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
cmake --preset llvm-mingw-release-stable  # [M] reconfigure: reads the .vsix name into the install rules
cmake --build --preset build-llvm-mingw-release-stable
```

Freshness gates:

```powershell
python tests/harness/test.py idempotence --build stable  # [M]
python tests/examples/check_examples.py --build stable  # [M]
python benchmarks/generate_content.py --check  # [M]
python tests/docs/render_snippet_docs.py --check  # [M]
python tests/editors/check_buchar_syntax.py --build stable  # [R] adapters vs the compiler being shipped
git status --short  # must print nothing, else fix in a phase
```

Build the editor inputs, stage and audit:

```powershell
out\venv-docs\Scripts\python.exe tests/docs/render_html_docs.py  # [M] release input: image docs
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar  # [M] -> out/editors/vscode/, from this commit
powershell -File src/scripts/windows/editors/pulsar/build_package.ps1  # [M] -> out/editors/pulsar/language-buchar/
python tests/packaging/install_set.py  # [M] no "missing:" lines (vscode + editors components)
python src/scripts/windows/packaging/release.py --build stable --trust none --replace-image  # [M] "editors: 6 downloads, equal to editors/"
$v = python src/scripts/windows/packaging/release.py --build stable --print-version  # [M] the version the configure fixed (sheet 00); release.py printed the same
Get-ChildItem out/install/$v-buchar/editors -Recurse -File -Name  # [O] LICENSE, five adapters, one .vsix
python tests/packaging/check_sandbox_install.py  # [R] installs; checks every adapter and that the .vsix maps .bu
```

`release.py` fails its `editors` step: a `.vsix` or Pulsar package is older
than `editors/`. Rebuild it with the two `[M]` editor lines above and rerun
`release.py`. It fails its stage step on a missing `.vsix` or Pulsar grammar:
the same two lines.

Audit fails on `image_baseline_buchar.txt` and every difference is intended:

```powershell
python tests/packaging/check_install_image.py --image out/install/$v-buchar --write-baseline  # never from an image without oneMKL
git diff tests/packaging/image_baseline_buchar.txt  # review; commit it in a phase, restart from a clean commit
```

On a machine with VS Code, the installer's optional *Editor* task runs
`code --install-extension` on the shipped `.vsix`; Sandbox has no VS Code, so
that path is a hand test outside Sandbox (`[O]`).
