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
built at `-O 2`. Neither gets a flag the other lacks. A benchmark may add a
second C++ lane, a variant named `C++ (<what differs>)`, built with a flag that
holds C++ to a rule of BUCHAR's that the first lane does not keep; the lane
carries that flag, and a record keeps it beside the lane.

NOTHING IS ACCEPTED UNCHECKED. Every lane's tokens are compared with the
reference's; a lane that disagrees is reported as WRONG, its time is not
tabulated, and the run fails. Process wall time is recorded beside each figure
as `seconds_process`, which is what makes start-up, input and output visible.

A BENCHMARK WITH NO TUNED LIBRARY names an oracle lane instead of a reference.
That lane runs first at every size, its tokens must satisfy the benchmark's
validation - published values, where a size has them - and every other lane is
compared with it. It stays a ranked lane; no reference row is printed.

A RECORD IS THE REPRODUCIBLE ARTEFACT, NOT THE RUN. Timing cannot be
reproduced byte for byte, as an example's results are, so `--record <machine>`
keeps what a run measured together with what is needed to judge it - the
commit and whether the tree was dirty, the BUCHAR tree and the C++ compiler
with their versions and flags, Python's version and the libraries a reference
needs, the CPU, the OS, the date, the trials and the sizes - as the tracked
`<benchmark>/results/<machine>.json`. A run in which any lane failed or
disagreed is never recorded. `benchmarks/generate_content.py` draws every
figure and table from the records and from nothing else.
"""

import argparse
import datetime
import importlib.metadata
import json
import os
import pathlib
import platform
import subprocess
import sys
import time
from dataclasses import dataclass, field
from typing import Callable

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

CPU_BASELINE = "x86-64-v3"
CXX_FLAGS = ["-O2", "-std=c++17", f"-march={CPU_BASELINE}",
             "-ffp-contract=off", "-static"]


@dataclass
class Lane:
    """One language's program; sizes above `max_size` are shown as skipped.

    `source` is the program's file inside the benchmark; a record names it so
    that a page can show the lane it measured. `flags` are the compiler flags
    the lane was built with beyond its language's common ones - the ones
    passed to build_cpp - so that a record can say so.
    """
    name: str
    command: list[str]
    max_size: int | None = None
    source: pathlib.Path | None = None
    flags: tuple[str, ...] = ()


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
    parser.add_argument("--record", metavar="MACHINE",
                        help="keep the run and its provenance as the tracked "
                             "record results/MACHINE.json")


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
              out: pathlib.Path, extra_flags: tuple[str, ...] = ()
              ) -> pathlib.Path:
    """Build a C++ lane with CXX_FLAGS, and `extra_flags` after them; a lane
    built with extra flags names the same ones in its `flags`."""
    out.mkdir(parents=True, exist_ok=True)
    executable = out / (source.stem + ".exe")
    environment = dict(os.environ)
    environment["PATH"] = (str(toolchain.compiler.parent) + os.pathsep
                           + environment["PATH"])
    result = subprocess.run(
        [str(toolchain.compiler), *CXX_FLAGS, *extra_flags, str(source), "-o",
         str(executable)],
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


@dataclass
class Sweep:
    """What one sweep measured, and what a record needs to describe it."""
    results: list[dict]
    failures: int
    size_key: str
    lanes: list[Lane]
    reference: list[str] | None
    reference_label: str
    oracle: str | None
    extra_references: list[Lane] = field(default_factory=list)


def sweep(*, sizes: list[int], size_key: str, size_label: Callable[[int], str],
          lanes: list[Lane], reference: list[str] | None, reference_label: str,
          check: Callable[[list[str], list[str]], bool], trials: int,
          timeout: float,
          stdin_for: Callable[[int], pathlib.Path] | None = None,
          validate_reference: Callable[[int, list[str]], str | None] | None = None,
          oracle: str | None = None,
          extra_references: list[Lane] | None = None,
          ) -> Sweep:
    """Run every lane at every size against the oracle; print the tables.

    The oracle is the `reference` program, or, when `reference` is None, the
    lane named `oracle`. `validate_reference` judges the oracle's tokens.
    `extra_references` are further reference rows - another tuned library -
    checked against the oracle like a lane and printed beside the reference,
    never ranked.
    """
    extra_references = list(extra_references or [])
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
        extras = []
        for extra in extra_references:
            if extra.max_size is not None and size > extra.max_size:
                extras.append({"label": extra.name, "status": "skipped"})
                continue
            row = run_program(extra.command + [str(size), str(trials)],
                              timeout, stdin)
            if row["status"] == "ran" and not check(row.pop("tokens"),
                                                    oracle_tokens):
                row["status"] = "wrong"
            row["label"] = extra.name
            extras.append(row)
            if row["status"] != "ran":
                failures += 1
                print(f"  {'(reference: ' + extra.name + ')':<26}"
                      f"{row['status'].upper():>12}")
                continue
            print(f"  {'(reference: ' + extra.name + ')':<26}"
                  f"{row['seconds']:>12.4g}{'':>10}"
                  f"{row['seconds_process']:>12.3f}")
        entry = {size_key: size, "lanes": rows, "reference": expected}
        if extras:
            entry["extra_references"] = extras
        results.append(entry)
    return Sweep(results, failures, size_key, lanes, reference,
                 reference_label, oracle, extra_references)


def git(*arguments: str) -> str:
    result = subprocess.run(["git", *arguments], cwd=ROOT, capture_output=True,
                            text=True)
    if result.returncode != 0:
        sys.exit(f"error: git {' '.join(arguments)} failed:\n{result.stderr}")
    return result.stdout.strip()


def worktree_dirty() -> bool:
    """Whether anything but benchmark records and content differs from HEAD.

    Those two are excluded because recording the benchmarks one after another
    writes them: the second record must not call the tree dirty because the
    first was written.
    """
    return bool(git("status", "--porcelain", "--", ".",
                    ":(exclude,glob)benchmarks/*/*/results/**",
                    ":(exclude,glob)benchmarks/*/*/content/**"))


def first_line(command: list[str]) -> str:
    result = subprocess.run(command, cwd=ROOT, capture_output=True, text=True)
    lines = (result.stdout or result.stderr).strip().splitlines()
    return lines[0].strip() if lines else "unknown"


def buchar_version(bucle: pathlib.Path) -> dict[str, str]:
    """The release and LLVM lines of `bucle version`."""
    result = subprocess.run([str(bucle), "version"], cwd=ROOT,
                            capture_output=True, text=True)
    version = {"release": "unknown", "llvm": "unknown"}
    for line in result.stdout.splitlines():
        words = line.split()
        if len(words) == 2 and words[0] == "bucle":
            version["release"] = words[1]
        elif len(words) == 2 and words[0] == "LLVM":
            version["llvm"] = words[1]
    return version


def cpu_name() -> str:
    """The CPU's model name; `platform.processor()` gives only its family."""
    if sys.platform == "win32":
        import winreg
        try:
            with winreg.OpenKey(
                    winreg.HKEY_LOCAL_MACHINE,
                    r"HARDWARE\DESCRIPTION\System\CentralProcessor\0") as key:
                name = winreg.QueryValueEx(key, "ProcessorNameString")[0]
                return " ".join(str(name).split())
        except OSError:
            pass
    return platform.processor() or "unknown"


