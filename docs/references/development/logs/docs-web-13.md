<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-13 - the error index and `buchar explain`

**Commit:** `3c05cb09` (2026-10-16)

`BUCHAR/8-2` gave BUCHAR's semantic diagnostics 109 stable codes, every one
`documented: false`. This phase gives a code a page - the refused program, the
message quoted from its case's golden, why, and the repair - an index of the
pages, and `buchar explain <code>`, which prints a page from the installation.
Specified in `docs/references/phases/docs-learn.md`. Gate DG-WEB-13-A resolved
A1, with the maintainer's two scope choices: the seven pitfall pairs become
the first seven pages, and the diagnostics page becomes their index.

## What changed

- **Seven pages**, `B0015`, `B0016`, `B0023`, `B0049`, `B0054`, `B0088` and
  `B0093`, from masters under `docs/languages/buchar/authoring/errors/`,
  rendered to `docs/languages/buchar/errors/`. Each draws on an existing
  `guide_diag_*_bad`/`_good` pair, whose goldens already carried the code, so
  no case and no golden changed. The registry marks the seven `documented`.
- **`diagnostics_and_pitfalls.md` is the index**, titled *Diagnostics and
  error codes*: how a message reads, `buchar explain`, and a table rendered
  from the registry by a new `error-index` directive, one row per documented
  code linked to its page. The pairs it held moved to their pages rather than
  staying as a second copy. Link texts naming the old title, and the for-ai
  `index.md` section it names, follow the new one.
- **`render_snippet_docs.py`.** A compile-error `snippet` takes a `"code"`,
  refused unless the first located diagnostic in the code shown carries it.
  `case-diagnostic` quotes that diagnostic, its source line and its caret from
  the golden, refused unless a coded snippet above it showed the program
  whole; the path becomes `main.bu` and the line is counted in the program as
  shown, without the banner, and the quoted source line is checked against
  the program. An error master is named `<code>_master.md`, renders only to
  `errors/<code>.md`, has a title starting with its code, and must show its
  own coded program, the diagnostic and a compile-pass repair. Seven self-test
  controls and four unit tests.
- **`check_diagnostic_codes.py` rule 7**: a code is `documented` exactly when
  its page has a master, and a master names a code of the registry. Four
  controls.
- **`buchar explain <code>`**, `src/cli/cmd/explain_command.cpp`, core and
  language-neutral. It reads `docs/markdown/languages/<lang>/errors/<code>.md`
  beside the executable - the canonical Markdown the image already ships -
  drops the leading comment lines and prints the rest. The argument must be a
  letter and four digits, either case, which also keeps it a file name; a code
  with no page is reported with the codes that have one, and a tree with no
  pages (a build tree) says so. A manifest key, `tools.explain`, registers it
  through `main.tpl` and `emit_tools.cpp`; only BUCHAR sets it, and the
  placeholders sit at line ends so PASCALLI's and BUBAS's generated `main.cpp`
  are byte-identical.
- **Shipping.** `DG-INSTALL-1-H` amended, then `shipped_docs.py` (the seven
  pages and one reason); `image_baseline.txt` gains 14 paths. In
  `render_html_docs.py` an error page is an indexed page, reached from its
  index rather than named by a group, and follows the index in
  `buchar-for-ai.md`; two self-test assertions. `validate_agent_docs.py` holds
  error pages to the example pages' AG3 rules. `check_install_image.py` runs
  `buchar explain` on every page from the non-ASCII copy and compares the
  output with the page, and checks the refusal of a code with none.
- `docs/cli/buchar.md`, `docs/cli/gen.md`, the JSON sources-of-truth
  reference and the tooling reference describe the command, the manifest key
  and rule 7.

## Validation

- Stable built, then all three languages generated with its `bucle.exe`:
  PASCALLI's and BUBAS's `main.cpp` byte-identical to the submitted ones,
  BUCHAR's gaining the include and the registration; `bucle submit --language
  buchar --what all` changed that one file. Dev and Stable rebuilt, no
  warnings.
- `test.py run buchar compile --strategy parity --filter guide_diag_
  --build dev`: 14 passed, the cases every page cites.
- `test.py idempotence --build dev` for BUCHAR, PASCALLI and BUBAS: OK.
- `check_install_image.check_explain` against an image-shaped copy - the Dev
  and the Stable `buchar.exe` beside the rendered `docs/markdown/`, in the
  check's non-ASCII directory: every page printed byte for byte, and
  `Z9999` refused with the list of pages. From a build tree the command
  reports that no pages are installed. The whole image audit runs at
  publication, on a staged image.
- `render_snippet_docs.py --check` and `--self-test`, its unit tests,
  `check_diagnostic_codes.py` and `--self-test`, `check_doc_closure.py`,
  `check_shipped_commands.py`, `scan_doc_constructs.py`,
  `render_html_docs.py --self-test` and a full render,
  `check_rendered_image.py --stage`, `check_reproducible_paths.py --tracked`,
  `validate_agent_docs.py`, `git diff --check`: all pass.
