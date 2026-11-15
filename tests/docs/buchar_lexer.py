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

**The operators and punctuation are derived the same way**, from every
`d.spelling` whose `d.isKeyword` is false, so `%`, `<<` and `><` are matched as
the compiler matches them, whole, and a character BUCHAR has no token for is
left uncoloured (DOCS/WEB-18).

Everything else - comments, strings, numbers, the `@` symbolic operators - is
BUCHAR's surface syntax rather than a table, and is written out.
"""

from pathlib import Path
import argparse
import inspect
import json
import re
import subprocess
import sys
import textwrap

from markdown_it import MarkdownIt
from pygments.lexer import RegexLexer, bygroups, words
from pygments.token import (Comment, Keyword, Name, Number, Operator,
                            Punctuation, String, Text)

import shipped_docs


ROOT = Path(__file__).resolve().parents[2]
LEXSPEC = ROOT / "languages" / "buchar" / "lexer" / "src" / "buchar_lexspec.cpp"

# d.spelling="x"; \n d.caseSensitive=...; d.isKeyword=true;
_KEYWORD = re.compile(
    r'd\.spelling="([^"]+)";\s*\n\s*d\.caseSensitive=\w+;\s*d\.isKeyword=true;')
_SYMBOL = re.compile(
    r'd\.spelling="([^"\\]+)";\s*\n\s*d\.caseSensitive=\w+;\s*'
    r'd\.isKeyword=false;')

# Types are keywords too, but colouring them as types rather than as control
# words is what makes a units-and-dimensions corpus legible. This split is
# presentation, not language policy: every name here is in the derived set, and
# one that disappears from the language simply stops being matched.
TYPE_KEYWORDS = frozenset({
    "array", "assoc", "bigint", "bool", "char", "complex", "dynarray", "float", "int",
    "int8", "int16", "int32", "int64", "list", "matrix", "quantity", "record",
    "set", "sparsearray", "sparsematrix", "str", "string", "tuple", "uint8",
    "uint16", "uint32", "uint64", "variant", "vector", "view", "void",
})

CONSTANT_KEYWORDS = frozenset({"true", "false"})

# Brackets and separators read as structure; every other non-keyword spelling
# is an operator. Presentation again: a spelling here the language lacks is
# simply not matched.
PUNCTUATION = frozenset({"(", ")", "[", "]", "{", "}", ",", ";", ":", "."})


def _spellings(pattern: re.Pattern, what: str) -> list[str]:
    if not LEXSPEC.is_file():
        raise SystemExit(
            f"ERROR: {LEXSPEC.relative_to(ROOT).as_posix()} is missing. "
            f"The BUCHAR {what} are derived from it; regenerate and submit "
            "the frontend, or run from a complete checkout.")
    found = sorted(set(pattern.findall(LEXSPEC.read_text(encoding="utf-8"))))
    if not found:
        raise SystemExit(
            f"ERROR: no {what} found in {LEXSPEC.name}. Its generated shape "
            "changed; update the pattern in tests/docs/buchar_lexer.py rather "
            f"than pasting a list of {what} here.")
    return found


def keywords() -> list[str]:
    """Every keyword the BUCHAR lexer defines, from the submitted spec."""
    return _spellings(_KEYWORD, "keywords")


def symbols() -> list[str]:
    """Every operator and punctuation spelling, from the submitted spec."""
    return _spellings(_SYMBOL, "operators and punctuation")


_ALL = keywords()
_CONTROL = [k for k in _ALL
            if k not in TYPE_KEYWORDS and k not in CONSTANT_KEYWORDS]
_SYMBOLS = symbols()
_OPERATORS = [s for s in _SYMBOLS if s not in PUNCTUATION]
_PUNCTUATION = [s for s in _SYMBOLS if s in PUNCTUATION]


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
            # is matched with the number rather than left as punctuation. A
            # dot followed by another is the range `..`, as the compiler's
            # lexer decides, so `0..4` is two integers.
            (r"\d+\.(?!\.)\d*(?:[eE][+-]?\d+)?", Number.Float),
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

            # `words` prefers the longest spelling, so `<<` is one operator and
            # `::` is not two colons.
            (words(tuple(_OPERATORS)), Operator),
            (words(tuple(_PUNCTUATION)), Punctuation),
            (r"[A-Za-z_][A-Za-z_0-9]*", Name),
            (r".", Text),
        ],
        "string": [
            (r'[^"\\]+', String),
            (r'\\.', String.Escape),
            (r'"', String, "#pop"),
        ],
    }


# The standalone form the web export carries (DG-WEB-BUCHAR-LEXER-A). The site
# loads it by file path with only Pygments, so it cannot read the lexer spec as
# this module does: the derived sets are frozen into it as literals, and the
# class is this module's own source, so the rules exist once.

# How the file is loaded: stated in its docstring and run, verbatim, by the
# check. An importlib loader caches bytecode beside the source, which would put
# an unhashed, interpreter-specific file into the export or into the site's
# verified import; compiling the text into a fresh module writes nothing.
_LOAD_RECIPE = """source = Path(path).read_text(encoding="utf-8")
module = types.ModuleType("buchar_lexer")
exec(compile(source, str(path), "exec"), module.__dict__)
lexer = module.BucharLexer()
"""

STANDALONE_HEADER = '''\
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""A Pygments lexer for BUCHAR, for fenced blocks marked ```buchar.

Written by the BUCHAR web export from the lexer its documentation renderer
uses, so a block highlighted with it carries the same token classes as the
exported pages. It needs only the Python standard library and Pygments, and is
loaded by file path without writing anything beside it, so a verified copy
stays exactly as it was hashed (`from pathlib import Path`, `import types`):

''' + textwrap.indent(_LOAD_RECIPE, "    ") + '''
Do not load it with importlib's file loaders: they cache bytecode in a
`__pycache__` folder next to the file.

Generated; never edit it. The keyword sets are the compiler's own, frozen when
the export was written.
"""

