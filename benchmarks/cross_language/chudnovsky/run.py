#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language Chudnovsky benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. pi.bu, pi.cpp and pi.py are the same algorithm over
the same hand-written base-10^9 bignum, so the figures compare code generation.
pi_reference.py is Python's built-in `int` - a tuned C bignum - and is printed
as a labelled reference row, never ranked with the lanes.

THE TWO COMPILED LANES SHARE ONE LLVM. The C++ lane is built by the compiler
that built the selected BUCHAR tree, read from that tree's CMakeCache.txt, at
-O2 and at the CPU baseline BUCHAR targets by default (x86-64-v3). BUCHAR is
built at `-O 2`. Neither gets a flag the other lacks.

TIMING IS INSIDE EACH PROGRAM. Every program brackets its own computation,
repeats it `--trials` times and prints the smallest bracket; this driver reads
that figure and invents none. Process wall time is recorded beside it in the
JSON as `seconds_process`, which is what makes start-up and output visible.

NOTHING IS ACCEPTED UNCHECKED. The reference's leading digits are compared with
a constant, and every lane's complete digit string with the reference's. A lane
that disagrees is reported as WRONG and its time is not tabulated as a result.

The pure-Python lane is roughly two orders of magnitude slower than the
compiled ones, so it runs only up to `--python-max-digits`; a size it skips is
shown as skipped rather than left out.

Usage:
    python benchmarks/cross_language/chudnovsky/run.py --build dev
    python benchmarks/cross_language/chudnovsky/run.py --build dev --digits 1000,10000
    python benchmarks/cross_language/chudnovsky/run.py --build dev --json r.json
