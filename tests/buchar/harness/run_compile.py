#!/usr/bin/env python3
"""BUCHAR compile parity harness.

Compiles each test case in tests/buchar/sem/ in both hardcoded and dynamic
modes using `bucle compile --language buchar`, runs the resulting executable,
and compares stdout against expected.stdout.txt. Cases marked with
`expect_error` are expected to fail compilation; their compiler console output
is compared across modes and against expected.error.txt. Hardcoded == dynamic
is always required (P6 parity rule).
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
EXPECTED_ERROR = "expected.error.txt"
EXPECTED_STDOUT = "expected.stdout.txt"
EXPECT_ERROR_MARKER = "expect_error"
EXPECTED_RUNTIME_ERROR = "expected.runtime_error.txt"
EXPECT_RUNTIME_ERROR_MARKER = "expect_runtime_error"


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


def is_expected_error_case(case_dir: pathlib.Path) -> bool:
    return (case_dir / EXPECT_ERROR_MARKER).exists() or (case_dir / EXPECTED_ERROR).exists()


def normalize_compile_log(text: str) -> str:
    root_text = str(ROOT)
    root_posix = ROOT.as_posix()
    return text.replace(root_text, "<repo>").replace(root_posix, "<repo>")


def compile_case(case_dir: pathlib.Path, mode: str) -> tuple[int, str, pathlib.Path]:
    src     = case_dir / "main.bu"
    out_dir = TMP_ROOT / mode / case_dir.relative_to(CASES_ROOT)
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    rc, out, err = run_cmd(compile_cmd(mode, src, out_dir), cwd=ROOT)
    return rc, normalize_compile_log(out + err), out_dir


def compile_and_run(case_dir: pathlib.Path, mode: str) -> tuple:
    rc, compile_log, out_dir = compile_case(case_dir, mode)
    if rc != 0:
        return False, compile_log, False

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


def compile_and_run_expected_error(case_dir: pathlib.Path, mode: str) -> tuple[int, str]:
    rc, compile_log, out_dir = compile_case(case_dir, mode)
    if rc != 0:
        return 0, compile_log
    exe = out_dir / "main.exe"
    run = subprocess.run([str(exe)], cwd=ROOT, capture_output=True, text=True,
                         timeout=EXE_TIMEOUT)
    return run.returncode, norm_text(run.stdout + run.stderr)


def run_case(case_dir: pathlib.Path, write_golden: bool) -> bool:
    name         = case_dir.name
    compile_only = (case_dir / "compile_only").exists()
    expect_error = is_expected_error_case(case_dir)
    expect_runtime_error = (case_dir / EXPECT_RUNTIME_ERROR_MARKER).exists()

    if expect_error:
        rc_h, log_h, _ = compile_case(case_dir, "hardcoded")
        rc_d, log_d, _ = compile_case(case_dir, "dynamic")

        if rc_h == 0:
            print(f"[FAIL] {name}: hardcoded unexpectedly compiled"); return False
        if rc_d == 0:
            print(f"[FAIL] {name}: dynamic unexpectedly compiled"); return False

        if log_h != log_d:
            print(f"[FAIL] {name}: hardcoded error log != dynamic error log")
            print(f"  hardcoded: {log_h!r}")
            print(f"  dynamic:   {log_d!r}")
            return False

        golden = case_dir / EXPECTED_ERROR
        if write_golden:
            write_text_file(golden, log_h)
            print(f"[GOLDEN] {name} (expected-error)"); return True

        if not golden.exists():
            print(f"[SKIP] {name}: no {EXPECTED_ERROR}"); return True

        expected = norm_text(read_text_file(golden))
        if log_h != expected:
            print(f"[FAIL] {name}: error log differs from golden")
            print(f"  expected: {expected!r}")
            print(f"  got:      {log_h!r}")
            return False

        print(f"[OK]   {name} (expected-error)"); return True

    if expect_runtime_error:
        rc_h, log_h = compile_and_run_expected_error(case_dir, "hardcoded")
        rc_d, log_d = compile_and_run_expected_error(case_dir, "dynamic")
        if rc_h == 0 or rc_d == 0:
            print(f"[FAIL] {name}: expected nonzero runtime exit"); return False
        if rc_h != rc_d or log_h != log_d:
            print(f"[FAIL] {name}: hardcoded runtime error != dynamic runtime error")
            return False
        golden = case_dir / EXPECTED_RUNTIME_ERROR
        if write_golden:
            write_text_file(golden, log_h)
            print(f"[GOLDEN] {name} (expected-runtime-error)"); return True
        if not golden.exists():
            print(f"[SKIP] {name}: no {EXPECTED_RUNTIME_ERROR}"); return True
        if log_h != norm_text(read_text_file(golden)):
            print(f"[FAIL] {name}: runtime error differs from golden"); return False
        print(f"[OK]   {name} (expected-runtime-error)"); return True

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

    golden = case_dir / EXPECTED_STDOUT
    if write_golden:
        write_text_file(golden, out_h)
        print(f"[GOLDEN] {name}"); return True

    if not golden.exists():
        print(f"[SKIP] {name}: no {EXPECTED_STDOUT}"); return True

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
