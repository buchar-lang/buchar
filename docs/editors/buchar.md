<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR syntax highlighting in open-source editors

BUCHAR syntax support is available for VSCodium, Pulsar, Notepad++, Kate,
Qt Creator, Vim, Neovim, and GNU Emacs. Every integration recognises `.bu` and
`.buex` automatically and can be installed locally without publishing it to an
external registry.

**This page builds each integration from this repository.** A reader who
installed BUCHAR already has all of them built, under `editors/` beside the
compiler, and wants
[`installed_editor_support.md`](installed_editor_support.md) instead - the
installation-facing half, which is what the image ships. The split is by
audience, on the precedent `DG-INSTALL-1-H` set for
`enable_external_direct_solvers.md`: nine of the invocations below name
`src/scripts/` or `tests/`, which an installation does not carry.

The canonical compiler grammar remains the authority on BUCHAR syntax. The
TextMate grammar used by VS Code and VSCodium is the lexical-scope reference;
the other integrations are native, hand-authored adapters checked against the
shared fixtures in `editors/buchar/fixtures/`.

The VS Code/VSCodium package format declares a Marketplace icon, so the BUCHAR
and BUCLE extensions carry the generated 128 px icons derived from the matching
marks under `graphics/web/`. The other adapters are syntax definitions or
source packages whose native metadata has no package-image field; they do not
ship decorative duplicate artwork.

## Free/open-source eligibility

All eight targets have a non-expiring open-source edition and accept local
syntax packages without a subscription, trial clock, paid marketplace, or
publisher account. This phase targets only those editions.

| Editor | Eligible edition and license | Local extension route |
| --- | --- | --- |
| VSCodium | Community binary, MIT | Install a local VSIX; Open VSX is optional. |
| Pulsar | Community binary, MIT | Link a local package with `ppm`; no registry publication is required. |
| Notepad++ | GPL-3.0-or-later | Import a local UDL XML file. |
| Kate | KDE community build, LGPLv2+ / MIT source tree | Copy a local KSyntaxHighlighting definition. |
| Qt Creator | Open-source build, GPLv3 with the Qt GPL Exception | Load a local generic-highlighter definition. The commercial edition is not required. |
| Vim | Freely distributed charityware, GPL-compatible | Copy or link a local runtime package. |
| Neovim | Apache-2.0 and Vim licenses | Copy or link the same local runtime package. |
| GNU Emacs | GPLv3-or-later | Load or byte-compile a local Emacs Lisp mode. |

The Windows validation used VSCodium 1.126.04524, Pulsar 1.132.1,
Notepad++ 8.9.8, Kate 26.04, the GPL Qt Creator 20.0.1 portable archive, Vim
9.2.1116, Neovim 0.12.5, and GNU Emacs 31.1. In particular, Qt Creator is
dual-licensed: use its open-source archive or build, not a commercial package.
Pulsar's Windows release may be unsigned, but it has no payment or time limit.

Run the repository-level conformance check with an explicit compiler tree:

```powershell
python tests/editors/check_buchar_syntax.py --build dev
```

The PowerShell installation snippets below are run from the repository root.
They install only the BUCHAR editor package; they do not install the editor.
Close the target editor before copying a package, then restart it afterward.

## VSCodium

Supported baseline: VSCodium with VS Code extension API 1.85 or newer.

Build the dependency-free VSIX and install it with VSCodium's own command:

```powershell
powershell -ExecutionPolicy Bypass -File src/scripts/windows/editors/vscode/build_vsix.ps1 -Extension buchar
powershell -ExecutionPolicy Bypass -File src/scripts/windows/editors/vscode/install_to_vsc.ps1 -Extension buchar -Editor vscodium
```

For an isolated validation profile, add
`-ExtensionsDir local/editor-validation/vscodium/extensions -UserDataDir
local/editor-validation/vscodium/user-data`, then launch VSCodium with the
matching `--extensions-dir` and `--user-data-dir`. Remove the extension with:

```powershell
codium --uninstall-extension pavel-mokry.buchar-language-bu
```

