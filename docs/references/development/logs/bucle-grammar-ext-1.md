<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE/GRAMMAR-EXT-1 - the BUCLE grammar file extension becomes `.bg`

**Commit:** `2cccb4e7` (2026-11-03)

Before bulab ships, the grammar file extension `.bgsyn` was shortened to `.bg`.
The new name sits beside `.bu`, `.bas`, `.bir` and `.bud`. It is also more
accurate: a grammar file holds `#lexer` directives as well as syntax rules, so
"syn" described only part of it. `.bg` is used only by niche programs (Wecon
HMI Designer, Canon My Image Garden, old Backgammon saves). GitHub Linguist's
`languages.yml` names no `.bg` language, and no VS Code extension claims it.

## Outcome

Every BUCLE grammar is now a `.bg` file, and nothing accepts `.bgsyn`. Neither
bulab nor the grammar extension had shipped, so the break needed no
compatibility path. No compiler or generator code changed. The generator finds
a grammar through `manifest.json` and its modules through `#include` lines,
never by extension, so only paths moved. The generated parser rules changed
only in the file name each `SnippetSite` records. Completed phase logs keep
the old name (DT5).

## What changed

- Renamed `.bgsyn` to `.bg`: 24 language grammars (three roots, 21 modules),
  13 bulab test grammars, 6 bulab starters, and the VS Code extension's example.
- `editors/vscode/bucle-grammar-bgsyn/` became `editors/vscode/bucle-grammar-bg/`:
  extension `bucle-grammar-bg`, display name `BUCLE Grammar (BG)`, alias and
  file association `bg`/`.bg`, TextMate scopes `*.bg`. The language ID
  `bucle-grammar` is unchanged.
- `editors/notepadpp/bgsyn-notepadpp-udl.xml` became `bg-notepadpp-udl.xml`
  (`ext="bg"`).
- `tests/editors/check_bgsyn_extension.{py,js}` became
  `check_bg_extension.{py,js}`. `build_vsix.ps1` and `install_to_vsc.ps1` take
  `-Extension bg`.
- Manifests, `#include` lines and grammar banners; harness language
  descriptors; the bulab case arguments, goldens and starter results;
  `check_starters.py`, `check_snippet_trace_parity.py`, `check_module_path.py`,
  `check_direct_providers.py`, `check_install_image.py`, `install_set.py`
  comments and `image_baseline_bulab.txt`; `bulab_sandbox_gate.ps1`; the
  Windows lexer/parse scripts; `.vscode/launch.json`; bulab's help text.
- Documentation: the CLI pages, how-tos, editor and tooling pages, language
  grammar pages, the router, open phase specifications, `visions.md`,
  `PROVENANCE.md`, and the class G row of `docs/todo.md`.
- Regenerated all three languages and submitted. The Stable parser rules
  differ from before only in the recorded grammar file name.

## Validation

- Dev built from regenerated products, no warnings. Submitted, then Stable
  built, no warnings. `test.py idempotence --build dev`: OK for buchar,
  pascalli and bubas.
- `test.py run <lang> <frontend|compile> --strategy parity --jobs auto
  --build dev`: pascalli 80 + 272, bubas 30 + 147, buchar 201 frontend
  passed. buchar compile: 1811 passed, 1 failed: `t987_solve_iccg`, whose
  hardcoded heap-trace build was refused publishing a unit-cache entry
  (`Access denied`) under parallel load. Re-run alone with `--case`, it passed.
- `run_bulab.py`: 41 cases OK on Dev and Stable. `check_starters.py`: 5
  starters OK on Dev and Stable. `check_bg_extension.py --build dev`: 31 checks
  OK. `check_buchar_syntax.py --build dev`: OK.
- `check_snippet_trace_parity.py`, `check_module_path.py`,
  `check_direct_providers.py` (Dev), `check_shipped_commands.py`,
  `validate_agent_docs.py`: OK. `git diff --check`: clean.
- Not run: `check_install_image.py` (needs a packaged bulab image), the Windows
  `.bat` lexer/parse scripts, and installing the renamed extension into VS Code.

## Remaining risk

- A VS Code that already has `pavel-mokry.bucle-grammar-bgsyn` installed keeps
  it, because the new extension has a different ID. Uninstall the old one by
  hand.
- In Git, the renames show as deletions plus new files until staged. The 12
  PASCALLI modules carry trailing whitespace from before; it is unchanged.
