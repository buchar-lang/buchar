<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# VS Code and VSCodium editor extensions

Two compatible VS Code/VSCodium extensions live in this repository. The BUCHAR
package adds a small dependency-free JavaScript adapter around `buchar`; the
BUCLE grammar package adds one around `bulab`, the grammar lab, for its parse
tree view. Neither carries compiled code or an npm runtime dependency.

| Extension | Source | Highlights | Who needs it |
| --- | --- | --- | --- |
| `buchar-language-bu` | `editors/vscode/buchar-language-bu/extension/` | `.bu` / `.buex` editing, compiler tasks, diagnostics, run and formatting | anyone writing BUCHAR |
| `bucle-grammar-bgsyn` | `editors/vscode/bucle-grammar-bgsyn/extension/` | `.bgsyn` grammar description files, and a live parse tree from `bulab` | anyone editing a language grammar |

Two scripts operate on them, both under
`src/scripts/windows/editors/vscode/`:

| Script | What it does |
| --- | --- |
| `build_vsix.ps1` | packages an extension source tree into `out/editors/vscode/<name>-<version>.vsix` |
| `install_to_vsc.ps1` | installs a packaged `.vsix` into the VS Code on this machine |

No `.vsix` is committed. `out/` and `*.vsix` are both ignored by Git, so a
package is a build product you make when you need one.

## Prerequisites