VSCodium uses Open VSX rather than Microsoft's marketplace. This package needs
neither: it installs from the locally built VSIX. Editing behaviour, snippets,
compiler tasks, formatting, scope customization, and limitations are the same
as the VS Code package in [`vscode.md`](vscode.md).

## Pulsar

Supported baseline: Pulsar 1.132 or newer.

Assemble the package, then link the resulting native package directory:

```powershell
powershell -ExecutionPolicy Bypass -File src/scripts/windows/editors/pulsar/build_package.ps1
Push-Location out/editors/pulsar/language-buchar
pulsar -p link
Pop-Location
```

Reload Pulsar and open either shared fixture. To remove it, run
`pulsar -p unlink` from the assembled directory. For development-only loading,
use `pulsar -p link --dev` and open Pulsar with `pulsar --dev`.

Pulsar consumes the same TextMate JSON as VSCodium. The build script copies it
into `grammars/buchar.json`; that assembled copy is output, never an authored
grammar. Pulsar themes decide the final colours assigned to TextMate scopes.

## Notepad++

Supported baseline: Notepad++ 8.8 or newer.

Open **Language > User Defined Language > Define your language**, choose
**Import**, and select `editors/notepadpp/buchar-notepadpp-udl.xml`. Restart
Notepad++, then open a `.bu` or `.buex` file. Remove the language from the same
dialog, or remove its generated UDL file from the Notepad++ user configuration.

As an alternative to the Import dialog, install the UDL directly into a normal
per-user Windows configuration:

```powershell
$root = (Resolve-Path .).Path
$notepadUdl = "$env:APPDATA\Notepad++\userDefineLangs"
New-Item -ItemType Directory -Force -Path $notepadUdl | Out-Null
Copy-Item "$root\editors\notepadpp\buchar-notepadpp-udl.xml" `
  "$notepadUdl\buchar.xml" -Force
```

For a portable Notepad++ using local configuration mode, replace
`$notepadUdl` with `<directory-containing-notepad++.exe>\userDefineLangs`.

The UDL exposes colour controls for four useful groups: declarations/control,
types, runtime builtins, and constants. Strings and character literals use
separate delimiter styles; comments, numbers, operators, and block folding
have their own UDL styles.

UDL is intentionally reduced-fidelity. It cannot express TextMate-style
contextual declaration names, arbitrary `@name` tokens, member calls versus
properties, or recursive nested comments reliably. The `@` sigil is therefore
an operator, and the complete comment remains comment-coloured even though the
inner delimiter may not receive a separate nested scope.

## Kate

Supported baseline: Kate using KSyntaxHighlighting 5 or 6.

Copy `editors/ksyntaxhighlighting/buchar.xml` into the per-user syntax folder:

```text
Windows: %LOCALAPPDATA%\org.kde.syntax-highlighting\syntax\
Linux:   ~/.local/share/org.kde.syntax-highlighting/syntax/
macOS:   ~/Library/Application Support/org.kde.syntax-highlighting/syntax/
```

The permanent Windows installation is:

```powershell
$root = (Resolve-Path .).Path
$kateSyntax = "$env:LOCALAPPDATA\org.kde.syntax-highlighting\syntax"
New-Item -ItemType Directory -Force -Path $kateSyntax | Out-Null
Copy-Item "$root\editors\ksyntaxhighlighting\buchar.xml" $kateSyntax -Force
```

In Kate, open its command line (normally **F7**) and run
`reload-highlighting`. Open both shared fixtures and confirm that **BUCHAR** is
selected. Delete `buchar.xml` from the same directory and reload definitions to
remove it.

On Windows, `XDG_DATA_HOME` does not redirect Kate's syntax-definition lookup.
For an isolated test, redirect the Windows profile variables before launching
Kate and put the definition below that profile's `AppData\Local` directory:

```powershell
$root = (Resolve-Path .).Path
$profile = "$root\local\editor-validation\profiles\kate\user"
$syntax = "$profile\AppData\Local\org.kde.syntax-highlighting\syntax"
New-Item -ItemType Directory -Force -Path $syntax | Out-Null
Copy-Item "$root\editors\ksyntaxhighlighting\buchar.xml" $syntax
$env:USERPROFILE = $profile
$env:LOCALAPPDATA = "$profile\AppData\Local"
$env:APPDATA = "$profile\AppData\Roaming"
& "$root\local\editor-validation\tools\kate\bin\kate.exe" --startanon `
  "$root\editors\buchar\fixtures\lexical.bu"
```

