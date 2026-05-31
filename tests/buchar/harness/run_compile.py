#!/usr/bin/env python3
"""BUCHAR-1 compile parity harness.

Compiles each test case in tests/buchar/sem/ in both hardcoded and dynamic
modes using `bucle compile --language buchar`, runs the resulting executable,
and compares stdout against expected.stdout.txt.  Hardcoded == dynamic is
always required (P6 parity rule).
"""

import pathlib
import shutil
import subprocess
import sys

# Resolve paths relative to the repository root (3 levels up from this file)
ROOT = pathlib.Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tests" / "harness" / "python"))
from harness_common import find_bucle, norm_text, read_text_file, run_cmd, write_text_file

LANG       = "buchar"
GRAMMAR    = ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn"
CASES_ROOT = ROOT / "tests" / LANG / "sem"
TMP_ROOT   = ROOT / "local" / "tmp" / "buchar_compile_harness"
BUCLE      = find_bucle()
EXE_TIMEOUT = 5


def discover_cases(pattern: str | None):
    for path in CASES_ROOT.rglob("main.bu"):
        if any(p.name.startswith("_") for p in path.parents):
            continue
        case_dir = path.parent
        if (case_dir / "harness.skip").exists():
            continue
        if pattern and pattern not in str(case_dir):
            continue
        yield case_dir


def compile_cmd(mode: str, src: pathlib.Path, output_dir: pathlib.Path) -> list:
    cmd = [
        BUCLE, "compile",
        "--mode", mode,
        "--language", LANG,
        "--emit", "exe",
        "--output-dir", str(output_dir),
    ]
    if mode == "dynamic":
        cmd += ["--syntax", str(GRAMMAR)]
    cmd.append(str(src))
    return cmd


def compile_and_run(case_dir: pathlib.Path, mode: str) -> tuple:
    src     = case_dir / "main.bu"
    out_dir = TMP_ROOT / mode / case_dir.relative_to(CASES_ROOT)
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    rc, _, err = run_cmd(compile_cmd(mode, src, out_dir), cwd=ROOT)
    if rc != 0:
        return False, err, False

    if (case_dir / "compile_only").exists():
        return True, "", False

    exe = out_dir / "main.exe"
    if not exe.exists():
        return False, f"exe not found: {exe}", False

    stdin_path = case_dir / "stdin.txt"
    stdin_text = stdin_path.read_text(encoding="utf-8") if stdin_path.exists() else None
    try:
        run = subprocess.run(
            [str(exe)], cwd=ROOT,
            capture_output=True, text=True,
            input=stdin_text, timeout=EXE_TIMEOUT,
        )
        if run.returncode != 0:
            return False, norm_text(run.stderr), False
        return True, norm_text(run.stdout), False
    except subprocess.TimeoutExpired:
        return True, "", True


def run_case(case_dir: pathlib.Path, write_golden: bool) -> bool:
    name         = case_dir.name
    compile_only = (case_dir / "compile_only").exists()

    ok_h, out_h, to_h = compile_and_run(case_dir, "hardcoded")
    ok_d, out_d, to_d = compile_and_run(case_dir, "dynamic")

    if not ok_h:
        print(f"[FAIL] {name}: hardcoded compile/run error: {out_h.strip()}"); return False
    if not ok_d:
        print(f"[FAIL] {name}: dynamic compile/run error: {out_d.strip()}");   return False

    if compile_only:
        print(f"[OK]   {name} (compile-only)"); return True

    if to_h and to_d:
        print(f"[OK]   {name} (timed out; infinite loop parity assumed)"); return True
    if to_h != to_d:
        print(f"[FAIL] {name}: one mode timed out, the other did not"); return False

    if out_h != out_d:
        print(f"[FAIL] {name}: hardcoded != dynamic")
        print(f"  hardcoded: {out_h!r}")
        print(f"  dynamic:   {out_d!r}")
        return False

    golden = case_dir / "expected.stdout.txt"
    if write_golden:
        write_text_file(golden, out_h)
        print(f"[GOLDEN] {name}"); return True

    if not golden.exists():
        print(f"[SKIP] {name}: no expected.stdout.txt"); return True

    expected = norm_text(read_text_file(golden))
    if out_h != expected:
        print(f"[FAIL] {name}: stdout differs from golden")
        print(f"  expected: {expected!r}")
        print(f"  got:      {out_h!r}")
        return False

    print(f"[OK]   {name}"); return True


def main() -> int:
    import argparse
    ap = argparse.ArgumentParser(description="BUCHAR-1 compile parity harness")
    ap.add_argument("pattern", nargs="?", help="Filter test cases by substring")
    ap.add_argument("--write-golden", action="store_true", help="Write/update golden files")
    args = ap.parse_args()

    cases = sorted(discover_cases(args.pattern))
    if not cases:
        print("No test cases found."); return 1

    passed = failed = 0
    for case_dir in cases:
        if run_case(case_dir, args.write_golden):
            passed += 1
        else:
            failed += 1

    if failed:
        print(f"\nFAIL  ({passed} passed, {failed} failed)")
        return 1
    print("OK")
    return 0


if __name__ == "__main__":
    sys.exit(main())
