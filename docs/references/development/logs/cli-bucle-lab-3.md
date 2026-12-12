<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# CLI/BUCLE-LAB-3 - `bulab` beside the grammar in VS Code

**Commit:** `c6b3fd40` (2026-10-31)

The third phase of the `CLI/BUCLE-LAB` campaign. Before it, the `.bgsyn`
extension for VS Code was declarative - highlighting and snippets - and a
grammar author saw a tree only by running `bulab` in a terminal and opening
the page it wrote. The extension now has its first code: *Show Parse Tree*
opens `bulab`'s HTML view beside the grammar, saving the grammar or its sample
draws it again, `bulab`'s errors land in the Problems panel at their line and
column, and a click on a node selects the program text it was built from.

## Gates

Two gates, answered by the maintainer; their record is in `docs/visions.md`,
*A grammar is enough to see its tree*.

- **DG-BUCLE-LAB-3-A - `bulab.path`, `PATH`, the BUCHAR installation; a
  `// bulab-sample:` comment, else a remembered pick.** The search order is
  the BUCHAR extension's for `buchar.exe`, ending at
  `%LOCALAPPDATA%\Programs\Buchar\bulab.exe`. The comment is an ordinary
  grammar comment, so the grammar language is unchanged.
- **DG-BUCLE-LAB-3-B - the webview hosts `bulab --tree html`, and the page
  states each token's position.** The maintainer chose the variant in which
  `bulab` itself writes `data-line`, `data-col`, `data-end-line` and
  `data-end-col` on every source token, over a bridge that counts characters
  through the page's markup and over a JavaScript renderer of `--tree json`.

## What changed

| Piece | Where |
| --- | --- |
| Each `#t<k>` source token states its start and its end, one past its last byte, in `bulab`'s 1-based byte columns | `src/tools/bulab/lab/tree_picture.cpp` (`source_pane`) |
| The commands, the webview, re-parse on save, the Problems panel, the reveal | `editors/vscode/bucle-grammar-bgsyn/extension/extension.js` |
| What the view does with `bulab`'s output, free of the VS Code API: the pairing comment, the diagnostics, byte columns to editor positions, the page made ready for a webview | `editors/vscode/bucle-grammar-bgsyn/extension/bulab.js` |
| `main`, two commands, an editor-title button, `bulab.path`; version 0.4.0 | `editors/vscode/bucle-grammar-bgsyn/extension/package.json` |
| A pairing comment in every starter grammar | `examples/bulab/*/*.bgsyn` |
| The view's checker | `tests/editors/check_bgsyn_extension.py`, `.js` |

**The page reaches the webview through four insertions and no other change.**
The extension adds a content-security policy whose only script source is a
fresh nonce, puts that nonce on the page's own script, and appends a bridge
script that sends a clicked node's `data-first` and `data-last` token extents
to the extension. The page's script keeps highlighting and folding as it does
in a browser. While the grammar or the sample has errors, the view keeps the
last tree that parsed under a banner saying why. A grammar that builds no tree
is refused by `--tree html` with exit 2, and the view runs a plain `parse` for
its syntax check instead.

**Two encodings separate `bulab` from the editor, and the extension undoes
both.** `bulab` writes standard output in text mode, so a Windows pipe turns
each newline into CRLF; replacing every CRLF with LF is the exact inverse, and
restores a CRLF source's own line ends too. Columns count bytes after a
leading byte-order mark, which the lexer drops; the editor counts UTF-16 units
and shows no mark. `editorPosition` converts through the bytes of the file
`bulab` read, for the Problems panel and for the reveal alike.

## Coverage

`tests/editors/check_bgsyn_extension.py` runs 31 checks under Node: the
pairing comment of every starter and two edge forms; the diagnostics of a
grammar error, a source error with its notes, an unreadable grammar and an
indented source line; the refusal of a grammar that builds no tree; the page
made ready for a webview; and, for a JSON sample with non-ASCII text and CRLF
line ends and one behind a byte-order mark, that every token's stated extent
selects exactly that token in the editor's text. Without Node it prints a
`[SKIP]` line.