Colours come from the active KSyntaxHighlighting theme. The XML assigns standard
styles—data type, built-in, function, constant, preprocessor, operator—rather
than fixed colours. Nested block comments and code-folding regions are carried.

## Qt Creator

Supported baseline: the GPLv3 open-source Qt Creator 20 series. A Qt SDK is not
needed merely to edit BUCHAR files.

Open **Preferences > Text Editor > Generic Highlighter**, add a writable
directory under **User Highlight Definition Files**, copy
`editors/ksyntaxhighlighting/buchar.xml` there, and select **Reload
Definitions**. Qt Creator consumes the exact Kate-owned XML; no Qt Creator fork
exists. Remove the file and reload definitions to uninstall it.

For example, prepare a repository-independent Windows definition directory
with:

```powershell
$root = (Resolve-Path .).Path
$qtCreatorSyntax = "$env:LOCALAPPDATA\QtProject\qtcreator\generic-highlighter"
New-Item -ItemType Directory -Force -Path $qtCreatorSyntax | Out-Null
Copy-Item "$root\editors\ksyntaxhighlighting\buchar.xml" $qtCreatorSyntax -Force
```

Add `$qtCreatorSyntax` to **User Highlight Definition Files** once, then use
**Reload Definitions** after future copies.

Qt Creator maps explicit syntax attributes through its own theme. Generic
highlight definitions do not provide BUCHAR semantic analysis, completion, or
compiler diagnostics.

## Vim

Supported baseline: Vim 9.2.

Install `editors/vim/buchar/` as a native start package. On Windows, for
example:

```text
%USERPROFILE%\vimfiles\pack\buchar\start\buchar\
```

Install or update that package with:

```powershell
$root = (Resolve-Path .).Path
$vimPackage = "$env:USERPROFILE\vimfiles\pack\buchar\start\buchar"
New-Item -ItemType Directory -Force -Path $vimPackage | Out-Null
Copy-Item "$root\editors\vim\buchar\*" $vimPackage -Recurse -Force
```

On Unix-like systems use `~/.vim/pack/buchar/start/buchar/`. A plugin manager
may point to the same directory layout. Restart Vim, open a fixture, and check
`:set filetype?`, `:set syntax?`, and `:set indentexpr?`; each should name
BUCHAR support. Delete the package directory to uninstall it.

Change colours with ordinary Vim highlight links such as
`highlight link bucharSymbolicOperator PreProc`. The package sets comment
formatting and a small indentation function; it is not a formatter. With
`buchar` on `PATH`, `:compiler buchar` installs the diagnostic format and
`:BucharCompile` saves and compiles the current file into `out/buchar`.
Navigate its quickfix entries with `:cnext` and `:cprevious`.

For a clean one-off launch from the repository, add the runtime and enable
filetype detection with `--cmd`, before Vim opens the fixture:

```powershell
$runtime = ((Resolve-Path editors/vim/buchar).Path -replace '\\','/')
& vim -Nu NONE -n -i NONE --cmd "set runtimepath^=$runtime" `
  --cmd "filetype plugin indent on" --cmd "syntax on" `
  editors/buchar/fixtures/lexical.bu
```

## Neovim

Supported baseline: Neovim 0.11 or newer.

Use the same Vim runtime package without modification. A native Windows start
package lives under:

```text
%LOCALAPPDATA%\nvim-data\site\pack\buchar\start\buchar\
```

Install or update that package with:

