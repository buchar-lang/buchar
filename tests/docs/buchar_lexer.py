# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""A Pygments lexer for BUCHAR (BUCLE/HELP-1 H3, DG-HELP-1-I1).

367 of the shipped corpus's 404 fenced blocks are BUCHAR, so this decides how
the pages a physicist spends the most time on actually read.

**The keyword set is derived, not maintained here.** It is read from
`languages/buchar/lexer/src/buchar_lexspec.cpp`, the submitted product of the
canonical grammar, by taking every `d.spelling` whose `d.isKeyword` is true.
That file is what the compiler's own lexer uses, so a keyword added to the
language reaches this highlighter when the frontend is regenerated and
submitted, with nothing to remember.

A hand-kept list would have been wrong already: the guide's prose names 63
keywords and the lexer defines 72, the difference being `as`, `assoc`, `char`,
`is`, `matrix`, `sparsearray`, `sparsematrix`, `variant` and `vector`.

Everything below the keywords - comments, strings, numbers, the `@` symbolic
operators - is BUCHAR's surface syntax rather than a table, and is written out.
"""

from pathlib import Path
import re

from pygments.lexer import RegexLexer, bygroups, words
from pygments.token import (Comment, Keyword, Name, Number, Operator,
                            Punctuation, String, Text)


ROOT = Path(__file__).resolve().parents[2]
LEXSPEC = ROOT / "languages" / "buchar" / "lexer" / "src" / "buchar_lexspec.cpp"

# d.spelling="x"; \n d.caseSensitive=...; d.isKeyword=true;
_KEYWORD = re.compile(
    r'd\.spelling="([^"]+)";\s*\n\s*d\.caseSensitive=\w+;\s*d\.isKeyword=true;')

# Types are keywords too, but colouring them as types rather than as control
# words is what makes a units-and-dimensions corpus legible. This split is
# presentation, not language policy: every name here is in the derived set, and
# one that disappears from the language simply stops being matched.
TYPE_KEYWORDS = frozenset({
    "array", "assoc", "bool", "char", "complex", "dynarray", "float", "int",
    "int8", "int16", "int32", "int64", "list", "matrix", "quantity", "record",
    "set", "sparsearray", "sparsematrix", "str", "string", "tuple", "uint8",
    "uint16", "uint32", "uint64", "variant", "vector", "view", "void",
})

CONSTANT_KEYWORDS = frozenset({"true", "false"})


def keywords() -> list[str]:
    """Every keyword the BUCHAR lexer defines, from the submitted spec."""
    if not LEXSPEC.is_file():
        raise SystemExit(
            f"ERROR: {LEXSPEC.relative_to(ROOT).as_posix()} is missing. "
            "The BUCHAR keyword set is derived from it; regenerate and submit "
            "the frontend, or run from a complete checkout.")
    found = sorted(set(_KEYWORD.findall(LEXSPEC.read_text(encoding="utf-8"))))
    if not found:
        raise SystemExit(
            f"ERROR: no keywords found in {LEXSPEC.name}. Its generated shape "
            "changed; update the pattern in tests/docs/buchar_lexer.py rather "
            "than pasting a keyword list here.")
    return found


_ALL = keywords()
_CONTROL = [k for k in _ALL
            if k not in TYPE_KEYWORDS and k not in CONSTANT_KEYWORDS]


class BucharLexer(RegexLexer):
    """BUCHAR, for fenced blocks marked ```buchar."""

    name = "BUCHAR"
    aliases = ["buchar", "bu"]
    filenames = ["*.bu", "*.buex"]

    tokens = {
        "root": [
            (r"\s+", Text),
            (r"#[^\n]*", Comment.Single),

            # A symbolic operator is BUCHAR's most distinctive surface form:
            # @name[params](operands). The name is coloured with the marker so
            # `@d`, `@solve` and `@series` read as one token, not two.
            (r"(@)([A-Za-z_][A-Za-z_0-9]*)",
             bygroups(Operator, Name.Decorator)),

            (r'"', String, "string"),

            # A trailing dot is meaningful in BUCHAR - `2.` is a float - so it
            # is matched with the number rather than left as punctuation.
            (r"\d+\.\d*(?:[eE][+-]?\d+)?", Number.Float),
            (r"\.\d+(?:[eE][+-]?\d+)?", Number.Float),
            (r"0[xX][0-9a-fA-F_]+", Number.Hex),
            (r"\d[\d_]*", Number.Integer),

            (words(tuple(CONSTANT_KEYWORDS), suffix=r"\b"), Keyword.Constant),
            (words(tuple(TYPE_KEYWORDS), suffix=r"\b"), Keyword.Type),
            (words(tuple(_CONTROL), suffix=r"\b"), Keyword),

            # Declared name, so `def solve(...)` and `let x` highlight the
            # thing being introduced.
            (r"\b(def)(\s+)([A-Za-z_][A-Za-z_0-9]*)",
             bygroups(Keyword, Text, Name.Function)),
            (r"([A-Za-z_][A-Za-z_0-9]*)(\s*)(\()",
             bygroups(Name.Function, Text, Punctuation)),

            (r"::|:=|==|!=|<=|>=|\.\.|->|[-+*/^<>=&|~]", Operator),
            (r"[()\[\]{},;:.]", Punctuation),
            (r"[A-Za-z_][A-Za-z_0-9]*", Name),
            (r".", Text),
        ],
        "string": [
            (r'[^"\\]+', String),
            (r'\\.', String.Escape),
            (r'"', String, "#pop"),
        ],
    }


if __name__ == "__main__":
    found = keywords()
    print(f"{len(found)} keywords from "
          f"{LEXSPEC.relative_to(ROOT).as_posix()}")
    print(" ".join(found))
