"""BUCHAR frontend snapshot configuration."""

import re

from ..process import ROOT, norm_text
from .frontend import FrontendAdapter, FrontendConfig


TOKEN_ID_RE = re.compile(r"\bid=\d+\b")


def normalize(text: str | None) -> str:
    cleaned = norm_text(text).replace("\\", "/")
    cleaned = re.sub(
        r"[A-Za-z]:/[^:\r\n]*?/tests/buchar/cases/frontend",
        "tests/buchar/cases/frontend", cleaned,
    )
    return TOKEN_ID_RE.sub("id=<id>", cleaned)


GRAMMAR = ROOT / "languages" / "buchar" / "grammar" / "buchar.bgsyn"
ADAPTER = FrontendAdapter(FrontendConfig(
    language="buchar",
    extension="bu",
    cases_root=ROOT / "tests" / "buchar" / "cases" / "frontend",
    grammar=GRAMMAR,
    include_dir=GRAMMAR.parent,
    normalize=normalize,
))
