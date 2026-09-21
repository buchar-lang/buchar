#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Run BUCHAR formatter goldens through both fused and cut release CLIs."""

import difflib
import pathlib
import subprocess
import sys


SCRIPT_DIR = pathlib.Path(__file__).parent.resolve()
REPO_ROOT = SCRIPT_DIR.parent.parent.parent

sys.path.insert(0, str(REPO_ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)


def find_binary(name: str) -> pathlib.Path:
    """Locate one CLI in the selected release tree.

    Both the fused and the cut CLI come from the same tree: taking each from
    whichever tree happens to hold it would compare two different builds.
    """
    candidate = bucle_locator.resolve_dir(root=REPO_ROOT) / name
    if not candidate.exists():
        raise FileNotFoundError(f"{name} not found beside the selected bucle: {candidate}")
    return candidate


def strip_banner(text: str, product: str) -> str:
    lines = text.splitlines(keepends=True)
    if len(lines) >= 2 and lines[0].startswith(product) and lines[1].startswith("Created as part"):
        return "".join(lines[2:])
    return text


def run_case(source: pathlib.Path, golden: str, executable: pathlib.Path, cut: bool) -> bool:
    command = [str(executable), "fmt"]
    if not cut:
        command.extend(["--language", "buchar"])
    command.append(str(source))
    result = subprocess.run(command, capture_output=True, text=True)
    product = "Buchar -" if cut else "Bucle -"
    actual = strip_banner(result.stdout, product).rstrip("\r\n")
    label = f"{executable.name}:{source.name}"

    if result.returncode != 0:
        print(f"[FAIL] {label}: formatter exited {result.returncode}")
        if result.stderr:
            print(result.stderr.rstrip())
        return False
    if actual == golden:
        print(f"[OK]   {label}")
        return True

    print(f"[FAIL] {label}")
    print("".join(difflib.unified_diff(
        golden.splitlines(keepends=True),
        actual.splitlines(keepends=True),
        fromfile=f"{source.name}.fmt.golden",
        tofile=f"{source.name}.fmt.actual",
    ))[:4000])
    return False


def main() -> int:
    try:
        fused = find_binary("bucle.exe")
        cut = find_binary("buchar.exe")
    except FileNotFoundError as error:
        print(f"ERROR: {error}")
        return 2

    failed = 0
    cases = sorted(SCRIPT_DIR.glob("*.bu"))
    for source in cases:
        golden_path = source.with_suffix(source.suffix + ".fmt.golden")
        if not golden_path.exists():
            print(f"[FAIL] {source.name}: missing golden")
            failed += 1
            continue
        golden = golden_path.read_text(encoding="utf-8").rstrip("\r\n")
        failed += not run_case(source, golden, fused, False)
        failed += not run_case(source, golden, cut, True)

    print(f"\n{len(cases) * 2 - failed} passed, {failed} failed.")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