from pygments.lexer import RegexLexer, bygroups, words
from pygments.token import (Comment, Keyword, Name, Number, Operator,
                            Punctuation, String, Text)

'''

# Run in the documentation environment with -I, from the written file's own
# folder: no repository module is reachable, so loading proves requirement 3.
# Deliberately not -B: the check must see what the recipe itself writes.
_STANDALONE_PROBE = r'''
from pathlib import Path
import json, sys, types
before = set(sys.modules)
path = sys.argv[1]
''' + _LOAD_RECIPE + r'''
foreign = sorted(name for name in set(sys.modules) - before
                 if name.split(".")[0] not in sys.stdlib_module_names
                 and name.split(".")[0] != "pygments")
texts = json.load(sys.stdin)
json.dump({"foreign": foreign, "aliases": module.BucharLexer.aliases,
           "tokens": [[[str(kind), value] for kind, value in lexer.get_tokens(t)]
                      for t in texts]}, sys.stdout)
'''


def _literal(name: str, opening: str, values, closing: str) -> str:
    items = textwrap.fill(", ".join(f'"{value}"' for value in sorted(values)),
                          width=75, initial_indent="    ",
                          subsequent_indent="    ")
    return f"{name} = {opening}\n{items}\n{closing}\n"


def standalone_source() -> str:
    """The standalone module text, with this module's sets frozen into it."""
    return (STANDALONE_HEADER
            + _literal("TYPE_KEYWORDS", "frozenset({", TYPE_KEYWORDS, "})")
            + _literal("CONSTANT_KEYWORDS", "frozenset({", CONSTANT_KEYWORDS,
                       "})")
            + _literal("_CONTROL", "[", _CONTROL, "]")
            + _literal("_OPERATORS", "[", _OPERATORS, "]")
            + _literal("_PUNCTUATION", "[", _PUNCTUATION, "]")
            + "\n\n" + inspect.getsource(BucharLexer))


def shipped_buchar_texts() -> list[tuple[str, str]]:
    """Every `buchar` fence of the rendered pages and every shipped example
    source, each with where it came from."""
    md = MarkdownIt("commonmark")
    found: list[tuple[str, str]] = []
    for page in shipped_docs.rendered_pages():
        for token in md.parse(page.read_text(encoding="utf-8")):
            info = (token.info or "").strip().split()
            if token.type == "fence" and info and info[0] == "buchar":
                found.append((f"{page.relative_to(ROOT).as_posix()}:"
                              f"{token.map[0] + 1}", token.content))
    for source in shipped_docs.example_sources():
        found.append((source.relative_to(ROOT).as_posix(),
                      source.read_text(encoding="utf-8")))
    return found


def write_standalone(path: Path) -> int:
    """Write the standalone lexer to `path`, then prove it is this one."""
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(standalone_source(), encoding="utf-8", newline="\n")

    texts = shipped_buchar_texts()
    present = set(path.parent.iterdir())
    probe = subprocess.run(
        [sys.executable, "-I", "-c", _STANDALONE_PROBE, str(path.resolve())],
        cwd=path.parent, input=json.dumps([t for _, t in texts]),
        capture_output=True, text=True, encoding="utf-8")
    if probe.returncode != 0:
        print(f"ERROR: {path} does not load on its own:\n{probe.stderr}",
              file=sys.stderr)
        return 1
    left = sorted(p.name for p in set(path.parent.iterdir()) - present)
    if left:
        print(f"ERROR: loading {path} wrote beside it: {', '.join(left)}",
              file=sys.stderr)
        return 1
    result = json.loads(probe.stdout)
    if result["foreign"]:
        print(f"ERROR: {path} imports outside the standard library and "
              f"Pygments: {', '.join(result['foreign'])}", file=sys.stderr)
        return 1
    if "buchar" not in result["aliases"]:
        print(f"ERROR: {path} does not carry the alias 'buchar'",
              file=sys.stderr)
        return 1
    lexer = BucharLexer()
    for (where, text), theirs in zip(texts, result["tokens"]):
        ours = [[str(kind), value] for kind, value in lexer.get_tokens(text)]
        if ours != theirs:
            print(f"ERROR: {path} lexes {where} differently from the "
                  f"renderer's lexer", file=sys.stderr)
            return 1
    print(f"{path}: {len(texts)} BUCHAR texts lex identically")
    return 0


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Print the derived keyword set, or write the standalone "
                    "lexer the web export carries.")
    parser.add_argument("--standalone", type=Path, metavar="PATH",
                        help="write the standalone lexer to PATH and check "
                             "that it lexes the shipped BUCHAR identically")
    args = parser.parse_args()
    if args.standalone:
        sys.exit(write_standalone(args.standalone))
    found = keywords()
    print(f"{len(found)} keywords from "
          f"{LEXSPEC.relative_to(ROOT).as_posix()}")
    print(" ".join(found))
    print(f"{len(_OPERATORS)} operators: {' '.join(_OPERATORS)}")
    print(f"{len(_PUNCTUATION)} punctuation: {' '.join(_PUNCTUATION)}")
