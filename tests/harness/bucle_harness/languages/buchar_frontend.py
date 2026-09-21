# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""BUCHAR frontend snapshot configuration."""

import re

from ..process import ROOT, norm_text
from .frontend import FrontendAdapter, FrontendConfig


TOKEN_ID_RE = re.compile(r"\bid=\d+\b")


def normalize(text: str | None) -> str:
    cleaned = norm_text(text).replace("\\", "/")
    # `<repo>` is the alternative because norm_text now replaces the worktree
    # root before this runs, so the drive-letter form no longer reaches here.
    # Both spellings are still accepted: a golden recorded either way matches.
    cleaned = re.sub(
        r"(?:[A-Za-z]:/[^:\r\n]*?|<repo>)/tests/buchar/cases/frontend",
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
