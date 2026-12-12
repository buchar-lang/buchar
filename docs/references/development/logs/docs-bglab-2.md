<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/BGLAB-2 - `.bg` snippets highlighted in the bglab pages

**Commit:** `7c52e016` (2026-11-04)

The bglab pages fenced every grammar as `text`, so the 63 grammars they show
rendered uncoloured. They are now fenced `bg` and coloured by a Pygments lexer
for the grammar language, built the way `buchar_lexer.py` is built for BUCHAR.
No gate.

## What changed

- **`tests/docs/bg_lexer.py`**, class `BucleGrammarLexer`, aliases `bg` and
  `bucle-grammar`. Its word sets are derived from the C++ that reads a grammar,
  so nothing is kept by hand:
  - the keywords from `syntax_specs.cpp`, each alphabetic `op(...)` spelling;
  - the opcodes, registers and modes from `ast_assembler_compiler.cpp`.

  It fails if a pattern finds nothing. The rest of the language is surface
  syntax and follows `makeSyntaxSpec()`: terminals without escapes, nested
  block comments, a `{ ... }` block that ends at its first `}`, a `#name`
  directive that takes the rest of its line, and case ignored. Rule names are
  coloured as functions, terminals as strings, `predict`, `cut` and `recover`
  as keywords, and `empty`, `nl` and the four placeholders as constants.
  Inside a block, opcodes are keywords, registers are builtins, and the node
  type after `CREATE` is a class.
- **`render_html_docs.py`** sends a `bg` fence to that lexer. No style
  changed: the lexer uses only token classes `docs.css` already colours.
- **`render_snippet_docs.py`** fences a `.bg` file as `bg`. A program (`.txt`)
  and a schema (`.json`) keep their fences. The 17 rendered pages were
  regenerated. Their diff is 63 fence lines and nothing else.
- **Two hand-written fences.** The `// bglab-sample:` line in the masters of
  *Getting started* and *Learn grammars* is fenced `bg` too.
- **`--self-test`** gained six assertions on a `bg` fixture block:
  - rule names and terminals;
  - keywords and placeholders;
  - `#lexer` read as a directive, not as the `#` placeholder;
  - a nested comment;
  - the opcodes, registers and node type in a block.
- **`python_tooling_reference.md`** has a row for the lexer.

## Validation

- **The corpus.** All 115 `.bg` files under `examples/bglab/`,
  `tests/bglab/` and `languages/` were lexed. The 94 that pages draw from
  produce no error and no unclassified token. The language grammars produce
  unclassified tokens only inside `LOG` messages, which are free text.
- **The renderers.** `render_html_docs.py --self-test` passed 63 assertions.
  `--check` rendered 525 BUCHAR and 38 bglab pages. The bglab set holds 63
  `language-bg` blocks, and the BUCHAR set none.
  `render_snippet_docs.py --check` and `--self-test` passed, and
  `test_render_snippet_docs.py` ran 13 tests OK.
- **The checks.** These passed: `check_rendered_image.py --preview`,
  `check_doc_closure.py`, `check_shipped_commands.py` (260 pages),
  `check_license_headers.py`, `validate_agent_docs.py` and `git diff --check`.
- **The pages.** A starter page was viewed in a headless browser in light and
  dark mode.
- **Not run.** No compiler source changed, so no build ran and no language
  harness ran. No release was cut, so the web export and the image baselines
  were not run. The rendered set keeps the same file paths.

## Remaining risk

- **Repeated keyword sets.** The TextMate grammar of the `.bg` VS Code
  extension and this lexer each hold the grammar language's words. Only the
  lexer's are derived, and nothing compares the two.
- **The web export.** It carries the rendered pages, so the site gets their
  colours. It carries no standalone `.bg` lexer as it does for BUCHAR. A site
  page that highlights grammars itself would need one, which is a request to
  `buchar-lang` under `DG-WEB-BUCHAR-LEXER-A`'s terms.
- **A failure from before this phase.** `scan_doc_constructs.py` reports raw
  HTML `<grammar>` at `docs/howto/learn_grammars_with_bglab.md:662`. This
  phase did not change that prose.
