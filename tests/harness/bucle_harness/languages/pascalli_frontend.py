# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""PASCALLI frontend snapshot configuration."""

import re

from ..process import ROOT, norm_text
from .frontend import FrontendAdapter, FrontendConfig


TOKEN_ID_RE = re.compile(r"\bid=\d+\b")


def normalize(text: str | None) -> str:
    normalized = norm_text(text).replace("\\", "/")
    normalized = normalized.replace(
        "tests/pascalli/cases/frontend/smoke", "tests/pascalli/cases/frontend/smoke"
    ).replace(
        "tests/pascalli/cases/frontend/errors", "tests/pascalli/cases/frontend/errors"
    )
    # `<repo>` is the alternative because norm_text now replaces the worktree
    # root before this runs, so the drive-letter form no longer reaches here.
    normalized = re.sub(
        r"(?:[A-Za-z]:/[^:\r\n]*?|<repo>)/tests/pascalli/cases/frontend",
        "tests/pascalli/cases/frontend", normalized,
    )
    return TOKEN_ID_RE.sub("id=<id>", normalized)


GRAMMAR = ROOT / "languages" / "pascalli" / "grammar" / "pascalli.bgsyn"
ADAPTER = FrontendAdapter(FrontendConfig(
    language="pascalli",
    extension="pas",
    cases_root=ROOT / "tests" / "pascalli" / "cases" / "frontend",
    grammar=GRAMMAR,
    include_dir=GRAMMAR.parent,
    normalize=normalize,
))
