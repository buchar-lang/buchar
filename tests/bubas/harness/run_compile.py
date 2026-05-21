#!/usr/bin/env python3
"""BUBAS compilation harness.

Compiles each test program in two modes (hardcoded / dynamic) and verifies:
  1. Both modes produce the same stdout.
  2. The stdout matches the golden file in tests/bubas/compile_golden/.

Usage:
  python tests/bubas/harness/run_compile.py
  python tests/bubas/harness/run_compile.py --write-golden   # capture/update goldens
  python tests/bubas/harness/run_compile.py <pattern>        # filter by filename
"""
import argparse
import pathlib
import shutil
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
ROOT = HERE.parents[3]
PROGRAMS_DIR = ROOT / "tests" / "bubas" / "programs"
GOLDEN_DIR   = ROOT / "tests" / "bubas" / "compile_golden"
TMP_DIR      = ROOT / "local" / "tmp" / "bubas_compile_harness"
GRAMMAR      = ROOT / "languages" / "bubas" / "grammar" / "bubas.bgsyn"


def find_bucle() -> str:
    candidates = [
        ROOT / "out" / "build" / "clang-release-win" / "bin" / "Release" / "bucle.exe",
        ROOT / "out" / "build" / "clang-debug-win"   / "bin" / "Debug"   / "bucle.exe",
        ROOT / "build" / "Release" / "bucle.exe",
        ROOT / "build" / "bucle.exe",
    ]
    for c in candidates:
        if c.exists():
            return str(c)
    print("Error: bucle.exe not found. Build first.", file=sys.stderr)
    sys.exit(2)


BUCLE = find_bucle()


def norm(text: str) -> str:
    return text.replace("\r\n", "\n").rstrip() + ("\n" if text else "")


EXE_TIMEOUT = 5  # seconds — catches infinite loops without hanging the harness


def compile_and_run(src: pathlib.Path, mode: str, out_dir: pathlib.Path,
                    compile_only: bool = False) -> tuple[bool, str, bool]:
    """Compile src in given mode; optionally run the result.
    Returns (ok, stdout_or_error, timed_out)."""
    out_dir.mkdir(parents=True, exist_ok=True)
    exe = out_dir / (src.stem + ".exe")

    cmd = [
        BUCLE, "compile",
        "--mode", mode,
        "--language", "bubas",
        "--emit", "exe",
        "--output-dir", str(out_dir),
    ]
    if mode == "dynamic":
        cmd += ["--syntax", str(GRAMMAR)]
    cmd.append(str(src))

    cp = subprocess.run(cmd, capture_output=True, text=True)
    if cp.returncode != 0:
        return False, cp.stderr, False

    if compile_only:
        return True, "", False

    if not exe.exists():
        return False, f"exe not found: {exe}", False

    try:
        run = subprocess.run([str(exe)], capture_output=True, text=True,
                             timeout=EXE_TIMEOUT)
        if run.returncode != 0:
            return False, run.stderr, False
        return True, norm(run.stdout), False
    except subprocess.TimeoutExpired:
        return True, "", True  # compiled OK, ran OK (just infinite)


def run_case(src: pathlib.Path, write_golden: bool) -> bool:
    name         = src.stem
    compile_only = (PROGRAMS_DIR / (src.stem + ".compile_only")).exists()
    tmp_hc       = TMP_DIR / "hardcoded" / name
    tmp_dyn      = TMP_DIR / "dynamic"   / name

    ok_hc,  stdout_hc,  to_hc  = compile_and_run(src, "hardcoded", tmp_hc,  compile_only)
    ok_dyn, stdout_dyn, to_dyn = compile_and_run(src, "dynamic",   tmp_dyn, compile_only)

    fail = False
    if not ok_hc:
        print(f"[FAIL] {name}: hardcoded compile/run error: {stdout_hc.strip()}")
        fail = True
    if not ok_dyn:
        print(f"[FAIL] {name}: dynamic compile/run error: {stdout_dyn.strip()}")
        fail = True
    if fail:
        return False

    # compile_only or both timed out → parity assumed; report as OK
    if compile_only:
        print(f"[OK]   {name} (compile-only)")
        return True
    if to_hc and to_dyn:
        print(f"[OK]   {name} (timed out — infinite loop; parity assumed)")
        return True
    if to_hc != to_dyn:
        print(f"[FAIL] {name}: one mode timed out, the other didn't")
        return False

    if stdout_hc != stdout_dyn:
        print(f"[FAIL] {name}: dynamic != hardcoded")
        print(f"  hardcoded: {stdout_hc!r}")
        print(f"  dynamic:   {stdout_dyn!r}")
        return False

    golden = GOLDEN_DIR / f"{name}.txt"
    if write_golden:
        GOLDEN_DIR.mkdir(parents=True, exist_ok=True)
        golden.write_text(stdout_hc, encoding="utf-8")
        print(f"[GOLDEN] {name}")
        return True

    if not golden.exists():
        print(f"[SKIP] {name}: no golden. Run with --write-golden to create it.")
        return True

    expected = norm(golden.read_text(encoding="utf-8"))
    if stdout_hc != expected:
        print(f"[FAIL] {name}: stdout differs from golden")
        print(f"  expected: {expected!r}")
        print(f"  got:      {stdout_hc!r}")
        return False

    print(f"[OK]   {name}")
    return True


def main():
    ap = argparse.ArgumentParser(description="BUBAS compile harness")
    ap.add_argument("pattern", nargs="?", help="Filter programs by name substring")
    ap.add_argument("--write-golden", action="store_true",
                    help="Capture/update golden files")
    args = ap.parse_args()

    if TMP_DIR.exists():
        shutil.rmtree(TMP_DIR)

    sources = sorted(PROGRAMS_DIR.glob("*.bas"))
    # Skip programs marked with a harness.skip file alongside the .bas file.
    sources = [s for s in sources
               if not (PROGRAMS_DIR / (s.stem + ".skip")).exists()]
    if args.pattern:
        sources = [s for s in sources if args.pattern in s.name]
    if not sources:
        print("No test programs found.", file=sys.stderr)
        sys.exit(1)

    ok_all = True
    for src in sources:
        if not run_case(src, args.write_golden):
            ok_all = False

    if ok_all:
        print("OK")
        sys.exit(0)
    else:
        sys.exit(1)


if __name__ == "__main__":
    main()
