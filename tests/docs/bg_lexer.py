# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""A Pygments lexer for the BUCLE grammar language, `.bg` (DOCS/BGLAB-2).

Every grammar a bglab page shows is fenced ```bg, and this is what colours
it, the way `buchar_lexer.py` colours ```buchar.

**The word sets are derived, not maintained here**, from the C++ that reads a
grammar:

* the grammar keywords from `src/compiler/frontend/syntax/syntax_specs.cpp`,
  every alphabetic spelling `makeSyntaxSpec()` registers with `op(...)`;
* the tree-building opcodes, registers and modes from
  `src/compiler/frontend/ast/ast_assembler_compiler.cpp`: an opcode is an
  `opU == "..."` comparison, or a `starts_with(opU, "...")` prefix one
  register letter long; a register letter is a `parse_reg_letter` case; a
  mode is a `mode == "..."` or `tokU == "..."` comparison.

A word added there reaches this highlighter with nothing to remember, as a
keyword added to BUCHAR reaches `buchar_lexer.py`.

Everything else - comments, terminals, nonterminals, placeholders, `#`
directives and the `{ ... }` block - is the grammar language's surface syntax,
and is written out, following `makeSyntaxSpec()`: no escapes in a terminal,
nested block comments, a block that ends at its first `}`, and a directive only
where a name follows `#` at once. Like bglab's own lexer, it ignores case.
"""

from pathlib import Path
import re

from pygments.lexer import RegexLexer, bygroups, words
from pygments.token import (Comment, Keyword, Name, Number, Operator,
                            Punctuation, String, Text)


ROOT = Path(__file__).resolve().parents[2]
SYNTAX_SPEC = (ROOT / "src" / "compiler" / "frontend" / "syntax"
               / "syntax_specs.cpp")
ASSEMBLER = (ROOT / "src" / "compiler" / "frontend" / "ast"
             / "ast_assembler_compiler.cpp")

_SPELLING = re.compile(r'\bop\("([A-Za-z]+)"')
_EXACT_OP = re.compile(r'\bopU == "([A-Z]+)"')
_PREFIX_OP = re.compile(
    r'\bstarts_with\(opU, "([A-Z]+)"\) && opU\.size\(\) == (\d+)')
_REGISTER = re.compile(r"case '([A-Z])': return Reg::R\1;")
_MODE = re.compile(r'\b(?:mode|tokU) == "([A-Z]+)"')

# `empty` and `nl` stand for something in the rule, as a placeholder does,
# rather than steering the parser, so they are coloured with the placeholders.
# This split is presentation, not language policy: a word that leaves the
# language simply stops being matched.
CONSTANT_KEYWORDS = frozenset({"empty", "nl"})


def _read(path: Path) -> str:
    if not path.is_file():
        raise SystemExit(
            f"ERROR: {path.relative_to(ROOT).as_posix()} is missing. The "
            "BUCLE grammar lexer's word sets are derived from it; run from a "
            "complete checkout.")
    return path.read_text(encoding="utf-8")


def _found(name: str, values, path: Path) -> list[str]:
    if not values:
        raise SystemExit(
            f"ERROR: no {name} found in {path.name}. Its shape changed; "
            "update the pattern in tests/docs/bg_lexer.py rather than pasting "
            "a word list here.")
    return sorted(set(values))


def grammar_keywords() -> list[str]:
    """Every keyword of the grammar language, from `makeSyntaxSpec()`."""
    return _found("keywords", _SPELLING.findall(_read(SYNTAX_SPEC)),
                  SYNTAX_SPEC)


def assembler_words() -> tuple[list[str], list[str], list[str]]:
    """The tree-building opcodes, registers and modes, from the compiler."""
    text = _read(ASSEMBLER)
    letters = _found("register letters", _REGISTER.findall(text), ASSEMBLER)
    opcodes = list(_EXACT_OP.findall(text))
    for prefix, size in _PREFIX_OP.findall(text):
        if int(size) != len(prefix) + 1:
            raise SystemExit(
                f"ERROR: {ASSEMBLER.name} matches the opcode prefix {prefix} "
                f"at length {size}, not as one register letter longer; "
                "update the pattern in tests/docs/bg_lexer.py.")
        opcodes += [prefix + letter for letter in letters]
    return (_found("opcodes", opcodes, ASSEMBLER),
            [f"R{letter}" for letter in letters],
            _found("modes", _MODE.findall(text), ASSEMBLER))


_KEYWORDS = grammar_keywords()
_CONTROL = [k for k in _KEYWORDS if k not in CONSTANT_KEYWORDS]
_CONSTANTS = [k for k in _KEYWORDS if k in CONSTANT_KEYWORDS]
_OPCODES, _REGISTERS, _MODES = assembler_words()


class BucleGrammarLexer(RegexLexer):
    """The BUCLE grammar language, for fenced blocks marked ```bg."""

    name = "BUCLE Grammar"
    aliases = ["bg", "bucle-grammar"]
    filenames = ["*.bg"]
    flags = re.MULTILINE | re.IGNORECASE

    tokens = {
        "root": [
            (r"\s+", Text),
            (r"//[^\n]*", Comment.Single),
            (r"/\*", Comment.Multiline, "comment"),

            # `#include`, `#lexer` and any other `#name` take the rest of the
            # line; `#` with no name after it is the number placeholder.
            (r"#[A-Za-z_][A-Za-z_0-9]*", Keyword.Namespace, "directive"),

            (r"'[^']*'", String.Single),
            (r'"[^"]*"', String.Double),

            # A nonterminal, brackets and all, so `<expr>` reads as one name.
            (r"<[^>]*>", Name.Function),

            (r"\{", Punctuation, "block"),

            (words(tuple(_CONSTANTS), prefix=r"\b", suffix=r"\b"),
             Keyword.Constant),
            (words(tuple(_CONTROL), prefix=r"\b", suffix=r"\b"), Keyword),

            # The identifier, number, string and character placeholders.
            (r"[$#@&]", Keyword.Constant),

            (r"[=,*+?!]", Operator),
            (r"[;:.\[\]()]", Punctuation),
            (r"[A-Za-z_][A-Za-z_0-9]*", Name),
            (r".", Text),
        ],
        "comment": [
            (r"[^/*]+", Comment.Multiline),
            (r"/\*", Comment.Multiline, "#push"),
            (r"\*/", Comment.Multiline, "#pop"),
            (r"[/*]", Comment.Multiline),
        ],
        "directive": [
            (r"\n", Text, "#pop"),
            (r"[ \t\r]+", Text),
            (r'"(?:[^"\\\n]|\\.)*"', String.Double),
            (r"<[^>\n]*>", String),
            (r"\b(?:true|false|null)\b", Keyword.Constant),
            (r"-?\d+", Number.Integer),
            (r"[A-Za-z_][A-Za-z_0-9]*", Name.Attribute),
            (r"[{}\[\]:,]", Punctuation),
            (r".", Text),
        ],
        # The tree-building instructions. The block ends at its first `}`,
        # inside a comment or a quotation too, as bglab's lexer ends it.
        "block": [
            (r"\}", Punctuation, "#pop"),
            (r"\s+", Text),
            (r"//[^\n}]*", Comment.Single),
            (r"'[^'}]*'", String.Single),
            (r'"[^"}]*"', String.Double),
            # CREATE names the node type it builds.
            (r"\b(CREATE)(\s+)(" + "|".join(_REGISTERS)
             + r")(\s+)([A-Za-z_][A-Za-z_0-9]*)",
             bygroups(Keyword, Text, Name.Builtin, Text, Name.Class)),
            (words(tuple(_OPCODES), prefix=r"\b", suffix=r"\b"), Keyword),
            (words(tuple(_REGISTERS), prefix=r"\b", suffix=r"\b"),
             Name.Builtin),
            (words(tuple(_MODES), prefix=r"\b", suffix=r"\b"), Keyword.Pseudo),
            (r"[$#@&]", Keyword.Constant),
            (r"\d+\.\d+", Number.Float),
            (r"\d+", Number.Integer),
            (r"[;,]", Punctuation),
            (r"[A-Za-z_][A-Za-z_0-9]*", Name),
            (r"[^}]", Text),
        ],
    }


if __name__ == "__main__":
    print(f"keywords from {SYNTAX_SPEC.relative_to(ROOT).as_posix()}: "
          + " ".join(_KEYWORDS))
    print(f"from {ASSEMBLER.relative_to(ROOT).as_posix()}:")
    print("  opcodes:   " + " ".join(_OPCODES))
    print("  registers: " + " ".join(_REGISTERS))
    print("  modes:     " + " ".join(_MODES))