def lane_record(lane: Lane, benchmark: pathlib.Path) -> dict:
    """A lane as a record keeps it; `flags` only for a lane that has any."""
    entry = {"name": lane.name,
             "source": lane.source.relative_to(benchmark).as_posix(),
             "max_size": lane.max_size}
    if lane.flags:
        entry["flags"] = list(lane.flags)
    return entry


def record(args: argparse.Namespace, toolchain: Toolchain, run: Sweep,
           benchmark: pathlib.Path, libraries: tuple[str, ...]) -> pathlib.Path:
    """Write the run and its provenance to `results/<machine>.json`.

    Paths are kept relative - the tree to the repository, each source to the
    benchmark, the C++ compiler by name - because a record is published and
    the absolute paths are one machine's.
    """
    for lane in run.lanes:
        if lane.source is None:
            sys.exit(f"error: the lane {lane.name} names no source, so it "
                     "cannot be recorded")
    tree = toolchain.bucle.parents[2]
    reference = None
    if run.reference is not None:
        reference = {"label": run.reference_label,
                     "source": pathlib.Path(run.reference[-1])
                     .relative_to(benchmark).as_posix()}
    data = {
        "format": 1,
        "benchmark": benchmark.relative_to(ROOT / "benchmarks").as_posix(),
        "machine": args.record,
        "provenance": {
            "commit": git("rev-parse", "HEAD"),
            "dirty": worktree_dirty(),
            "date": datetime.date.today().isoformat(),
            "cpu": cpu_name(),
            "os": platform.platform(),
            "buchar": {"tree": tree.name, **buchar_version(toolchain.bucle),
                       "flags": ["-O", str(toolchain.optimization)],
                       "cpu_baseline": CPU_BASELINE},
            "cxx": {"compiler": toolchain.compiler.name,
                    "version": first_line([str(toolchain.compiler),
                                           "--version"]),
                    "flags": CXX_FLAGS},
            "python": platform.python_version(),
            "libraries": {name: importlib.metadata.version(name)
                          for name in libraries},
        },
        "trials": args.trials,
        "size_key": run.size_key,
        "sizes": [entry[run.size_key] for entry in run.results],
        "lanes": [lane_record(lane, benchmark) for lane in run.lanes],
        "reference": reference,
        "extra_references": [{"label": extra.name,
                              "source": extra.source.relative_to(benchmark)
                              .as_posix() if extra.source else None}
                             for extra in run.extra_references],
        "oracle": ({"lane": run.oracle, "label": run.reference_label}
                   if run.oracle else None),
        "results": run.results,
    }
    path = benchmark / "results" / f"{args.record}.json"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8",
                    newline="\n")
    return path


def finish(args: argparse.Namespace, toolchain: Toolchain, run: Sweep,
           benchmark: pathlib.Path, libraries: tuple[str, ...] = ()) -> int:
    """Write the JSON and the record if asked; the exit status is whether
    every lane agreed.

    `benchmark` is the folder of the calling run.py, and `libraries` the
    Python packages its reference needs, whose versions a record keeps.
    """
    if args.json:
        args.json.write_text(json.dumps(
            {"build": str(toolchain.bucle), "cxx": str(toolchain.compiler),
             "cxx_flags": CXX_FLAGS,
             "lane_flags": {lane.name: list(lane.flags)
                            for lane in run.lanes if lane.flags},
             "trials": args.trials,
             "results": run.results}, indent=2) + "\n", encoding="utf-8")
    if run.failures:
        print(f"\n{run.failures} lane run(s) failed or disagreed with the "
              "reference")
        if args.record:
            print("nothing recorded: a record keeps only a run in which every "
                  "lane agreed")
        return 1
    if args.record:
        path = record(args, toolchain, run, benchmark, libraries)
        print(f"\nrecorded {path.relative_to(ROOT).as_posix()}")
    return 0
