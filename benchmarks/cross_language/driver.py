#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The driver every cross-language benchmark shares: build, run, check, tabulate.

A BENCHMARK IS ONE PROGRAM IN SEVERAL LANGUAGES. Each lane runs the same
algorithm; a reference row - a tuned library - runs beside them, is the source
of truth for correctness, and is never ranked with them. A benchmark's run.py
names its lanes, its reference, its sizes and how to compare a result, and
hands the rest to this module.

THE PROGRAM PROTOCOL. Every program takes `<size> <trials>`, repeats its
computation `trials` times with the clock inside it, prints
`seconds <smallest trial>`, and then whitespace-separated result tokens. The
driver reads that figure and invents none. A program may also read stdin, which
the benchmark supplies as a file per size.

THE TWO COMPILED LANES SHARE ONE LLVM. C++ is built by the compiler that built
the selected BUCHAR tree, read from that tree's CMakeCache.txt, at the CPU
baseline BUCHAR targets by default (x86-64-v3) and with floating-point
contraction off, because BUCHAR never fuses a multiply and an add. BUCHAR is
built at `-O 2`. Neither gets a flag the other lacks.

NOTHING IS ACCEPTED UNCHECKED. Every lane's tokens are compared with the
reference's; a lane that disagrees is reported as WRONG, its time is not
tabulated, and the run fails. Process wall time is recorded beside each figure
as `seconds_process`, which is what makes start-up, input and output visible.

A BENCHMARK WITH NO TUNED LIBRARY names an oracle lane instead of a reference.
That lane runs first at every size, its tokens must satisfy the benchmark's
validation - published values, where a size has them - and every other lane is
compared with it. It stays a ranked lane; no reference row is printed.
"""

import argparse
import json
import os
import pathlib
import subprocess
import sys
import time
from dataclasses import dataclass
from typing import Callable

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

CPU_BASELINE = "x86-64-v3"
CXX_FLAGS = ["-O2", "-std=c++17", f"-march={CPU_BASELINE}",
             "-ffp-contract=off", "-static"]


@dataclass
class Lane:
    """One language's program; sizes above `max_size` are shown as skipped."""
    name: str
    command: list[str]
    max_size: int | None = None


@dataclass
class Toolchain:
    bucle: pathlib.Path
    compiler: pathlib.Path
    optimization: int


def work_dir(benchmark: str) -> pathlib.Path:
    """Where a benchmark builds and writes everything: under local/."""
    return ROOT / "local" / "tmp" / "benchmarks" / benchmark


def add_common_arguments(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--build", choices=bucle_locator.PRESETS,
                        help="BUCHAR tree to benchmark (required when both exist)")
    parser.add_argument("--trials", type=int, default=3,
                        help="in-process repetitions; the smallest is reported")
    parser.add_argument("-O", dest="optimization", type=int, default=2,
                        help="BUCHAR optimisation level")
    parser.add_argument("--cxx", type=pathlib.Path,
                        help="C++ compiler, when the tree's CMakeCache.txt "
                             "cannot name it")
    parser.add_argument("--timeout", type=float, default=1800.,
                        help="seconds allowed to one program run")
    parser.add_argument("--json", type=pathlib.Path,
                        help="also write every result to this file")


def parse_sizes(text: str) -> list[int]:
    return [int(item) for item in text.split(",") if item.strip()]


def read_cache_compiler(bucle: pathlib.Path) -> pathlib.Path | None:
    """CMAKE_CXX_COMPILER of the tree that holds `bucle`, if it is a tree."""
    cache = bucle.parents[2] / "CMakeCache.txt"
    if not cache.exists():
        return None
    for line in cache.read_text(encoding="utf-8", errors="replace").splitlines():
        if line.startswith("CMAKE_CXX_COMPILER:"):
            return pathlib.Path(line.split("=", 1)[1].strip())
    return None


def resolve_toolchain(args: argparse.Namespace) -> Toolchain:
    bucle = pathlib.Path(bucle_locator.resolve_or_exit(args.build, announce=True))
    compiler = args.cxx or read_cache_compiler(bucle)
    if compiler is None or not compiler.exists():
        sys.exit("error: no C++ compiler: the tree's CMakeCache.txt names none; "
                 "pass --cxx")
    print(f"c++:   {compiler}", flush=True)
    return Toolchain(bucle, compiler, args.optimization)


def build_buchar(toolchain: Toolchain, source: pathlib.Path,
                 out: pathlib.Path) -> pathlib.Path:
    out.mkdir(parents=True, exist_ok=True)
    result = subprocess.run(
        [str(toolchain.bucle), "compile", "--language", "buchar", "--emit", "exe",
         "-O", str(toolchain.optimization), "-o", str(out), str(source)],
        cwd=ROOT, capture_output=True, text=True)
    executable = out / (source.stem + ".exe")
    if result.returncode != 0 or not executable.exists():
        sys.exit(f"error: the BUCHAR lane {source.name} did not build:\n"
                 + result.stdout + result.stderr)
    return executable


def build_cpp(toolchain: Toolchain, source: pathlib.Path,
              out: pathlib.Path) -> pathlib.Path:
    out.mkdir(parents=True, exist_ok=True)
    executable = out / (source.stem + ".exe")
    environment = dict(os.environ)
    environment["PATH"] = (str(toolchain.compiler.parent) + os.pathsep
                           + environment["PATH"])
    result = subprocess.run(
        [str(toolchain.compiler), *CXX_FLAGS, str(source), "-o", str(executable)],
        cwd=ROOT, capture_output=True, text=True, env=environment)
    if result.returncode != 0 or not executable.exists():
        sys.exit(f"error: the C++ lane {source.name} did not build:\n"
                 + result.stdout + result.stderr)
    return executable