The `bulab` cases `calc_tree_html` and `statements_html`, and the four HTML
results of the starters, moved by the new attributes and nothing else.

The bridge was driven once in headless Edge, under the policy the extension
sets, with a stub of the webview API: two node clicks sent the extents 1:1 to
1:25 and 1:1 to 1:6, the page's own script highlighted five source segments
and folded a subtree, and the fold click sent nothing. `extension.js` was
driven once under Node with a stub of the `vscode` module: a starter opened as
a tree, a reveal selected 0:0 to 0:5, a broken sample produced one Problems
entry and the stale banner, its repair cleared both, a grammar error was
placed in the grammar, and a grammar without the comment took a picked sample,
remembered it, and showed its syntax check. Neither run is a case.

## Files changed

- `src/tools/bulab/lab/tree_picture.cpp` - token positions in the page.
- `editors/vscode/bucle-grammar-bgsyn/extension/package.json`, `README.md`;
  new `extension.js`, `bulab.js`.
- `examples/bulab/*/*.bgsyn` (six grammars) - the pairing comment;
  `examples/bulab/README.md`.
- `tests/editors/check_bgsyn_extension.py`, `.js` - new.
- `docs/cli/bulab.md`, `docs/howto/learn_grammars_with_bulab.md`,
  `docs/editors/vscode.md` - the positions and the view.
- `docs/references/development/python_tooling_reference.md`,
  `python_tooling_at_situations.md` - the new checker.
- `docs/visions.md` - DG-BUCLE-LAB-3-A and -B.
- `docs/references/phases/cli-bucle-lab.md`, `docs/todo.md` - the phase closed;
  two defects queued.

## Generated files regenerated

- `tests/bulab/cases/calc_tree_html/expected.stdout.txt` and
  `statements_html/expected.stdout.txt`, through `run_bulab.py --write-missing`.
- `examples/bulab/{01_arithmetic,02_statements,03_json,04_left_factoring}/results/*.html`,
  through `check_starters.py --write`.
- `out/generated/` for BUCHAR, PASCALLI and BUBAS before the first Dev build;
  untracked.

## Validated

- Dev and Stable built after regeneration, with no warning in either log;
  `bulab.exe` is 2,716,160 bytes in both.
- `tests/bulab/run_bulab.py`: 27 of 27 on Dev and on Stable.
- `tests/bulab/check_starters.py`: 5 of 5 starters current, Dev and Stable.
- `tests/editors/check_bgsyn_extension.py`: 31 of 31 on Dev and on Stable.
- `tests/editors/check_buchar_syntax.py --build dev`: OK.
- `check_doc_closure.py` and `check_shipped_commands.py` over 244 shipped
  pages, `scan_doc_constructs.py`, `check_license_headers.py`,
  `validate_agent_docs.py`, `git diff --check`.
- `node --check` of both scripts.
- The language harness suites were not run: the one compiled change is in a
  source the `bulab` target alone links, and no generator, grammar or core
  source changed.

## Remaining risk

- **The extension was not run inside VS Code.** Its glue was driven under a
  stub of the API and its page in headless Edge; the webview's real
  content-security handling, theme and focus behaviour were not seen.
- **The VSIX was not packaged**: `build_vsix.ps1` fetches the packager through
  `npx`, which this session could not run. `docs/editors/vscode.md` therefore
  shows `<reported size>` for the 0.4.0 package.
- **A re-parse resets the page**: folding and selection are lost on save;
  only the two panes' scroll positions are kept.
- **The page chooses its colours by `prefers-color-scheme`**; whether a
  webview reports VS Code's theme or the system's there was not seen.
- **Two defects were found and queued with their codes to be assigned**: the
  page shifts line 1 of a source behind a byte-order mark by three bytes,
  which leaves the reveal right but the page's own highlight wrong; and the
  grammar parser places `Undefined symbol` at the grammar's last token, so the
  Problems entry for it is on the wrong line.