```powershell
$root = (Resolve-Path .).Path
$nvimPackage = "$env:LOCALAPPDATA\nvim-data\site\pack\buchar\start\buchar"
New-Item -ItemType Directory -Force -Path $nvimPackage | Out-Null
Copy-Item "$root\editors\vim\buchar\*" $nvimPackage -Recurse -Force
```

On Unix-like systems use
`~/.local/share/nvim/site/pack/buchar/start/buchar/`. Plugin managers may load
the repository subdirectory `editors/vim/buchar`. Restart Neovim and inspect
the same three options as Vim. Delete the package directory or remove the
plugin-manager entry to uninstall it.

This phase deliberately provides Vim regex highlighting rather than a
Tree-sitter grammar. Vim and Neovim are validated separately even though they
consume the same runtime sources.

The equivalent clean one-off Neovim launch is:

```powershell
$runtime = ((Resolve-Path editors/vim/buchar).Path -replace '\\','/')
& nvim -u NONE -n -i NONE --cmd "set runtimepath^=$runtime" `
  --cmd "filetype plugin indent on" --cmd "syntax on" `
  editors/buchar/fixtures/lexical.bu
```

## GNU Emacs

Supported baseline: GNU Emacs 27.1 or newer.

Copy `editors/emacs/buchar-mode.el` into a directory on `load-path` and add:

```elisp
(require 'buchar-mode)
```

On Windows, the following finds Emacs's own user configuration directory and
installs the source mode beneath it:

```powershell
$root = (Resolve-Path .).Path
$emacsUserDir = (& emacs --batch -Q `
  --eval '(princ (expand-file-name user-emacs-directory))').Trim()
$emacsModeDir = Join-Path $emacsUserDir 'site-lisp/buchar'
New-Item -ItemType Directory -Force -Path $emacsModeDir | Out-Null
Copy-Item "$root\editors\emacs\buchar-mode.el" $emacsModeDir -Force
```

Add both forms to the Emacs initialization file:

```elisp
(add-to-list 'load-path
             (expand-file-name "site-lisp/buchar" user-emacs-directory))
(require 'buchar-mode)
```

Restart Emacs or evaluate that form. Both extensions enter `buchar-mode`
automatically. Customize indentation with `M-x customize-variable RET
buchar-indent-offset`; theme faces control all colours. With `buchar` on
`PATH`, `M-x buchar-compile` saves and compiles the current file into
`out/buchar`; customize `buchar-compiler` for an explicit executable and use
`M-g n` / `M-g p` to visit diagnostics.

Source loading needs no build. To validate and produce optional byte-code under
`out/`, run:

```powershell
powershell -ExecutionPolicy Bypass -File src/scripts/windows/editors/emacs/build_package.ps1
```

The native batch suites used during development are also directly runnable:

```powershell
vim -Nu NONE -n -i NONE -es -S tests/editors/check_buchar_vim.vim
nvim --headless -u NONE -n -i NONE -S tests/editors/check_buchar_vim.vim
emacs --batch -Q -l tests/editors/check_buchar_emacs.el
```

Delete the installed `.el`/`.elc` and remove the `require` form to uninstall.
The mode provides lexical Font Lock, indentation and compile-result navigation,
not semantic parsing, formatting, completion, or live diagnostics.

## Validation checklist

For each editor, open both files in `editors/buchar/fixtures/` from a clean
profile and verify:

- `.bu` and `.buex` select BUCHAR without manual override;
- line and nested block comments do not colour their contents as code;
- double-quoted strings and single-quoted character literals retain their
  respective colours across escapes;
- declarations, types, constants, runtime builtins, member access, operators,
  `expr` / `derive`, symbolic listings, and generic `@name` are distinguishable
  to the degree documented for that editor;
- `:` opens one indentation/folding level and `::` closes it;
- VS Code, Vim and Emacs place the diagnostic fixture at line 11, column 17;
- loading the package reports no diagnostic.

The check script validates source structure, parses the fixtures, compiles the
diagnostic fixture and verifies the VS Code matcher against its golden. The
native Vim and Emacs batch suites check their equivalent error formats. Visual
theme inspection remains a consumer test because an adapter assigns token
classes, while the selected editor theme assigns colours.
