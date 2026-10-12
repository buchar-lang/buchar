<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Editor support in your BUCHAR installation

Your installation carries BUCHAR support for eight editors, already built. This
page says where each one is and where it goes. Nothing here needs a compiler
toolchain, a package manager, or a marketplace account.

Everything below is relative to your installation directory — the one holding
`buchar.exe`. Set it once and the commands can be pasted as they stand:

```powershell
$buchar = "$env:LOCALAPPDATA\Programs\Buchar"
```

| Editor | What the installation carries | How it is installed |
| --- | --- | --- |
| VS Code, VSCodium | `editors/buchar-language-bu-<version>.vsix` | one command; the editor's own registry owns it |
| Vim, Neovim | `editors/vim/buchar/` | copy the tree into a native package directory |
| GNU Emacs | `editors/emacs/buchar-mode.el` | copy onto `load-path`, then `(require 'buchar-mode)` |
| Kate, KWrite, Qt Creator | `editors/ksyntaxhighlighting/buchar.xml` | copy into the syntax folder |
| Notepad++ | `editors/notepadpp/buchar-notepadpp-udl.xml` | import through the UDL dialog, or copy |
| Pulsar | `editors/pulsar/language-buchar/` | `pulsar -p link` from that directory |

All of them recognise `.bu` and `.buex` automatically. The canonical compiler
grammar is the authority on BUCHAR syntax; every integration here is checked
against one shared fixture corpus before release, so they agree about what a
token is.

Two of them do more than colour text. The VS Code package and the Vim and
Emacs modes drive `buchar` itself, so a compile is a keystroke and a
diagnostic is a jump. The rest are syntax definitions.

## One editor's support, without the installer

Each release also publishes these files as downloads of their own, beside the
installer and listed in its `SHA256SUMS.txt`: the `.vsix` as it is, and one
`buchar-<version>-editor-<name>.zip` each for Vim, Emacs, Kate, Notepad++ and
Pulsar. A zip holds an `editors` folder laid out exactly as an installation's,
with its `LICENSE`, and an `INSTALL.txt`. Extract it, point `$buchar` at the
folder you extracted into — the one that holds `editors` — and every command
below works as written:

```powershell
$buchar = "$env:USERPROFILE\Downloads\buchar-<version>-editor-vim"
```

Compiling from the editor still needs `buchar` on `PATH`.

## VS Code and VSCodium

The extension installs itself through the editor's own registry, so updating
and removing it behave the way every other extension does.

```powershell
code --install-extension (Get-ChildItem "$buchar\editors\*.vsix").FullName
```

Use `codium` in place of `code` for VSCodium; VSCodium needs no Open VSX
account, because this installs from the file rather than from a marketplace.
If the editor is not on `PATH`, its Extensions view has an
**Install from VSIX…** command in the `…` menu.

Open a `.bu` file. Beyond highlighting you get snippets, a compile task, a run
command, and compiler diagnostics on their own lines in the Problems panel.
Remove it with:

```powershell
code --uninstall-extension pavel-mokry.buchar-language-bu
```

The BUCHAR uninstaller deliberately leaves the extension in place: it is
editor state you may want to keep, and the command above is the one way to
remove it.

## Vim and Neovim

Supported baseline: Vim 9.2, Neovim 0.11 or newer.

The tree is a native start package. Copy it whole:

```powershell
$vimPackage = "$env:USERPROFILE\vimfiles\pack\buchar\start\buchar"
New-Item -ItemType Directory -Force -Path $vimPackage | Out-Null
Copy-Item "$buchar\editors\vim\buchar\*" $vimPackage -Recurse -Force
```

For Neovim use `$env:LOCALAPPDATA\nvim-data\site\pack\buchar\start\buchar`. On
Unix-like systems the two directories are `~/.vim/pack/buchar/start/buchar/`
and `~/.local/share/nvim/site/pack/buchar/start/buchar/`. A plugin manager can
point at the same layout.

Restart the editor, open a `.bu` file, and check `:set filetype?`,
`:set syntax?` and `:set indentexpr?`; each should name BUCHAR support. With
`buchar` on `PATH`, `:compiler buchar` installs the diagnostic format, so
`:make` populates the quickfix list and `:cnext` walks the errors.

Recolour with ordinary highlight links, for example
`highlight link bucharSymbolicOperator PreProc`. Delete the package directory
to uninstall.

## GNU Emacs

Supported baseline: GNU Emacs 27.1 or newer.

