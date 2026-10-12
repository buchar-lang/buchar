<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-7 - editor packages in the release export

Specification. Queue entry: `docs/todo.md`.

## Why

`buchar-lang.org`'s Development page links a download per editor. The adapters
exist under `editors/` (MIT, `editors/LICENSE`):

- VS Code/VSCodium (`.vsix`, v0.9.0);
- Notepad++ (UDL);
- KSyntaxHighlighting;
- Vim/Neovim;
- GNU Emacs;
- Pulsar.

They are installed only as optional installer components. No per-editor
package exists, `web_export.py` writes none, and only the `.vsix`, the Emacs
package and the Pulsar package have a build script.

## Gate DG-WEB-7-A - where they sit, and whether a marketplace too

| Option | Shape | Trade-off |
| --- | --- | --- |
| E1 | `release/editors/` with the release record, listed in its `SHA256SUMS.txt` | Download data in the one place the site may take it from (its SB4). Nothing to link before the first release |
| E2 | A new export section `editors/` in every export | Present before a release, but the site may not publish download data from an export that is not publishable, so it gains nothing |
| E3 | E1, and the `.vsix` also published to Open VSX (VSCodium's registry) and the VS Code Marketplace | Installable from inside the editor. A publisher account each, an outward-facing act that is the maintainer's, and best after `OTHER/IP-1` |

**Recommendation: E1 now, E3 reconsidered after `OTHER/IP-1`.**

## Scope

- **One zip per adapter**, built from `install_set.py`'s `EDITORS` inventory or
  from the staged `out/install/<ver>/editors/`. Each carries `editors/LICENSE`
  and a short install note. The `.vsix` ships as it is.
- **`web_export.py`** writes them under the chosen place and records their
  hashes. The release record and `SHA256SUMS.txt` list them. It refuses to run
  if `build_vsix.ps1`, or the Emacs or Pulsar `build_package.ps1`, has not
  produced its input.
- **A test** in `tests/packaging/`, and `check_release_current.py` comparing
  the packages with `editors/`.
- **`docs/editors/installed_editor_support.md`** says the packages are also
  downloadable, and from where.

Depends on `OTHER/SIGN-2`'s release record for publication. Class Q if
`install_set.py` changes rather than being read.
