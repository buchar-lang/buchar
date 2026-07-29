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
import re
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
EXPECTED_COMPILE_LOG = "expected.compile_log.txt"

# `@snapshot` / `@save` write real files during compilation, and their content is
# the whole point of those operators -- so unlike `@log`'s file sink, it has to be
# a golden. A case opts in by carrying an `expected.saved/` directory; every file
# in it is compared against the same relative name under the sink below, which
# the case's own `file = "..."` paths must therefore target.
EXPECTED_SAVED_DIR = "expected.saved"
SAVE_SINK = ROOT / "local" / "tmp" / "buchar_save_sink"

# Compiler chrome dropped from a compile log before it is compared. The `wrote`
# lines embed the harness's per-mode output directory, so keeping them would make
# every log differ between hardcoded and dynamic for a reason that has nothing to
# do with the program.
COMPILE_LOG_CHROME = ("Bucle - ", "Created as part of the Buchar", "wrote ")

# Clock fields emitted by `@log[date, time, elapsed]`, replaced by placeholders
# so a clock-bearing case can be goldened at all: the compiler writes the real
# `[2026-07-29] [17:49:42] [+0.002s]`, and a golden holding that would fail
# tomorrow, one second later, and on a faster machine respectively.
#
# Substituting is not a weakened assertion. Each pattern matches only a
# correctly shaped field, so a malformed timestamp is left alone and the golden
# mismatches -- the placeholder proves the format as much as it hides the value.
#
# Applies only to the compile-log channel; the error and stdout goldens are
# untouched.
COMPILE_LOG_SUBS = (
    (re.compile(r"\d{4}-\d{2}-\d{2}"), "<date>"),
    (re.compile(r"\d{2}:\d{2}:\d{2}"), "<time>"),
    (re.compile(r"\+\d+\.\d{3}s"),     "<elapsed>"),
)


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


def extract_compile_log(text: str) -> str:
    """The compile-time output a case asserts on: `@log` lines and nothing else.

    Compile-time output from a *successful* compile is observed by no other
    channel -- `expected.error.txt` only ever sees a compile that failed -- so
    this is what makes the Symbolic VM's `@log` operator testable.
    """
    kept = [ln for ln in text.splitlines() if not ln.startswith(COMPILE_LOG_CHROME)]
    out = "\n".join(kept)
    for pattern, replacement in COMPILE_LOG_SUBS:
        out = pattern.sub(replacement, out)
    return norm_text(out)


def check_compile_log(case_dir: pathlib.Path, name: str, log_h: str, log_d: str,
                      write_golden: bool) -> bool:
    """Compare compile-time output across modes, then against its golden.

    Silent unless the case opts in with an `expected.compile_log.txt`: a case
    that emits nothing at compile time has nothing to say here.
    """
    golden = case_dir / EXPECTED_COMPILE_LOG

    if write_golden:
        if log_h.strip():
            write_text_file(golden, log_h)
            print(f"[GOLDEN] {name} (compile log)")
        return True

    if not golden.exists():
        return True

    if log_h != log_d:
        print(f"[FAIL] {name}: hardcoded compile log != dynamic compile log")
        print(f"  hardcoded: {log_h!r}")
        print(f"  dynamic:   {log_d!r}")
        return False

    expected = norm_text(read_text_file(golden))
    if log_h != expected:
        print(f"[FAIL] {name}: compile log differs from golden")
        print(f"  expected: {expected!r}")
        print(f"  got:      {log_h!r}")
        return False
    return True


def snapshot_saved() -> dict:
    """Every file the compile left in the save sink, keyed by relative path."""
    if not SAVE_SINK.exists():
        return {}
    found = {}
    for path in sorted(SAVE_SINK.rglob("*")):
        if path.is_file():
            rel = path.relative_to(SAVE_SINK).as_posix()
            found[rel] = norm_text(path.read_text(encoding="utf-8"))
    return found


