#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""
check_bgsyn_extension.py - the .bgsyn extension's Parse Tree view against the
bulab it hosts (CLI/BUCLE-LAB-3).

The view's helpers live in editors/vscode/bucle-grammar-bgsyn/extension/bulab.js,
free of the VS Code API, so plain Node runs them: check_bgsyn_extension.js
feeds them bulab's real diagnostics and pages, and checks that a node click
selects exactly the source token the page shows, through UTF-8, CRLF and a
byte-order mark.

  python tests/editors/check_bgsyn_extension.py --build dev

Exit code: 0 when every check passes, or when Node is absent (a [SKIP] line
says so); 1 when a check fails; 2 when bulab cannot be found.
"""

import argparse
import pathlib
import shutil
import subprocess
import sys
import tempfile


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT = SCRIPT_DIR.parent.parent

sys.path.insert(0, str(REPO_ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--build", required=True, choices=["dev", "stable"])
    args = parser.parse_args()

    name = "bulab.exe" if sys.platform.startswith("win") else "bulab"
    bulab = bucle_locator.resolve_dir(args.build, REPO_ROOT) / name
    if not bulab.is_file():
        print(f"error: {bulab} not found; build the {args.build} preset first")
        return 2
    node = shutil.which("node")
    if node is None:
        print("[SKIP] the .bgsyn extension checks: Node.js is not on PATH")
        return 0

    with tempfile.TemporaryDirectory(prefix="bgsyn-extension-") as scratch:
        result = subprocess.run(
            [node, str(SCRIPT_DIR / "check_bgsyn_extension.js"), str(bulab),
             str(REPO_ROOT), scratch])
    return result.returncode


if __name__ == "__main__":
    raise SystemExit(main())