**Node.js**, for packaging only. `build_vsix.ps1` runs Microsoft's packager
`@vscode/vsce` through `npx`, which needs Node. Install the current LTS from
[nodejs.org](https://nodejs.org) (or `winget install OpenJS.NodeJS.LTS`) and
reopen the shell so `PATH` picks it up. Check it with:

```powershell
node --version
npx --version
```

`vsce` itself is **not** installed. `npx` fetches the pinned version into its
own cache and runs it from there, so nothing is added to this repository or to
your global npm packages. The first run needs network access; later runs use
the cache.

**VS Code or VSCodium**, for installing only, with its `code` or `codium`
command on `PATH`. That is
the default on Windows; if `code --version` fails, reinstall VS Code with the
"Add to PATH" option, or run the *Shell Command: Install 'code' command in
PATH* command from inside VS Code.

**PowerShell** is the shell both scripts are written for. If script execution
is restricted on your machine, invoke them as shown below with
`-ExecutionPolicy Bypass`, which applies to that one invocation only.

## Building a `.vsix`

From the repository root:

```powershell
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1
```

That packages both extensions into `out/editors/vscode/`. For one of them:

```powershell
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar
powershell -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension bgsyn
```

Each file is named from the extension's own `package.json`, so a version bump
in the manifest is the only thing that renames a package:

```text
out/editors/vscode/buchar-language-bu-0.9.0.vsix
out/editors/vscode/bucle-grammar-bgsyn-0.4.0.vsix
```

**The extension icons are generated.** Each extension's `icon.png` is produced
by `src/scripts/windows/graphics/build_icons.ps1` from the logo masters (see
[`../graphics.md`](../graphics.md)). Changing a logo therefore takes two steps:
regenerate the icons, then re-package here. A `.vsix` built before the
regeneration still carries the old icon.

Options:

| Option | Meaning |
| --- | --- |
| `-Extension all\|buchar\|bgsyn` | which extension to package; `all` is the default |
| `-OutDir <path>` | where packages land; `out/editors/vscode` by default |
| `-VsceVersion <version>` | the packager release; pinned to `4.0.0` so a release is reproducible |
| `-Install` | install each package into VS Code straight after building it |
| `-InstallCommand code\|codium` | editor command used with `-Install`; `code` by default |

The script reports what it built:

```text
Extension           Version File                           Bytes
---------           ------- ----                           -----
buchar-language-bu  0.9.0   buchar-language-bu-0.9.0.vsix  <reported size>
bucle-grammar-bgsyn 0.4.0   bucle-grammar-bgsyn-0.4.0.vsix <reported size>
```

## Installing into VS Code

```powershell
powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1
```

From a fresh clone, where nothing has been packaged yet, add `-Build`:

```powershell
powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1 -Build
```

Options:

| Option | Meaning |
| --- | --- |
| `-Extension all\|buchar\|bgsyn` | which extension to install; `all` is the default |
| `-VsixDir <path>` | where to look for packages; `out/editors/vscode` by default |
| `-Build` | package a missing `.vsix` instead of failing |
| `-Editor vscode\|vscodium` | choose `code`/`.vscode` or `codium`/`.vscode-oss` |
| `-ExtensionsDir <path>` | install into an isolated extension directory |
| `-UserDataDir <path>` | use an isolated editor state directory during installation |

For VSCodium, use the same VSIX with its own command and registry:

```powershell
powershell -File src/scripts/windows/editors/vscode/install_to_vsc.ps1 `
  -Extension buchar -Editor vscodium -Build
```

VSCodium's default gallery is Open VSX rather than Microsoft's marketplace,
but a locally built VSIX needs neither service. See [`buchar.md`](buchar.md)
for the other editor packages and clean-profile checks.

The script looks for a package in `out/editors/vscode/`, then in the extension's own
directory, and installs what it finds with `code --install-extension --force`.
With no package, pass `-Build` or run the build script first. Source-tree copies
are deliberately unsupported because they bypass the editor's extension
registry, so the editor cannot inspect, update or remove what was copied.
Restart VS Code, or run *Developer: Reload Window*, for a newly installed
extension to take effect.

To remove an extension installed properly:

```powershell
code --uninstall-extension pavel-mokry.buchar-language-bu
code --uninstall-extension pavel-mokry.bucle-grammar-bgsyn
```

## Developing an extension

To try a change without packaging it:

1. Open the extension's directory, for example
   `editors/vscode/buchar-language-bu/extension`, in VS Code.
2. Press **F5** to launch the Extension Development Host.
3. Open `examples/example.bu` there. Use **Developer: Inspect Editor Tokens
   and Scopes** for highlighting, and configure `buchar.path` to exercise the
   tasks, run command and formatter. For the grammar package, open a starter
   grammar from `examples/bulab/` and run **BUCLE Grammar: Show Parse Tree**;
   configure `bulab.path` to point at a development build of `bulab`.

The grammar package's parse tree view keeps what it does with `bulab`'s output
in `bulab.js`, free of the VS Code API, so
`python tests/editors/check_bgsyn_extension.py --build <dev|stable>` runs it
under Node against a built `bulab`.

Package the result with `build_vsix.ps1`, as above, not with a bare
`vsce package`: the script pins the packager and passes the flags the
extensions need.

## Troubleshooting

**`npx was not found on PATH`** - Node.js is missing, or the shell predates the
install. Install it and open a new shell.

**The first build hangs or fails with a network error** - `npx` is fetching
`@vscode/vsce`. It needs network access once; afterwards it runs from the npm
cache.

**`Couldn't detect the repository where this extension is published`** - the
packager is rewriting relative README links. `build_vsix.ps1` already passes
`--no-rewrite-relative-links` for this, because BUCHAR operator syntax such as
`@d[x](f)` reads to a Markdown parser as a relative link. If you package by
hand, pass it yourself, along with `--allow-missing-repository`.

**`code was not found on PATH`** - see the prerequisites above. The build still
succeeds; only installing needs `code`.

**Highlighting did not change** - reload the window, and check the language
shown in the status bar for an open `.bu` file. It should read *BUCHAR*.

**The compiler was not found** - set `buchar.path` to the full executable path,
or put `buchar` on `PATH`. On Windows the extension also checks the default
per-user installation at `%LOCALAPPDATA%\Programs\Buchar\buchar.exe` and names
every search source in its error.

**No Problems entry appears while typing** - diagnostics are compiler output,
collected by the `$buchar` problem matcher when a compile, build or run task is
executed. This extension does not contain a language server. The grammar
package likewise reports `bulab`'s errors when a grammar or its sample is
saved, not while typing.

**The parse tree view says `bulab` was not found** - set `bulab.path`, or put
`bulab` on `PATH`. The view also checks the BUCHAR installation at
`%LOCALAPPDATA%\Programs\Buchar\bulab.exe`, where the installer's optional
`bulab` component puts it, and names every place it looked.

## Where this is going

`BUCHAR/INSTALL-1` plans the first BUCHAR installer, which carries
`buchar-language-bu` for the programmer-physicist it serves;
`bucle-grammar-bgsyn` is for grammar authors and does not ship. The delivery
mechanism is decision gate DG-INSTALL-1-J, resolved in
[`references/phases/buchar-install.md`](../references/phases/buchar-install.md):
the VSIX is packaged at release and installed by an optional installer
component through `code --install-extension`.
