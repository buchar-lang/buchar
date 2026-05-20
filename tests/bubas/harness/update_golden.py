#!/usr/bin/env python3
"""Bootstrap or refresh golden AST files for the BUBAS parse harness.

Usage:
  python update_golden.py                   # overwrite all goldens
  python update_golden.py --write-missing   # only write missing goldens
  python update_golden.py t01 t09           # filter by name fragment
"""

import pathlib
import re
import subprocess
import sys

HEADER_RE = re.compile(r"^--\s+(parsing.*|Full AST|Flattened AST)\s*--\s*$")

HERE   = pathlib.Path(__file__).resolve().parent
ROOT   = next(p for p in [HERE] + list(HERE.parents) if (p / "CMakeLists.txt").exists())
PROGS  = HERE.parent / "programs"
GOLDEN = HERE.parent / "golden"
IS_WIN = sys.platform.startswith("win")


def find_bubas() -> str:
    import os
    env = os.environ.get("BUBAS") or os.environ.get("BUBAS_EXE")
    if env:
        return env
    exe = "bubas.exe" if IS_WIN else "bubas"
    for cand in [
        ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release" / exe,
        ROOT / "out" / "build" / "clang-debug-win"   / "bin" / "Debug"   / exe,
        ROOT / "build" / "Release" / exe,
        ROOT / "build" / exe,
    ]:
        if cand.exists():
            return str(cand)
    print("Error: bubas executable not found. Build first or set BUBAS env var.",
          file=sys.stderr)
    sys.exit(2)


def run_parse(bubas: str, bas_file: pathlib.Path) -> str:
    result = subprocess.run(
        [bubas, "parse", "--print-ast", str(bas_file)],
        capture_output=True, text=True
    )
    raw = (result.stdout or "") + (result.stderr or "")
    # Strip banner/header lines so goldens don't embed absolute paths.
    lines = [l for l in raw.splitlines() if not HEADER_RE.match(l.rstrip())]
    return "\n".join(lines).strip() + "\n"


def main():
    args = sys.argv[1:]
    write_missing = "--write-missing" in args
    fragments = [a for a in args if not a.startswith("--")]

    bubas = find_bubas()
    GOLDEN.mkdir(parents=True, exist_ok=True)

    bas_files = sorted(PROGS.glob("*.bas"))
    if fragments:
        bas_files = [f for f in bas_files if any(frag in f.name for frag in fragments)]

    written = skipped = 0
    for bas in bas_files:
        golden_path = GOLDEN / (bas.stem + ".txt")
        if write_missing and golden_path.exists():
            skipped += 1
            continue
        output = run_parse(bubas, bas)
        golden_path.write_text(output, encoding="utf-8")
        print(f"  wrote {golden_path.name}")
        written += 1

    print(f"Done — {written} written, {skipped} skipped.")


if __name__ == "__main__":
    main()
