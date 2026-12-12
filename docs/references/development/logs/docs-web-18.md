<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# DOCS/WEB-18 - the BUCHAR Pygments lexer takes its operators from the compiler

**Commit:** `36a05368` (2026-11-15)

**Kind:** fix

**Features:** none

`tests/docs/buchar_lexer.py` is the BUCHAR lexer for both the HTML render and
the web export's standalone `tools/buchar_lexer.py`. It derived its keywords
from `buchar_lexspec.cpp`, but its operator rule was a hand-written regex that
had drifted from the language. `%` and `%=` were plain text. `&`, `|` and `~`
were coloured as operators, though BUCHAR has no token for them. `<<`, `>>`,
`//`, `><` and the compound assignments were lexed one character at a time. The
float rule also read `0..4` as the floats `0.` and `.4`. The compiler's lexer
does not do this: it never takes a dot that another dot follows. `bigint`,
`nand`, `xor`, `shl` and `shr` were already highlighted, both at this phase's
baseline and in `buchar-lang`'s import of export 0.1.0. No gate:
DG-HELP-1-I and DG-WEB-BUCHAR-LEXER-A are unchanged, and the export contract
(path, class, alias) is the same. No class.

## What changed

- **Operators and punctuation are derived.** Every `d.spelling` whose
  `d.isKeyword` is false is read from the submitted spec, the same way the
  keywords are read. A presentation-only `PUNCTUATION` set splits brackets and
  separators from operators. `words` takes the longest spelling, so `<<` and
  `::` are each one token. A character the spec lacks is left uncoloured. The
  standalone form freezes `_OPERATORS` and `_PUNCTUATION` as literals, like the
  keyword sets.
- **The float rule leaves `..` alone**: `\d+\.(?!\.)`, which is the compiler's
  `lexer_engine.cpp` rule.
- **Self-test**: the fixture gained a shift-and-remainder line, and three
  assertions cover the range dots, the rendered `<<`, `%` and `xor`, and a
  token-level check that `<<`, `>>`, `%=` and `><` are each one token and `&` is
  not an operator. A token check is needed because `HtmlFormatter` merges
  adjacent spans of one class, so a split `<<` would look whole in the HTML.
- **Documentation**: the `web_export.py` docstring and the `buchar_lexer.py`
  row in `python_tooling_reference.md` name the operator table.

The BUCLE grammar lexer, `tests/docs/bg_lexer.py`, needed no change. It
already covers every spelling `makeSyntaxSpec()` registers. Both lexers are in
this repository. `buchar-lang` holds neither one. It imports the BUCHAR lexer's
standalone form from the export. It receives `.bg` only as HTML that this
repository has already highlighted.

## Validated

- `render_html_docs.py --self-test`: 66 assertions pass. Against the baseline
  lexer, the three new assertions fail.
- `render_html_docs.py --check`: 531 buchar and 38 bglab pages render.
- `buchar_lexer.py --standalone <scratch>`: loads alone, and lexes 862 shipped
  BUCHAR texts the same way the renderer does.
- `validate_agent_docs.py` (which includes the work-tracking rules) and
  `git diff --check` pass.
- Not run: the language harnesses and a build, because no compiler source
  changed.

## For `buchar-lang`

The highlighting changes only after a re-import from an export written after
this phase's commit. The pages and `tools/buchar_lexer.py` both change, and
`check_highlighting` compares them with each other, so take both from the same
export.

## Remaining risk

- The word lists for `TYPE_KEYWORDS` and `CONSTANT_KEYWORDS` are matched as
  they are written. They are not first checked against the spec's keyword set,
  so a type keyword removed from the language would still be coloured. This
  was already true before the phase and is unchanged.
