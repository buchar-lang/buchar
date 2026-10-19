<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Editors Toolchain Setup

How to put the VS Code extension packager on a machine, and how to prove it
works before relying on it. This is a **machine setup** record, not a build
step: nothing in `CMakeLists.txt` reads it, the compiler builds and tests
without it, and `tests/editors/check_buchar_syntax.py` runs on the standard
library alone.

Related references:

* [Documentation Toolchain Setup](documentation_toolchain_setup.md) — the same
  kind of record for the HTML render
* [LLVM-MinGW Toolchain Setup](llvm_mingw_toolchain_setup.md) — the same kind
  of record for the compiler's own toolchain
* [`docs/editors/vscode.md`](../../editors/vscode.md) — building and installing
  the extensions, the reader's page
* [Tooling sheet 12](tooling/tooling_12_image_editor_tools.md) — the commands,
  in order

## What this is for, and what it is not

A `.vsix` is a zip with a manifest. It is not compiled: the BUCHAR extension is
one authored JavaScript file plus declarative JSON, and the BGSYN extension is
declarative only. What turns `editors/vscode/<extension>/extension/` into a
`.vsix` is Microsoft's packager, `@vscode/vsce`, and `vsce` is a Node.js
program. Node.js is therefore the whole toolchain.

**`vsce` is not installed.** `build_vsix.ps1` runs it through `npx` at a pinned
version. `npx` fetches that version into npm's own cache and runs it from there,
so nothing is added to the repository, to `out/`, or to the global npm
packages.

**Nothing installed here is shipped.** The `.vsix` carries the files of
`extension/` plus the two metadata files `vsce` writes,
`extension.vsixmanifest` and `[Content_Types].xml`. No Node or `vsce` code
enters the package, the image or a download, so neither enters `NOTICE`, a
licence group or the signing set.

**It is not needed to work on this repository.** Only packaging needs it, which
means only a release and an extension change do. Installing the result needs
VS Code or VSCodium instead (see [Installing](#installing-what-it-builds)).

## Which parts need it

| Tool | Needs Node.js | Why |
| --- | --- | --- |
| `src/scripts/windows/editors/vscode/build_vsix.ps1` | **yes** | runs `vsce` through `npx` |
| `src/scripts/windows/editors/vscode/install_to_vsc.ps1 -Build` | **yes** | calls `build_vsix.ps1` for a missing package |
| `src/scripts/windows/editors/vscode/install_to_vsc.ps1` | no | needs `code` or `codium` |
| `src/scripts/windows/editors/pulsar/build_package.ps1` | no | copies files |
| `src/scripts/windows/editors/emacs/build_package.ps1` | no | needs `emacs` |
| `tests/editors/check_buchar_syntax.py` | no | stdlib only |
| `src/scripts/windows/packaging/release.py` | no | packages the `.vsix` it finds; never builds one |

## Versions

| Field | Value |
| --- | --- |
| Node.js | **22 or newer**: `@vscode/vsce` 4.0.0 declares `"node": ">= 22"`. The current LTS satisfies it |
| `@vscode/vsce` | 4.0.0, pinned by `build_vsix.ps1`'s `-VsceVersion` default |
| Fetched from | `https://registry.npmjs.org/`, once per version |
| Cached in | `%LOCALAPPDATA%\npm-cache\_npx\` |
| Tracked? | the pin yes, in `build_vsix.ps1`; Node.js and the cache no |

## Installing Node.js

In PowerShell, with either installer:

```powershell
winget install --id OpenJS.NodeJS.LTS --exact
```

or the Windows installer (`.msi`, LTS) from <https://nodejs.org>. Keep its
default *Add to PATH*. The optional *Tools for Native Modules* step is not
needed: nothing here builds a native module.

Close and reopen the shell, and VS Code if the shell is its terminal. A shell
started before the install keeps the old `PATH`, and `build_vsix.ps1` then
reports `npx was not found on PATH`.

```powershell
node --version  # v22 or newer
npx --version
where.exe npx  # C:\Program Files\nodejs\npx.cmd
```

## Fetching the packager

The first package fetches `vsce`; to do that ahead of time, and prove the pin
resolves:

```powershell
npx --yes @vscode/vsce@4.0.0 --version  # 4.0.0
```

The first run needs network access and prints npm notices; later runs come from
the cache.

## Proving it works

```powershell
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1
```

It ends with a table of both packages,
`out/editors/vscode/buchar-language-bu-<version>.vsix` and
`out/editors/vscode/bucle-grammar-bgsyn-<version>.vsix`, the version read from each
extension's `package.json`. The meaningful verification is that a release
accepts the package: `release.py`'s `editors` step compares the `.vsix` with
`editors/` and fails on any difference.

## Pinning

**Pin rather than float.** A floating `vsce` would let the packager change under
a release that is meant to be reproducible. Upgrading is a deliberate act: try
the candidate with

```powershell
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -VsceVersion <version>
```

compare the new `.vsix` with the old one entry by entry, and then change the
`-VsceVersion` default in `build_vsix.ps1`. A new `vsce` can raise its Node.js
floor; check its `engines.node` and update the table above.

## Installing what it builds

Not part of the toolchain, but it is what the package is for. VS Code or
VSCodium with its command on `PATH`:

```powershell
code --version  # or: codium --version
powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1 -Extension buchar
```

If `code` is not found, run *Shell Command: Install 'code' command in PATH*
from inside VS Code, or reinstall it with *Add to PATH*.

## Other editor tools

None of these packages anything that ships. Each one runs a check that sheet 12
marks `[M if ...]` for its own editor, and each is needed only on a machine that
changes that editor's adapter.

| Tool | For | Install |
| --- | --- | --- |
| Vim | `tests/editors/check_buchar_vim.vim` | Git for Windows carries one (`C:\Program Files\Git\usr\bin\vim.exe`) |
| Neovim | the same suite, under Neovim | `winget install --id Neovim.Neovim --exact` |
| GNU Emacs 27.1+ | `tests/editors/check_buchar_emacs.el`, `emacs/build_package.ps1` | `winget install --id GNU.Emacs --exact` |
| Pulsar 1.132+ | `pulsar -p link` of the assembled package | `winget install --id Pulsar-Edit.Pulsar --exact` |

## Removing it

```powershell
Remove-Item -Recurse -Force "$env:LOCALAPPDATA\npm-cache\_npx"  # the fetched vsce
winget uninstall --id OpenJS.NodeJS.LTS --exact  # Node.js itself
```

Nothing in the repository changes; `out/editors/vscode/` is ordinary build output.

## If the machine has no network

`npx` needs the registry only for a version it has not cached. A machine that
has run `build_vsix.ps1` once packages offline afterwards, and npm can be told
to stay off the network:

```powershell
$env:npm_config_offline = "true"
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1
```

A version not yet in the cache then fails with `npm error notarget` rather than
waiting on the network. To prepare an offline machine, fetch on a connected one
and copy `%LOCALAPPDATA%\npm-cache\` across.
