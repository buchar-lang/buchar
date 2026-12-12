<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-BUCHAR-LEXER - the BUCHAR Pygments lexer in the web export

**Commit:** `4d8c4ad3` (2026-10-25)

`buchar-lang` asked for the lexer the documentation renderer uses, so its
study page highlights BUCHAR with the token classes the imported pages carry,
while the site keeps no copy of the lexer. The export now writes
`tools/buchar_lexer.py`. Gate `DG-WEB-BUCHAR-LEXER-A`, resolved with the
maintainer, is in `docs/visions.md`. No class.

The renderer's file could not be exported as it was. Loaded alone, it reads
`buchar_lexspec.cpp` from the tree on import and exits with an error, which
fails the request's "loadable on its own" requirement. So the export writes a
form made from it rather than copying it.

## What changed

- **`tests/docs/buchar_lexer.py --standalone <path>`** writes the module: an
  SPDX header and a docstring with the file-path loading recipe, the Pygments
  imports, the three derived keyword sets as sorted literals, and the
  `BucharLexer` class source taken from the live class. The token rules
  therefore exist once. It then loads the written file in the documentation
  interpreter with `-I` from the file's own folder, and refuses it if it
  fails to load, imports anything outside the standard library and Pygments,
  lacks the alias `buchar`, or lexes any shipped `buchar` fence or shipped
  example source differently from the renderer's lexer: 833 texts today.
- **`web_export.py`** runs that command with `--docs-python` after the render.
  A failure exports nothing. Its docstring states the contract: path
  `tools/buchar_lexer.py`, class `BucharLexer`, alias `buchar`. The manifest
  stays format 1 and hashes the file like every other.
- **Documentation**: the gate; the export tables in `tooling_10_web_other.md`
  and `python_tooling_at_situations.md`; the `buchar_lexer.py` and
  `web_export.py` rows in `python_tooling_reference.md`; and the hand-off row in
  `shipped_documentation_pipeline.md`.

## Validated

- `web_export.py --build dev --out <scratch> --replace`: 1134 files, top-level
  `docs`, `examples`, `identity`, `tools`. `tools/buchar_lexer.py` is in the
  manifest (3596 bytes), and its hash equals a separate `--standalone` run's,
  so the output is deterministic.
- Negative controls, each refused: a dropped keyword (`while`), a changed
  token rule, an import of a repository module, and a missing alias `buchar`.
  Dropping `def` is not detected and is not a defect: the declared-name rule
  colours `def` as `Keyword` either way, so the token stream is unchanged.
- `render_html_docs.py --self-test` (57 assertions) and `--check` (523 pages)
  pass; `validate_agent_docs.py` OK; `git diff --check` clean.
- Not run: the language harnesses, because no compiler source changed;
  `check_release_current.py`, which needs a release cut.

## For `buchar-lang`

What the site's build relies on, in answer to its five requirements.

- **Where (requirements 1 and 4).** `tools/buchar_lexer.py` relative to the
  export root, a top-level folder of its own beside `docs/`, `examples/`,
  `identity/` and `release/`. The site publishes none of it unless it chooses
  to; its build names `tools/` itself. The file is in `manifest.json`'s
  `files` with its `sha256` and `size`, like every other file. The manifest
  stays `format: 1` and has no new key.
- **What (requirement 4).** Class `BucharLexer`, `name = "BUCHAR"`, aliases
  `["buchar", "bu"]`, filenames `*.bu` and `*.buex`, the renderer's class
  exactly. The path, the class and the alias `buchar` are export contract
  (`DG-WEB-BUCHAR-LEXER-A`); renaming any of them is a change in both
  repositories.
- **How to load it (requirement 3).** By file path. It imports only
  `pygments.lexer` and `pygments.token`, defines constants and one class, and
  does nothing else on import; it was checked against Pygments 2.21.0. Its
  docstring carries the recipe:

  ```python
  spec = importlib.util.spec_from_file_location("buchar_lexer", path)
  module = importlib.util.module_from_spec(spec)
  spec.loader.exec_module(module)
  lexer = module.BucharLexer()
  ```

- **Why it is the renderer's (requirement 2).** It is written from the
  renderer's class at every export, and the export is refused unless it lexes
  every shipped BUCHAR block identically. Its keyword sets are frozen when the
  export is written, so a keyword added to the language reaches the site with
  the next export.
- **Licence (requirement 5).** `SPDX-FileCopyrightText: 2025-2026 Pavel Mokry`,
  `SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception`.
- **Matching the imported pages.** The lexer fixes the token classes; the
  markup and colours come from the renderer, which the site's build must
  reproduce:
  - **Formatter.** The renderer calls
    `highlight(code, BucharLexer(), HtmlFormatter(nowrap=True))`, with no
    class prefix, and wraps the result as
    `<pre><code class="language-buchar">...</code></pre>`. A token is
    therefore `<span class="nf">`.
  - **Colours.** They are in the export's `docs/assets/docs.css`, scoped as
    `.doc pre .<class>` and driven by `--syn-*` custom properties, with a
    light set and a `prefers-color-scheme: dark` set. A rendered page puts its
    body in `<article class="doc">`, so a block outside a `.doc` container is
    not coloured by that sheet.
- **Telling exports apart.** Exports written before this phase have no
  `tools/` and still report version `0.1.0`. Their `commit` and the absence of
  the manifest entry are what distinguish them.
- **The importer's docstring.** `tools/import/import_export.py` lists the
  export's folders only in its docstring and enforces no allowlist, so
  `tools/` passes the import. That docstring is out of date until the site
  updates it.

## Remaining risk

- None open on this side. Whether the study page matches the documentation's
  appearance depends on the site's build following *Matching the imported
  pages* above.