def run_program(command: list[str], timeout: float,
                stdin: pathlib.Path | None = None) -> dict:
    """Run one program at one size; parse `seconds` and the result tokens."""
    started = time.perf_counter()
    try:
        if stdin is None:
            result = subprocess.run(command, cwd=ROOT, capture_output=True,
                                    text=True, timeout=timeout,
                                    stdin=subprocess.DEVNULL)
        else:
            with stdin.open("rb") as feed:
                result = subprocess.run(command, cwd=ROOT, capture_output=True,
                                        text=True, timeout=timeout, stdin=feed)
    except subprocess.TimeoutExpired:
        return {"status": "timeout"}
    wall = time.perf_counter() - started
    tokens = result.stdout.split()
    if result.returncode != 0 or len(tokens) < 3 or tokens[0] != "seconds":
        return {"status": "failed",
                "detail": (result.stdout + result.stderr)[-2000:]}
    return {"status": "ran", "seconds": float(tokens[1]),
            "seconds_process": wall, "tokens": tokens[2:]}


def exact(got: list[str], expected: list[str]) -> bool:
    return got == expected


def within(relative: float) -> Callable[[list[str], list[str]], bool]:
    """Numeric tokens agreeing to `relative`, measured against the reference."""
    def check(got: list[str], expected: list[str]) -> bool:
        if len(got) != len(expected):
            return False
        try:
            pairs = [(float(a), float(b)) for a, b in zip(got, expected)]
        except ValueError:
            return False
        return all(abs(a - b) <= relative * max(abs(b), 1.) for a, b in pairs)
    return check


def sweep(*, sizes: list[int], size_key: str, size_label: Callable[[int], str],
          lanes: list[Lane], reference: list[str] | None, reference_label: str,
          check: Callable[[list[str], list[str]], bool], trials: int,
          timeout: float,
          stdin_for: Callable[[int], pathlib.Path] | None = None,
          validate_reference: Callable[[int, list[str]], str | None] | None = None,
          oracle: str | None = None,
          ) -> tuple[list[dict], int]:
    """Run every lane at every size against the oracle; print the tables.

    The oracle is the `reference` program, or, when `reference` is None, the
    lane named `oracle`. `validate_reference` judges the oracle's tokens.
    """
    if (reference is None) == (oracle is None):
        sys.exit("error: a benchmark names a reference program or an oracle "
                 "lane, and not both")
    oracle_lane = next((lane for lane in lanes if lane.name == oracle), None)
    if oracle is not None and (oracle_lane is None
                               or oracle_lane.max_size is not None):
        sys.exit(f"error: the oracle lane {oracle} must exist and run at "
                 "every size")
    results = []
    failures = 0
    for size in sizes:
        print(f"\n{size_label(size)}, smallest of {trials} trial(s)", flush=True)
        stdin = stdin_for(size) if stdin_for else None
        source = oracle_lane.command if oracle_lane else reference
        expected = run_program(source + [str(size), str(trials)], timeout, stdin)
        if expected["status"] != "ran":
            what = f"the oracle lane {oracle}" if oracle_lane else "the reference"
            sys.exit(f"error: {what} failed at {size_label(size)}: {expected}")
        oracle_tokens = expected["tokens"]
        if validate_reference:
            complaint = validate_reference(size, oracle_tokens)
            if complaint:
                sys.exit(f"error: {complaint}")

        rows = []
        for lane in lanes:
            if lane.max_size is not None and size > lane.max_size:
                rows.append({"lane": lane.name, "status": "skipped"})
                continue
            row = (expected if lane is oracle_lane else
                   run_program(lane.command + [str(size), str(trials)],
                               timeout, stdin))
            if row["status"] == "ran" and not check(row.pop("tokens"),
                                                    oracle_tokens):
                row["status"] = "wrong"
            row["lane"] = lane.name
            rows.append(row)
            if row["status"] not in ("ran", "skipped"):
                failures += 1

        cpp = next((r for r in rows if r["lane"] == "C++"
                    and r["status"] == "ran"), None)
        print(f"  {'lane':<26}{'seconds':>12}{'x C++':>10}{'process s':>12}")
        for row in rows:
            if row["status"] != "ran":
                print(f"  {row['lane']:<26}{row['status'].upper():>12}")
                continue
            ratio = (f"{row['seconds'] / cpp['seconds']:.2f}"
                     if cpp and cpp["seconds"] > 0 else "-")
            print(f"  {row['lane']:<26}{row['seconds']:>12.4g}{ratio:>10}"
                  f"{row['seconds_process']:>12.3f}")
        if oracle_lane:
            print(f"  (oracle: {oracle}, {reference_label})")
            results.append({size_key: size, "lanes": rows, "oracle": oracle})
            continue
        expected.pop("tokens")
        print(f"  {'(reference: ' + reference_label + ')':<26}"
              f"{expected['seconds']:>12.4g}{'':>10}"
              f"{expected['seconds_process']:>12.3f}")
        results.append({size_key: size, "lanes": rows, "reference": expected})
    return results, failures


def finish(args: argparse.Namespace, toolchain: Toolchain, results: list[dict],
           failures: int) -> int:
    """Write the JSON if asked; the exit status is whether every lane agreed."""
    if args.json:
        args.json.write_text(json.dumps(
            {"build": str(toolchain.bucle), "cxx": str(toolchain.compiler),
             "cxx_flags": CXX_FLAGS, "trials": args.trials,
             "results": results}, indent=2) + "\n", encoding="utf-8")
    if failures:
        print(f"\n{failures} lane run(s) failed or disagreed with the reference")
        return 1
    return 0
