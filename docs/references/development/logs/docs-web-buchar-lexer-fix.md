<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-BUCHAR-LEXER-FIX - the exported lexer loads without writing

**Commit:** `76454081` (2026-10-25)

`buchar-lang` found that the web export carried and hashed
`tools/__pycache__/buchar_lexer.cpython-315.pyc`. The standalone lexer's own
load check had loaded it with importlib's file loader, and `-I` does not stop
that loader from caching bytecode beside the source. The file is specific to
one interpreter, so the export was not reproducible across machines. The
recipe `DOCS/WEB-BUCHAR-LEXER` documented had the same flaw: a site loading the
lexer that way on another Python would write its own `.pyc` into its verified
import, and the next `--verify` would refuse it. `DOCS/WEB-BUCHAR-LEXER`'s
validation counted 1134 files without noticing that one was the `.pyc`. No
gate: `DG-WEB-BUCHAR-LEXER-A`'s contract is unchanged, and the gate carries an
amendment. No class.

## What changed

- **One loading recipe, used by the file's docstring and by the check.**
  `tests/docs/buchar_lexer.py` states it once, as `_LOAD_RECIPE`: read the
  text, `compile` it, and `exec` it into a fresh `types.ModuleType`. This writes
  nothing on any interpreter. The standalone file's docstring prints it and
  warns against importlib's file loaders. The probe runs the same text
  verbatim, so the check exercises exactly what the site is told to do.
- **The check refuses anything the load leaves behind.** `--standalone`
  records the folder's entries before the probe, and fails naming any new
  entry after it. The probe deliberately runs without `-B`, which would hide a
  recipe that writes bytecode rather than expose it.
- **Documentation**: an amendment to `DG-WEB-BUCHAR-LEXER-A` in
  `docs/visions.md`, the `web_export.py` docstring, and the `buchar_lexer.py`
  row in `python_tooling_reference.md`.

## Validated

- `web_export.py --build dev --out <scratch> --replace`: 1133 files, one fewer
  than before. No manifest entry and no folder on disk is a `__pycache__`, and
  `tools/` holds only `buchar_lexer.py` (3839 bytes). Its hash equals a separate
  `--standalone` run's.
- Negative control: the probe with the old importlib recipe put back is refused
  with `loading ... wrote beside it: __pycache__`.
- `render_html_docs.py --self-test` (57 assertions) and `--check` pass;
  `validate_agent_docs.py` OK; `git diff --check` clean.
- Not run: the language harnesses, because no compiler source changed.

## For `buchar-lang`

This replaces the loading recipe in `DOCS/WEB-BUCHAR-LEXER`'s log; everything
else stated there holds.

- **Load it like this**, with `from pathlib import Path` and `import types`.
  It writes nothing, so the import stays exactly as the manifest hashed it:

  ```python
  source = Path(path).read_text(encoding="utf-8")
  module = types.ModuleType("buchar_lexer")
  exec(compile(source, str(path), "exec"), module.__dict__)
  lexer = module.BucharLexer()
  ```

  Never use `importlib.util.spec_from_file_location` or another file loader
  on the imported copy: they write `__pycache__/` next to the file.
- **Exports to discard.** An export from before this fix lists
  `tools/__pycache__/buchar_lexer.cpython-315.pyc` in its manifest. Re-import
  from an export written after this phase's commit. Its `tools/` holds
  `buchar_lexer.py` alone.

## Remaining risk

- None on this side. A site that keeps an older loader would still write into
  its import; the docstring and this log say so.
