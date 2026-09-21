# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""BUBAS frontend snapshot configuration."""

import re

from ..process import ROOT, norm_text
from .frontend import FrontendAdapter, FrontendConfig


HEADER_RE = re.compile(r"^--\s+(lexing reference output:.*|parsing:.*|Full AST|Flattened AST)\s*--\s*$")
TOKEN_ID_RE = re.compile(r"\bid=\d+\b")


def normalize(text: str | None) -> str:
    cleaned = norm_text(text).replace("\\", "/")
    # `<repo>` is the alternative because norm_text now replaces the worktree
    # root before this runs, so the drive-letter form no longer reaches here.
    cleaned = re.sub(
        r"(?:[A-Za-z]:/[^:\r\n]*?|<repo>)"
        r"/tests/bubas/(programs|cases/frontend/smoke/[^/\r\n]+)",
        "tests/bubas/cases/frontend", cleaned,
    )
    cleaned = TOKEN_ID_RE.sub("id=<id>", cleaned)
    lines = [line for line in cleaned.splitlines()
             if not HEADER_RE.match(line.rstrip())]
    return "\n".join(lines).strip() + ("\n" if text else "")


GRAMMAR = ROOT / "languages" / "bubas" / "grammar" / "bubas.bgsyn"
ADAPTER = FrontendAdapter(FrontendConfig(
    language="bubas",
    extension="bas",
    cases_root=ROOT / "tests" / "bubas" / "cases" / "frontend",
    grammar=GRAMMAR,
    include_dir=GRAMMAR.parent / "modules",
    normalize=normalize,
))