"""

import argparse
import json
import os
import pathlib
import subprocess
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

HERE = ROOT / "benchmarks" / "cross_language" / "chudnovsky"
WORK = ROOT / "local" / "tmp" / "benchmarks" / "chudnovsky"

# The first 64 digits of pi, written out independently of every program here.
PI_PREFIX = "3141592653589793238462643383279502884197169399375105820974944592"

CPU_BASELINE = "x86-64-v3"


def read_cache_compiler(bucle: pathlib.Path) -> pathlib.Path | None:
    """CMAKE_CXX_COMPILER of the tree that holds `bucle`, if it is a tree."""
    cache = bucle.parents[2] / "CMakeCache.txt"
    if not cache.exists():
        return None
    for line in cache.read_text(encoding="utf-8", errors="replace").splitlines():
        if line.startswith("CMAKE_CXX_COMPILER:"):
            return pathlib.Path(line.split("=", 1)[1].strip())
    return None


def build_buchar(bucle: str, optimization: int) -> pathlib.Path:
    out = WORK / "buchar"
    out.mkdir(parents=True, exist_ok=True)
    result = subprocess.run(
        [bucle, "compile", "--language", "buchar", "--emit", "exe",
         "-O", str(optimization), "-o", str(out), str(HERE / "pi.bu")],
        cwd=ROOT, capture_output=True, text=True)
    executable = out / "pi.exe"
    if result.returncode != 0 or not executable.exists():
        sys.exit("error: the BUCHAR lane did not build:\n"
                 + result.stdout + result.stderr)
    return executable


def build_cpp(compiler: pathlib.Path) -> pathlib.Path:
    out = WORK / "cpp"
    out.mkdir(parents=True, exist_ok=True)
    executable = out / "pi.exe"
    environment = dict(os.environ)
    environment["PATH"] = str(compiler.parent) + os.pathsep + environment["PATH"]
    result = subprocess.run(
        [str(compiler), "-O2", "-std=c++17", f"-march={CPU_BASELINE}",
         "-static", str(HERE / "pi.cpp"), "-o", str(executable)],
        cwd=ROOT, capture_output=True, text=True, env=environment)
    if result.returncode != 0 or not executable.exists():
        sys.exit("error: the C++ lane did not build:\n"
                 + result.stdout + result.stderr)
    return executable


def run_program(command: list[str], timeout: float) -> dict:
    """Run one lane at one size; parse `seconds` and the digits."""
    started = time.perf_counter()
    try:
        result = subprocess.run(command, cwd=ROOT, capture_output=True,
                                text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return {"status": "timeout"}
    wall = time.perf_counter() - started
    lines = result.stdout.split()
    if result.returncode != 0 or len(lines) < 3 or lines[0] != "seconds":
        return {"status": "failed",
                "detail": (result.stdout + result.stderr)[-2000:]}
    return {"status": "ran", "seconds": float(lines[1]),
            "seconds_process": wall, "digits": "".join(lines[2:])}


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--build", choices=bucle_locator.PRESETS,
                        help="BUCHAR tree to benchmark (required when both exist)")
    parser.add_argument("--digits", default="1000,10000,100000",
                        help="comma-separated digit counts")
    parser.add_argument("--trials", type=int, default=3,
                        help="in-process repetitions; the smallest is reported")
    parser.add_argument("--python-max-digits", type=int, default=10000,
                        help="largest size the pure-Python lane runs")
    parser.add_argument("-O", dest="optimization", type=int, default=2,
                        help="BUCHAR optimisation level")
    parser.add_argument("--cxx", type=pathlib.Path,
                        help="C++ compiler, when the tree's CMakeCache.txt "
                             "cannot name it")
    parser.add_argument("--timeout", type=float, default=1800.,
                        help="seconds allowed to one program run")
    parser.add_argument("--json", type=pathlib.Path,
                        help="also write every result to this file")
    args = parser.parse_args()

    sizes = [int(text) for text in args.digits.split(",") if text.strip()]
    bucle = pathlib.Path(bucle_locator.resolve_or_exit(args.build, announce=True))
    compiler = args.cxx or read_cache_compiler(bucle)
    if compiler is None or not compiler.exists():
        sys.exit("error: no C++ compiler: the tree's CMakeCache.txt names none; "
                 "pass --cxx")
    print(f"c++:   {compiler}", flush=True)

    lanes = [
        ("BUCHAR", [str(build_buchar(str(bucle), args.optimization))]),
        ("C++", [str(build_cpp(compiler))]),
        ("Python", [sys.executable, str(HERE / "pi.py")]),
    ]
    reference = [sys.executable, str(HERE / "pi_reference.py")]

    results = []
    failures = 0
    for size in sizes:
        print(f"\n{size} digits, smallest of {args.trials} trial(s)", flush=True)
        expected = run_program(reference + [str(size), str(args.trials)],
                               args.timeout)
        if expected["status"] != "ran":
            sys.exit(f"error: the reference failed at {size} digits: {expected}")
        prefix = PI_PREFIX[:size + 1]
        if not expected["digits"].startswith(prefix):
            sys.exit(f"error: the reference disagrees with pi at {size} digits")

        rows = []
        for name, command in lanes:
            if name == "Python" and size > args.python_max_digits:
                rows.append({"lane": name, "status": "skipped"})
                continue
            row = run_program(command + [str(size), str(args.trials)],
                              args.timeout)
            if row["status"] == "ran" and row.pop("digits") != expected["digits"]:
                row["status"] = "wrong"
            row["lane"] = name
            rows.append(row)
            if row["status"] not in ("ran", "skipped"):
                failures += 1

        cpp = next((r for r in rows if r["lane"] == "C++"
                    and r["status"] == "ran"), None)
        print(f"  {'lane':<22}{'seconds':>12}{'x C++':>10}{'process s':>12}")
        for row in rows:
            if row["status"] != "ran":
                print(f"  {row['lane']:<22}{row['status'].upper():>12}")
                continue
            ratio = (f"{row['seconds'] / cpp['seconds']:.2f}"
                     if cpp and cpp["seconds"] > 0 else "-")
            print(f"  {row['lane']:<22}{row['seconds']:>12.4g}{ratio:>10}"
                  f"{row['seconds_process']:>12.3f}")
        expected.pop("digits")
        print(f"  {'(reference: Python int)':<22}{expected['seconds']:>12.4g}"
              f"{'':>10}{expected['seconds_process']:>12.3f}")
        results.append({"digits": size, "lanes": rows, "reference": expected})

    if args.json:
        args.json.write_text(json.dumps(
            {"build": str(bucle), "cxx": str(compiler),
             "trials": args.trials, "results": results}, indent=2) + "\n",
            encoding="utf-8")
    if failures:
        print(f"\n{failures} lane run(s) failed or disagreed with the reference")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
