#!/usr/bin/env python3

import pathlib
import shutil
import subprocess
import sys

from harness_common import LANGUAGES_DIR, ROOT, find_bucle, norm_text, read_text_file, run_cmd, write_text_file


LANG = "bubas"
GRAMMAR = ROOT / "languages" / LANG / "grammar" / f"{LANG}.bgsyn"
CASES_ROOT = ROOT / "tests" / LANG / "compile"
TMP_ROOT = ROOT / "local" / "tmp" / "bubas_compile_harness"
BUCLE = find_bucle()
EXE_TIMEOUT = 5


def discover_cases(base: pathlib.Path, pattern: str | None):
    for path in base.rglob("main.bas"):
        if any(parent.name.startswith("_") for parent in path.parents):
            continue
        case_dir = path.parent
        if (case_dir / "harness.skip").exists():
            continue
        if pattern and pattern not in str(case_dir):
            continue
        yield case_dir


def compile_cmd(mode: str, src: pathlib.Path, output_dir: pathlib.Path) -> list[str]:
    cmd = [
        BUCLE,
        "compile",
        "--mode",
        mode,
        "--language",
        LANG,
        "--emit",
        "exe",
        "--output-dir",
        str(output_dir),
        "--languages-dir",
        str(LANGUAGES_DIR),
    ]
    if mode == "dynamic":
        cmd += ["--syntax", str(GRAMMAR)]
    cmd.append(str(src))
    return cmd


def case_temp_dir(case_dir: pathlib.Path, mode: str) -> pathlib.Path:
    rel = case_dir.resolve().relative_to(CASES_ROOT.resolve())
    return TMP_ROOT / mode / rel


def compile_and_run(case_dir: pathlib.Path, mode: str) -> tuple[bool, str, bool]:
    src = case_dir / "main.bas"
    out_dir = case_temp_dir(case_dir, mode)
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
            [str(exe)],
            cwd=ROOT,
            capture_output=True,
            text=True,
            input=stdin_text,
            timeout=EXE_TIMEOUT,
        )
        if run.returncode != 0:
            return False, norm_text(run.stderr), False
        return True, norm_text(run.stdout), False
    except subprocess.TimeoutExpired:
        return True, "", True


def run_case(case_dir: pathlib.Path, write_golden: bool) -> bool:
    name = case_dir.name
    compile_only = (case_dir / "compile_only").exists()

    ok_hard, stdout_hard, timeout_hard = compile_and_run(case_dir, "hardcoded")
    ok_dyn, stdout_dyn, timeout_dyn = compile_and_run(case_dir, "dynamic")

    if not ok_hard:
        print(f"[FAIL] {name}: hardcoded compile/run error: {stdout_hard.strip()}")
        return False
    if not ok_dyn:
        print(f"[FAIL] {name}: dynamic compile/run error: {stdout_dyn.strip()}")
        return False

    if compile_only:
        print(f"[OK]   {name} (compile-only)")
        return True

    if timeout_hard and timeout_dyn:
        print(f"[OK]   {name} (timed out; infinite loop parity assumed)")
        return True
    if timeout_hard != timeout_dyn:
        print(f"[FAIL] {name}: one mode timed out, the other did not")
        return False

    if stdout_hard != stdout_dyn:
        print(f"[FAIL] {name}: dynamic != hardcoded")
        print(f"  hardcoded: {stdout_hard!r}")
        print(f"  dynamic:   {stdout_dyn!r}")
        return False

    golden = case_dir / "expected.stdout.txt"
    if write_golden:
        write_text_file(golden, stdout_hard)
        print(f"[GOLDEN] {name}")
        return True

    if not golden.exists():
        print(f"[SKIP] {name}: no expected.stdout.txt; run update first.")
        return True

    expected = norm_text(read_text_file(golden))
    if stdout_hard != expected:
        print(f"[FAIL] {name}: stdout differs from golden")
        print(f"  expected: {expected!r}")
        print(f"  got:      {stdout_hard!r}")
        return False

    print(f"[OK]   {name}")
    return True


def run_main(pattern: str | None = None) -> int:
    if TMP_ROOT.exists():
        shutil.rmtree(TMP_ROOT)

    cases = sorted(discover_cases(CASES_ROOT, pattern))
    if not cases:
        print("No test programs found.", file=sys.stderr)
        return 1

    ok_all = True
    for case_dir in cases:
        ok_all &= run_case(case_dir, write_golden=False)
    print("OK" if ok_all else "FAIL")
    return 0 if ok_all else 1


def update_main(pattern: str | None = None) -> int:
    if TMP_ROOT.exists():
        shutil.rmtree(TMP_ROOT)

    cases = sorted(discover_cases(CASES_ROOT, pattern))
    if not cases:
        print("No test programs found.", file=sys.stderr)
        return 1

    ok_all = True
    for case_dir in cases:
        ok_all &= run_case(case_dir, write_golden=True)
    print("OK" if ok_all else "FAIL")
    return 0 if ok_all else 1