Copy the mode into your own configuration:

```powershell
$emacsModeDir = "$env:APPDATA\.emacs.d\site-lisp\buchar"
New-Item -ItemType Directory -Force -Path $emacsModeDir | Out-Null
Copy-Item "$buchar\editors\emacs\buchar-mode.el" $emacsModeDir -Force
```

Then add both forms to your initialization file:

```elisp
(add-to-list 'load-path
             (expand-file-name "site-lisp/buchar" user-emacs-directory))
(require 'buchar-mode)
```

Restart Emacs. Both extensions enter `buchar-mode` automatically. With
`buchar` on `PATH`, `M-x buchar-compile` saves and compiles the current file,
and `M-g n` / `M-g p` visit the next and previous diagnostic; set
`buchar-compiler` when the executable is not on `PATH`, and
`buchar-indent-offset` to change indentation. Byte compilation is optional —
the source loads as it is.

Delete the installed file and remove the `require` form to uninstall.

## Kate, KWrite and Qt Creator

Supported baseline: KSyntaxHighlighting 5 or 6; the open-source Qt Creator 20
series. All three consume the same file, and Qt Creator needs no Qt SDK merely
to edit BUCHAR.

For Kate and KWrite, copy the definition into the per-user syntax folder:

```text
Windows: %LOCALAPPDATA%\org.kde.syntax-highlighting\syntax\
Linux:   ~/.local/share/org.kde.syntax-highlighting/syntax/
macOS:   ~/Library/Application Support/org.kde.syntax-highlighting/syntax/
```

```powershell
$kateSyntax = "$env:LOCALAPPDATA\org.kde.syntax-highlighting\syntax"
New-Item -ItemType Directory -Force -Path $kateSyntax | Out-Null
Copy-Item "$buchar\editors\ksyntaxhighlighting\buchar.xml" $kateSyntax -Force
```

For Qt Creator, put the same file in a writable directory, add that directory
under **Preferences > Text Editor > Generic Highlighter > User Highlight
Definition Files**, and choose **Reload Definitions**:

```powershell
$qtCreatorSyntax = "$env:LOCALAPPDATA\QtProject\qtcreator\generic-highlighter"
New-Item -ItemType Directory -Force -Path $qtCreatorSyntax | Out-Null
Copy-Item "$buchar\editors\ksyntaxhighlighting\buchar.xml" $qtCreatorSyntax -Force
```

Remove the file and reload definitions to uninstall. A generic highlight
definition is highlighting only: no completion, no diagnostics.

## Notepad++

Supported baseline: Notepad++ 8.8 or newer.

Open **Language > User Defined Language > Define your language**, choose
**Import**, and select
`<installation directory>\editors\notepadpp\buchar-notepadpp-udl.xml`. Restart
Notepad++ and open a `.bu` file. The same dialog removes it.

Copying the file works too:

```powershell
$notepadUdl = "$env:APPDATA\Notepad++\userDefineLangs"
New-Item -ItemType Directory -Force -Path $notepadUdl | Out-Null
Copy-Item "$buchar\editors\notepadpp\buchar-notepadpp-udl.xml" `
  "$notepadUdl\buchar.xml" -Force
```

A portable Notepad++ in local-configuration mode uses
`<directory-containing-notepad++.exe>\userDefineLangs` instead.

The UDL format is deliberately reduced-fidelity. It colours declarations and
control flow, types, runtime builtins and constants, with separate styles for
strings, character literals, comments, numbers and operators, and it folds
blocks. It cannot express contextual declaration names, arbitrary `@name`
tokens, or member calls as distinct from properties, so `@` is coloured as an
operator and a nested comment stays one colour throughout.

## Pulsar

Supported baseline: Pulsar 1.132 or newer.

The package is already assembled, grammar included. Link it from its own
directory:

```powershell
Push-Location "$buchar\editors\pulsar\language-buchar"
pulsar -p link
Pop-Location
```

Restart Pulsar and open a `.bu` file. `pulsar -p unlink` from the same
directory removes it. Because the package is linked rather than copied, it
disappears if you delete the installation — unlink first.

## What none of them do

None of these is a language server. They highlight, they detect the two file
extensions, and three of them can start a compile and walk its diagnostics.
Semantic analysis, completion, rename and live error checking are the
compiler's, and today they are reached by running `buchar` rather than by the
editor asking it questions. The `buchar` command line is documented in
[the CLI reference](../cli/buchar.md).
