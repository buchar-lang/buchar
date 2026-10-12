<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-7 - editor packages in the release export

**Commit:** `4b0ecb61` (2026-10-12)

`buchar-lang.org`'s Development page links one download per editor, and the
adapters under `editors/` reached a reader only through the installer. A
release now carries six downloads beside its record - the VS Code/VSCodium
`.vsix` as it is, and a zip each for Vim, Emacs, KSyntaxHighlighting,
Notepad++ and Pulsar - listed in the record's artefacts and its
`SHA256SUMS.txt`, and the web export carries them under `release/editors/`.
`DG-WEB-7-A` was resolved with the maintainer before any code was written and
is recorded in `docs/visions.md`: **E1**, with the release record, the
marketplace (E3) reconsidered after `OTHER/IP-1`; and, beneath it, `release.py`
makes the downloads rather than `web_export.py`. The specification is beside
this log as `docs-web-7.spec.md`.

## What changed

- **`src/scripts/windows/packaging/editor_packages.py`**, new. Groups the
  `EDITORS` inventory of `install_set.py` by adapter directory, writes one
  reproducible zip per adapter (sorted entries, one fixed timestamp) holding an
  installation-shaped `editors/`, `editors/LICENSE` and an `INSTALL.txt` naming
  the adapter's section of `installed_editor_support.md`, copies the `.vsix`
  unchanged, and compares a download with `editors/` as the tree holds it. An
  adapter the inventory gains with no section is refused.
- **`release.py`** gains an `editors` step between `verify` and `record`: the
  downloads are made from the staged image's `editors/` into
  `out/package/editors/`, compared with the tree, and listed as artefacts of
  kind `editor` in the record and its checksums. A stale download fails the
  step, so the record says it is not publishable.
- **`web_export.py`** copies the record's editor downloads into
  `release/editors/`, and refuses a record that lists none, or a download that
  is missing or no longer has its recorded hash.
- **`check_release_current.py`** requires one download per editor, each equal
  to `editors/`, and the export's copies equal to the record's.
- **`tests/packaging/test_editor_packages.py`**, new: ten `unittest` cases over
  a fake image staged under `out/test/`.
- **`docs/editors/installed_editor_support.md`** says the downloads exist,
  where they are listed, and how the page's commands apply to an extracted zip.
- **`installer_from_scratch.md`** (steps 5, 7, 8, 10) and
  **`python_tooling_reference.md`** describe the new step and checks.

`tests/packaging/install_set.py` is read, not changed, so the phase is not
class Q.

## Decisions taken without a gate

- **Emacs ships as source**, as the installer ships it. The specification
  asked the export to require the Emacs `build_package.ps1`'s output, but that
  script only byte-compiles, and `install_set.py` already decided against a
  `.elc` because it is tied to the Emacs that produced it. Requiring it would
  also have made every release need Emacs installed. The Pulsar and VS Code
  inputs are required, by the image's existing install guards.
- **A zip holds `editors/`, not the adapter's files at its root.** Every
  command on `installed_editor_support.md` is written against an installation
  directory, so a reader who points `$buchar` at the extracted folder follows
  that page unchanged, and there is no second set of instructions to drift.
- **Names are `buchar-<version>-editor-<adapter>.zip`**, without the
  `win-x64` of the compiler packages: the adapters are platform-independent.
- **The `.vsix` is compared file by file with its extension source**, with
  vsce's two renames (`LICENSE.txt`, `readme.md`) mapped back, and its own
  manifest and content-types file not compared. The Pulsar grammar is compared
  with the file its `package.json`'s `bucharGrammarSource` names.

## Found on the way

- **Both release-step editor inputs in this worktree were stale.**
  `out/vsix/buchar-language-bu-0.9.0.vsix` and the assembled Pulsar grammar
  predated `BUCHAR/1-60`'s `nand`, `xor` and shift highlighting, and the image
  staged from them carried the old grammar. Nothing reported it, because
  `install_set.py` checks presence only. The new comparison reported both on
  its first run; rebuilding them with steps 5's scripts cleared it.
- **The extension's version did not move with `BUCHAR/1-60`'s grammar change**,
  so an old and a current `buchar-language-bu-0.9.0.vsix` share one name. Not
  changed here; the comparison is what tells them apart.

## Validated

- `python tests/packaging/test_editor_packages.py`: 10 tests pass.
- End to end on Stable (built 2026-10-11, docs-only commits since), unsigned:
  `build_vsix.ps1 -Extension buchar`, the Pulsar `build_package.ps1`,
  `render_html_docs.py`, then `release.py --build stable --trust none
  --replace-image`: 7 checks, 0 failed, 2 skipped; `editors: 6 downloads,
  equal to editors/`; `sha256sum -c` over the record's checksums passes for all
  eight files. Before the two inputs were rebuilt, the same comparison reported
  both stale.
- `web_export.py --release-record ... --replace`: 791 files, the six downloads
  under `release/editors/`. A record with its editor artefacts removed is
  refused, exit 2.
- `check_release_current.py --build stable`: `6 editor downloads equal
  editors/` and `web export carries the record's editor downloads` pass; one
  byte appended to an exported zip fails both the manifest check and the new
  one. Its four failures are the uncommitted worktree, the record and export
  made from it, and the benchmark records `DOCS/WEB-3` and `DOCS/WEB-4` made
  from dirty trees - none of them this phase's.
- Documentation: `check_doc_closure.py`, `check_shipped_commands.py` (75
  shipped pages) and `scan_doc_constructs.py` pass; `render_html_docs.py
  --check` (174 pages) and `--self-test` (35 assertions) pass under
  `out/venv-docs`; after a full render, `check_rendered_image.py --stage` (79
  pages, 5502 references) and `--preview` pass; `validate_agent_docs.py` and
  `git diff --check` pass. `check_license_headers.py` reports only the moved
  specification's old path, which the index lists until the move is staged.
- `sync_log_metadata.py` repaired `docs-web-4.md`'s commit line from `pending`
  to `8865590a`, the one stale entry `validate_agent_docs.py` reported.

## Remaining risk

- **Nothing is published.** The downloads reach the site only through a
  publishable record, which needs `OTHER/SIGN-2`'s certificate.
- **The zips carry no signature**, and an Authenticode signature does not apply
  to them; their integrity rests on the published `SHA256SUMS.txt`.
- **The `.vsix` comparison trusts vsce's layout**: a future vsce that renames
  another file, or rewrites one, reports a difference until
  `VSIX_RENAMED` learns it. vsce is pinned in `build_vsix.ps1`.