def check_saved(case_dir: pathlib.Path, name: str, saved_h: dict, saved_d: dict,
                write_golden: bool) -> bool:
    """Compare files written at compile time across modes, then against goldens.

    Silent unless the case opts in with an `expected.saved/` directory. Wiping
    the sink before every compile (see `compile_case`) is what makes this an
    assertion rather than a coincidence: without it the dynamic run could simply
    find what the hardcoded run wrote, and parity would be vacuous.
    """
    golden_dir = case_dir / EXPECTED_SAVED_DIR

    if write_golden:
        if saved_h:
            golden_dir.mkdir(parents=True, exist_ok=True)
            for rel, text in saved_h.items():
                target = golden_dir / rel
                target.parent.mkdir(parents=True, exist_ok=True)
                write_text_file(target, text)
            print(f"[GOLDEN] {name} (saved files)")
        return True

    if not golden_dir.is_dir():
        return True

    expected = {}
    for path in sorted(golden_dir.rglob("*")):
        if path.is_file():
            rel = path.relative_to(golden_dir).as_posix()
            expected[rel] = norm_text(read_text_file(path))

    if saved_h != saved_d:
        print(f"[FAIL] {name}: hardcoded saved files != dynamic saved files")
        print(f"  hardcoded: {sorted(saved_h)}")
        print(f"  dynamic:   {sorted(saved_d)}")
        return False

    if sorted(saved_h) != sorted(expected):
        print(f"[FAIL] {name}: saved file set differs from golden")
        print(f"  expected: {sorted(expected)}")
        print(f"  got:      {sorted(saved_h)}")
        return False

    for rel, want in expected.items():
        if saved_h[rel] != want:
            print(f"[FAIL] {name}: saved file '{rel}' differs from golden")
            print(f"  expected: {want!r}")
            print(f"  got:      {saved_h[rel]!r}")
            return False
    return True


def compile_case(case_dir: pathlib.Path, mode: str) -> tuple[int, str, pathlib.Path]:
    src     = case_dir / "main.bu"
    out_dir = TMP_ROOT / mode / case_dir.relative_to(CASES_ROOT)
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    # Always wipe the save sink, not just for cases that assert on it: a stale
    # `.buex` from an earlier run must never be able to satisfy an `@load` whose
    # `@save` was removed, in this case or any other.
    if SAVE_SINK.exists():
        shutil.rmtree(SAVE_SINK)

    rc, out, err = run_cmd(compile_cmd(mode, src, out_dir), cwd=ROOT)
    return rc, normalize_compile_log(out + err), out_dir


def compile_and_run(case_dir: pathlib.Path, mode: str) -> tuple:
    """(ok, program stdout, timed out, compile-time output, saved files)."""
    rc, compile_log, out_dir = compile_case(case_dir, mode)
    emitted = extract_compile_log(compile_log)
    # Snapshot before the program runs: what a compile wrote is a property of the
    # compile, and the executable must not be able to change it.
    saved = snapshot_saved()
    if rc != 0:
        return False, compile_log, False, emitted, saved

    if (case_dir / "compile_only").exists():
        return True, "", False, emitted, saved

    exe = out_dir / "main.exe"
    if not exe.exists():
        return False, f"exe not found: {exe}", False, emitted, saved

    stdin_path = case_dir / "stdin.txt"
    stdin_text = stdin_path.read_text(encoding="utf-8") if stdin_path.exists() else None
    try:
        run = subprocess.run(
            [str(exe)], cwd=ROOT,
            capture_output=True, text=True,
            input=stdin_text, timeout=EXE_TIMEOUT,
        )
        if run.returncode != 0:
            return False, norm_text(run.stderr), False, emitted, saved
        return True, norm_text(run.stdout), False, emitted, saved
    except subprocess.TimeoutExpired:
        return True, "", True, emitted, saved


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

    ok_h, out_h, to_h, log_h, saved_h = compile_and_run(case_dir, "hardcoded")
    ok_d, out_d, to_d, log_d, saved_d = compile_and_run(case_dir, "dynamic")

    if not ok_h:
        print(f"[FAIL] {name}: hardcoded compile/run error: {out_h.strip()}"); return False
    if not ok_d:
        print(f"[FAIL] {name}: dynamic compile/run error: {out_d.strip()}");   return False

    # Before the compile-only exit: compile-time output is the whole point of a
    # case that never runs anything.
    if not check_compile_log(case_dir, name, log_h, log_d, write_golden):
        return False

    # Same reasoning as the compile log, one step further: a file written during
    # compilation is observed by no other channel at all.
    if not check_saved(case_dir, name, saved_h, saved_d, write_golden):
        return False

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
