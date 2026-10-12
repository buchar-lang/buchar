#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the BUCHAR linear solve benchmark: iterative, native direct, and
every external provider pack that is built.

WHERE THE TIMING LIVES. Inside the benchmark, since BUCLE/RUNTIME-10 gave
BUCHAR `now()`. Each program brackets the work of its own lane and prints the
seconds it measured; this driver reads that number and never invents one.

That is a change of kind rather than of precision. The previous design had no
clock inside the program at all, so it timed whole processes and recovered a
per-unit cost by running each lane at `repeats` and again at `2 * repeats` and
differencing - which cancelled process startup, operator assembly, provider
loading and symbolic analysis without needing to know what they consisted of,
but paid two calibrated process runs per figure and could resolve nothing
smaller than the noise of a process launch. Those costs are now simply outside
the bracket. One process per lane, and the smallest thing measurable is the
clock's own step rather than a process.

The wall time of the process is still recorded, in the JSON as
`seconds_process`. It is not the measurement; it is what makes the difference
between the two visible, which is the whole fixed cost the old estimator used
to remove.

THREE MODES, BECAUSE THEY ANSWER DIFFERENT QUESTIONS.

  --mode speed     How fast is one iteration, or one call? The iterative lanes
                   run a FIXED iteration count against a tolerance no residual
                   reaches, and the figure is time per iteration. This is the
                   property of the implementation, separated from how many
                   iterations a method happens to need.

  --mode accuracy  How long does the whole solve take, and how many iterations
                   does it need, to reach --tolerance? The figure is the total
                   time to the answer - including building a preconditioner,
                   because a caller who needs one pays for it - reported beside
                   the iteration count and the residual actually achieved.

  --mode quality   Is the answer right? One run per lane, status and residual
                   only, no timing claim at all.

WHICH EXTERNAL PROVIDER ANSWERS IS NOT SPELLED IN BUCHAR. The language has
dfp_native, dfp_dense_reference, dfp_auto and dfp_external_required, and
nothing that names a vendor - deliberately, so that no BUCHAR program depends
on one being installed. A pack is selected by BUCHAR_DIRECT_PROVIDER at run
time, so comparing SuperLU against oneMKL is the SAME executable run twice
under different environments, never one program choosing between them.

A backend whose pack is not built is SKIPPED VISIBLY, with the command that
would enable it. It is never silently replaced by the native solver: the
external lanes ask for dfp_external_required, which refuses rather than falls
back.

A RECORD IS WHAT A PAGE IS DRAWN FROM (DOCS/WEB-4). `--record <machine>` runs
all three modes and keeps them, with their provenance, as the tracked
`results/<machine>.json` in the format `benchmarks/cross_language/driver.py`
writes - `format` 1, `provenance`, `lanes`, `results` - whose provenance
helpers it borrows. Each external backend adds its provider's name and version,
read from the table of the very library the run loaded, and its licence. A run
in which any lane failed is never recorded. `benchmarks/generate_content.py`
draws the benchmark's figures and tables from that record and nothing else.

Usage:
    python benchmarks/buchar/linear_solve/run.py --build dev
    python benchmarks/buchar/linear_solve/run.py --build dev --mode accuracy
    python benchmarks/buchar/linear_solve/run.py --build dev --mode quality
    python benchmarks/buchar/linear_solve/run.py --build dev --onemkl
    python benchmarks/buchar/linear_solve/run.py --build dev --sizes 40,80 --json r.json
    python benchmarks/buchar/linear_solve/run.py --build stable --onemkl         --sizes 20,40,80,160 --max-iterations 2000 --record <machine>

Run it from anywhere; it re-roots itself at the repository, which BUCHAR module
resolution requires in order to find languages/buchar/stdlib.
"""

import argparse
import ctypes
import datetime
import json
import os
import pathlib
import platform
import subprocess
import sys
import time

ROOT = pathlib.Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tests" / "harness"))
sys.path.insert(0, str(ROOT / "benchmarks" / "cross_language"))
import bucle_locator  # noqa: E402  (needs the path above)
import driver  # noqa: E402  (the record's provenance helpers)

HERE = ROOT / "benchmarks" / "buchar" / "linear_solve"
WORK = ROOT / "local" / "tmp" / "benchmarks" / "linear_solve"
PROBLEMS = ("laplacian2d", "convdiff2d")

# A lane's `unit` says what one repeat costs, so a speed-mode time can be
# divided into something comparable across methods:
#   "iteration"  one repeat is `iterations` iterations; report time/iteration
#   "call"       one repeat is one call; report time/call
# In accuracy mode nothing is divided: the figure is the whole solve.
LANES = {
    0:  ("setup only",         "call",      "baseline"),
    1:  ("cg",                 "iteration", "iterative"),
    2:  ("jacobi",             "iteration", "iterative"),
    3:  ("pcg",                "iteration", "iterative"),
    4:  ("bicgstab",           "iteration", "iterative"),
    5:  ("gmres",              "iteration", "iterative"),
    6:  ("minres",             "iteration", "iterative"),
    7:  ("tfqmr",              "iteration", "iterative"),
    8:  ("lsqr",               "iteration", "iterative"),
    9:  ("lsmr",               "iteration", "iterative"),
    10: ("iccg",               "iteration", "iterative"),
    11: ("icminres",           "iteration", "iterative"),
    12: ("ilubicgstab",        "iteration", "iterative"),
    13: ("pgmres",             "iteration", "iterative"),
    14: ("fgmres",             "iteration", "iterative"),
    15: ("ic0 factorisation",  "call",      "preconditioner"),
    16: ("ilu0 factorisation", "call",      "preconditioner"),
    20: ("lu analyse",         "call",      "direct-native"),
    21: ("lu factor+solve",    "call",      "direct-native"),
    22: ("llt analyse",        "call",      "direct-native"),
    23: ("llt factor+solve",   "call",      "direct-native"),
    24: ("ldlt analyse",       "call",      "direct-native"),
    25: ("ldlt factor+solve",  "call",      "direct-native"),
    30: ("lu analyse",         "call",      "direct-external"),
    31: ("lu factor+solve",    "call",      "direct-external"),
    32: ("llt analyse",        "call",      "direct-external"),
    33: ("llt factor+solve",   "call",      "direct-external"),
    34: ("ldlt analyse",       "call",      "direct-external"),
    35: ("ldlt factor+solve",  "call",      "direct-external"),
}

# Lanes that have no time-to-accuracy to report: an analyse phase produces no
# solution, and a factorisation on its own is not a solve. Asking them in
# accuracy mode would put a number in a column that means something else.
NO_ACCURACY = frozenset({15, 16, 20, 22, 24, 30, 32, 34})

# numerical_status ordinals, from languages/buchar/stdlib/sparse.bu.
STATUS = {
    0: "success", 1: "iteration limit", 2: "breakdown", 3: "invalid input",
    4: "singular", 5: "not positive definite", 6: "provider unavailable",
    7: "provider incompatible", 8: "provider capability missing",
}

# The lanes each problem declines, mirroring the benchmark source. convdiff2d
# is nonsymmetric, so every method and factorisation that requires symmetry is
# refused there rather than measured.
DECLINED = {
    "laplacian2d": frozenset(),
    "convdiff2d": frozenset({1, 3, 6, 10, 11, 15, 22, 23, 24, 25,
                             32, 33, 34, 35}),
}


# What a record says about each external backend beyond what its library
# reports. `optional` marks a backend built on a library BUCHAR does not ship:
# every BUCHAR installation carries the SuperLU pack, while Intel's runtime is
# Intel's to license and must be added by the reader (DG-WEB-4-A, K2).
PROVIDER_TERMS = {
    "superlu": {"licence": "BSD-3-Clause (Lawrence Berkeley National "
                           "Laboratory)", "optional": False},
    "onemkl": {"licence": "Intel Simplified Software License",
               "optional": True},
}


# ---------------------------------------------------------------------------
# backends


def build_tree(build):
    """The root of a preset's build tree.

    preset_dir names the bin/Release directory inside it, while the provider
    packs and the CMake cache sit at the tree root, two levels above.
    """
    return bucle_locator.preset_dir(build, ROOT).parents[1]


def discover_backends(build, want_onemkl):
    """Every direct backend that can actually run here.

    Native is always present - it is compiled into the program. An external
    pack is offered only when its adapter was built, and the reason it was not
    is printed rather than left as an unexplained absence.
    """
    tree = build_tree(build)
    backends = [("native", None)]
    skipped = []

    superlu = tree / "providers" / "superlu" / "buchar_direct_superlu_v1.dll"
    if superlu.is_file():
        backends.append(("superlu", superlu))
    else:
        skipped.append(("superlu",
                        "not built; configure with -DBUCHAR_SUPERLU_ROOT="
                        "<devel tree of a built sequential SuperLU>"))

    adapter = tree / "providers" / "onemkl" / "buchar_direct_onemkl_v1.dll"
    if not adapter.is_file():
        skipped.append(("onemkl",
                        "not built; configure with -DBUCHAR_ONEMKL_ROOT="
                        "<oneMKL root holding include/ and lib/>"))
    elif not want_onemkl:
        skipped.append(("onemkl",
                        "built, but its pack was not staged; pass --onemkl "
                        "(the Intel runtime set is several hundred MiB)"))
    else:
        packed = stage_onemkl(adapter)
        if packed is None:
            skipped.append(("onemkl", "pack staging failed"))
        else:
            backends.append(("onemkl", packed))

    return backends, skipped


def onemkl_root():
    """The SDK the adapter was built against.

    Read from the build cache rather than guessed, so the runtime staged beside
    the adapter is the one it was compiled for.
    """
    configured = os.environ.get("BUCHAR_ONEMKL_ROOT")
    if configured:
        return configured
    for build in ("dev", "stable"):
        cache = build_tree(build) / "CMakeCache.txt"
        if not cache.is_file():
            continue
        for line in cache.read_text(encoding="utf-8",
                                    errors="replace").splitlines():
            if line.startswith("BUCHAR_ONEMKL_ROOT:PATH="):
                value = line.split("=", 1)[1].strip()
                if value:
                    return value
    return None


def stage_onemkl(adapter):
    """Stage the oneMKL pack, reusing one already staged.

    The adapter alone is not loadable: it imports Intel's mkl_rt dispatcher,
    and the BUCHAR loader resolves a provider's dependencies from the
    provider's own directory while refusing %PATH% and the working directory.
    So the Intel runtime has to sit beside the adapter, which is what the
    project's own packager arranges.
    """
    pack = WORK / "pack-onemkl"
    staged = pack / "providers" / "onemkl" / "buchar_direct_onemkl_v1.dll"
    if staged.is_file():
        return staged

    root = onemkl_root()
    if not root:
        return None

    pack.mkdir(parents=True, exist_ok=True)
    done = subprocess.run(
        [sys.executable, str(ROOT / "providers" / "onemkl" / "stage_pack.py"),
         "--onemkl-root", root, "--adapter", str(adapter), "--out", str(pack)],
        cwd=ROOT, capture_output=True, text=True)
    if done.returncode != 0:
        print(done.stdout + done.stderr, file=sys.stderr)
        return None
    return staged if staged.is_file() else None


class ProviderTable(ctypes.Structure):
    """The leading fields of `buchar_direct_provider_v1`, through `version`.

    languages/buchar/providers/buchar_direct_provider_v1.h freezes this prefix
    for every ABI version, so reading it needs nothing else from the header.
    """
    _fields_ = [("abi_version", ctypes.c_uint32),
                ("struct_size", ctypes.c_uint32),
                ("target_arch", ctypes.c_uint32),
                ("reserved", ctypes.c_uint32),
                ("capabilities", ctypes.c_uint64),
                ("name", ctypes.c_char_p),
                ("version", ctypes.c_char_p)]


def provider_identity(library):
    """The name and version a provider's own table reports.

    Read from the library the run loaded, so the version is the one that ran -
    for oneMKL, the runtime staged beside the adapter rather than the SDK it
    was compiled against.
    """
    module = ctypes.CDLL(str(library))
    query = module.buchar_direct_provider_v1_query
    query.restype = ctypes.POINTER(ProviderTable)
    query.argtypes = [ctypes.c_uint32]
    table = query(1)
    if not table:
        raise SystemExit(f"error: {library} offers no version-1 table")
    return {"name": table.contents.name.decode("ascii"),
            "version": table.contents.version.decode("ascii")}


# ---------------------------------------------------------------------------
# building and running


def build_programs(bucle, optimization):
    """Compile each benchmark to an executable once.

    An executable, never `bucle run`: the JIT would compile inside the process
    the lane runs in. The clock brackets would still exclude that compilation,
    but the reported process time would not, and a figure whose context is
    meaningless is worse than one that is missing.
    """
    WORK.mkdir(parents=True, exist_ok=True)
    built = {}
    for problem in PROBLEMS:
        source = HERE / f"{problem}.bu"
        done = subprocess.run(
            [bucle, "compile", "--language", "buchar", "--emit", "exe",
             "-O", str(optimization), "-o", str(WORK), str(source)],
            cwd=ROOT, capture_output=True, text=True)
        executable = WORK / f"{problem}.exe"
        if done.returncode != 0 or not executable.is_file():
            print(f"error: compiling {source} failed", file=sys.stderr)
            print(done.stdout + done.stderr, file=sys.stderr)
            raise SystemExit(1)
        built[problem] = executable
    return built


def measure(executable, provider, k, lane, repeats, iterations, restart,
            trials, tolerance, mode):
    """One process. Returns the six values the program prints, plus its own
    wall time.

    The program takes `trials` brackets internally and prints the smallest.
    The minimum rather than the mean: every error source on a clock is additive
    - scheduling, another process, a frequency change - so the smallest sample
    is the least contaminated, and averaging folds contamination in rather than
    out. Taking the trials inside one process is what makes enough of them
    cheap.
    """
    environment = dict(os.environ)
    if provider is None:
        environment.pop("BUCHAR_DIRECT_PROVIDER", None)
    else:
        environment["BUCHAR_DIRECT_PROVIDER"] = str(provider)

    payload = (f"{k}\n{lane}\n{repeats}\n{iterations}\n{restart}\n"
               f"{trials}\n{tolerance!r}\n{mode}\n")
    started = time.perf_counter()
    done = subprocess.run([str(executable)], input=payload, env=environment,
                          cwd=WORK, capture_output=True, text=True)
    process = time.perf_counter() - started

    empty = {"dofs": None, "nnz": None, "status": None, "residual": None,
             "seconds": None, "iterations": None, "process": process}
    if done.returncode != 0:
        return empty
    lines = [line for line in done.stdout.splitlines() if line.strip()]
    if len(lines) < 6:
        return empty
    try:
        return {"dofs": int(lines[0]), "nnz": int(lines[1]),
                "status": int(lines[2]), "residual": float(lines[3]),
                "seconds": float(lines[4]), "iterations": int(lines[5]),
                "process": process}
    except ValueError:
        return empty


def timed(executable, provider, k, lane, iterations, restart, trials,
          tolerance, mode, repeats, floor, cap):
    """Measure a lane, growing `repeats` until the bracket is worth reading.

    `now()` steps by about 100 ns on this toolchain, so a bracket of a few
    microseconds is quantisation and not a measurement. Growing the repeat
    count is the only lever that does not change what is being measured. The
    last run IS the reported one - nothing is discarded and re-run - so the
    growth costs one process per doubling and usually none at all.

    A fixed --repeats disables this, because a sweep comparing sizes sometimes
    wants the work quantum held constant rather than the measured time.
    """
    chosen = repeats if repeats is not None else 1
    while True:
        result = measure(executable, provider, k, lane, chosen, iterations,
                         restart, trials, tolerance, mode)
        result["repeats"] = chosen
        if repeats is not None or mode != 0:
            return result
        if result["seconds"] is None or result["seconds"] < 0:
            return result
        if result["seconds"] >= floor or chosen >= cap:
            return result
        chosen *= 2


# ---------------------------------------------------------------------------
# the sweep


def admissible(problem, lane, backend, mode):
    """Whether this (problem, lane, backend) triple is a thing to measure."""
    if lane == 0:
        return False
    if mode == "accuracy" and lane in NO_ACCURACY:
        return False
    kind = LANES[lane][2]
    if kind == "direct-external":
        if backend == "native":
            return False
    elif backend != "native":
        # Everything else is compiled into the program and does not vary with
        # the pack, so measuring it once per backend would just repeat it.
        return False
    return lane not in DECLINED[problem]


def verdict(kind, status, seconds, mode):
    """What the row is worth as a measurement.

    A pinned iterative lane is SUPPOSED to end at its iteration limit. Ending
    early means the run did not do the work the timing is divided by, so the
    figure is not comparable and is marked rather than quietly tabulated.

    That rule belongs to speed mode alone. In accuracy mode convergence is the
    point and an iteration limit is the failure; in quality mode nothing is
    divided by anything, so neither is remarkable.
    """
    if status is None:
        return "error"
    if status == -2:
        return "declined"
    if status in (6, 7, 8):
        return "unavailable"
    if mode == "accuracy":
        if status == 1:
            return "unconverged"
        if status != 0:
            return "failed"
    elif kind == "iterative":
        if status == 0:
            return "ok" if mode == "quality" else "short"
        if status != 1:
            return "failed"
    elif status != 0:
        return "failed"
    if mode != "quality" and seconds is not None and seconds <= 0:
        return "below noise"
    return "ok"


def report_row(row, mode):
    # A figure is printed only for a row that earned one. A lane the pack
    # refused still consumed wall time, and showing it would put a number in
    # the table for work that never ran.
    residual = "" if row["residual"] is None or row["residual"] < 0 \
        else f"  res={row['residual']:.2e}"
    head = (f"  {row['problem']:<12} {row['backend']:<8} "
            f"{row['method']:<19}")

    if mode == "quality":
        # No figure at all. One trial of one repeat is a correctness check,
        # and printing its time beside a speed table's numbers would invite it
        # to be read as one of them.
        print(f"{head} {row['status_text']:<24} {row['verdict']:<12}"
              f"{residual}")
        return

    if mode == "accuracy":
        total = row["seconds"] if row["verdict"] == "ok" else None
        figure = f"{total * 1e3:9.3f} ms" if total and total > 0 \
            else "        -    "
        count = f"{row['iterations']:>5} it" if row["iterations"] is not None \
            and row["iterations"] >= 0 else "     -   "
        print(f"{head} {figure} total {count}  {row['verdict']:<12}{residual}")
        return

    per = row["seconds_per_unit"] if row["verdict"] == "ok" else None
    figure = f"{per * 1e6:9.2f} us" if per and per > 0 else "        -    "
    print(f"{head} {figure}/{row['unit']:<9} x{row['repeats']:<5} "
          f"{row['verdict']:<12}{residual}")


def iteration_budget(args, mode):
    """The pinned count in speed and quality modes; the cap in accuracy mode."""
    if mode == "accuracy" and args.max_iterations is not None:
        return args.max_iterations
    return args.iterations


def sweep(built, backends, sizes, lanes, args, mode):
    numeric_mode = 1 if mode == "accuracy" else 0
    trials = 1 if mode == "quality" else args.trials
    iterations = iteration_budget(args, mode)
    rows = []
    for problem in PROBLEMS:
        executable = built[problem]
        for k in sizes:
            # The setup lane, once per (problem, size). It is no longer a term
            # in any result - nothing is subtracted now - but it is the one
            # fixed cost every lane pays before its bracket opens, so it is
            # worth naming rather than leaving inside the process time.
            setup = measure(executable, None, k, 0, 1, iterations,
                            args.restart, trials, args.tolerance, 0)
            print(f"\n{problem}  k={k}  dofs={setup['dofs']}  "
                  f"nnz={setup['nnz']}  "
                  f"assembly={(setup['seconds'] or 0) * 1e3:.1f} ms")

            for backend, provider in backends:
                for lane in lanes:
                    if not admissible(problem, lane, backend, mode):
                        continue
                    name, unit, kind = LANES[lane]

                    result = timed(
                        executable, provider, k, lane, iterations,
                        args.restart, trials, args.tolerance, numeric_mode,
                        1 if mode == "quality" else args.repeats,
                        args.min_seconds, args.max_repeats)

                    state = verdict(kind, result["status"], result["seconds"],
                                    mode)
                    work = (iterations if unit == "iteration" else 1)
                    per_repeat = (result["seconds"] / result["repeats"]
                                  if result["seconds"] is not None
                                  and result["seconds"] >= 0 else None)
                    rows.append({
                        "problem": problem, "k": k,
                        "dofs": result["dofs"], "nnz": result["nnz"],
                        "backend": backend, "lane": lane, "method": name,
                        "kind": kind, "unit": unit, "mode": mode,
                        "repeats": result["repeats"],
                        "trials": trials,
                        "pinned_iterations": (iterations
                                              if mode == "speed"
                                              and unit == "iteration"
                                              else None),
                        "tolerance": (args.tolerance if mode == "accuracy"
                                      else None),
                        "iterations": (result["iterations"]
                                       if result["iterations"] is not None
                                       and result["iterations"] >= 0
                                       else None),
                        "status": result["status"],
                        "status_text": STATUS.get(
                            result["status"],
                            "declined" if result["status"] == -2 else "error"),
                        "residual": result["residual"],
                        "seconds": result["seconds"],
                        "seconds_per_repeat": per_repeat,
                        # Only a speed figure is divided by its work; an
                        # accuracy figure is the whole solve.
                        "seconds_per_unit": ((per_repeat / work)
                                             if per_repeat is not None and work
                                             and mode == "speed" else None),
                        "seconds_assembly": setup["seconds"],
                        "seconds_process": result["process"],
                        "verdict": state,
                    })
                    report_row(rows[-1], mode)
    return rows


# ---------------------------------------------------------------------------
# the record

MODES = ("speed", "accuracy", "quality")

# What a record keeps of a row. The rest - the method's name, kind and unit,
# the status text, the mode's tolerance - is the lane table's or the settings',
# and repeating it in every row would only give the two a way to disagree.
RECORD_FIELDS = ("problem", "k", "dofs", "nnz", "backend", "lane", "status",
                 "verdict", "iterations", "residual", "repeats", "seconds",
                 "seconds_per_unit", "seconds_assembly", "seconds_process")


def record(args, bucle, backends, sizes, results):
    """Write the three modes and their provenance to `results/<machine>.json`.

    Every path is relative, as `driver.record` keeps them: a record is
    published, and the absolute paths are one machine's.
    """
    bucle = pathlib.Path(bucle)
    providers = []
    for backend, library in backends:
        if library is None:
            continue
        providers.append({"backend": backend, **provider_identity(library),
                          **PROVIDER_TERMS[backend]})
    data = {
        "format": 1,
        "benchmark": HERE.relative_to(ROOT / "benchmarks").as_posix(),
        "machine": args.record,
        "provenance": {
            "commit": driver.git("rev-parse", "HEAD"),
            "dirty": driver.worktree_dirty(),
            "date": datetime.date.today().isoformat(),
            "cpu": driver.cpu_name(),
            "os": platform.platform(),
            "buchar": {"tree": bucle.parents[2].name,
                       **driver.buchar_version(bucle),
                       "flags": ["-O", str(args.optimization)],
                       "cpu_baseline": driver.CPU_BASELINE},
            "python": platform.python_version(),
            "libraries": {},
            "providers": providers,
        },
        "trials": args.trials,
        "size_key": "k",
        "sizes": sizes,
        "settings": {"iterations": args.iterations,
                     "max_iterations": iteration_budget(args, "accuracy"),
                     "restart": args.restart,
                     "tolerance": args.tolerance,
                     "min_seconds": args.min_seconds,
                     "max_repeats": args.max_repeats},
        "programs": [{"problem": problem, "source": f"{problem}.bu"}
                     for problem in PROBLEMS],
        "backends": [backend for backend, _ in backends],
        "lanes": [{"id": lane, "name": LANES[lane][0], "unit": LANES[lane][1],
                   "kind": LANES[lane][2]}
                  for lane in sorted(LANES) if lane != 0],
        "results": {mode: [{field: row[field] for field in RECORD_FIELDS}
                           for row in rows]
                    for mode, rows in results.items()},
    }
    path = HERE / "results" / f"{args.record}.json"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8",
                    newline="\n")
    return path


# ---------------------------------------------------------------------------


def main():
    parser = argparse.ArgumentParser(
        description="Benchmark BUCHAR linear solvers across every built backend.")
    parser.add_argument("--build", choices=("dev", "stable"), default=None,
                        help="which release tree to use; BUCLE_BUILD otherwise")
    parser.add_argument("--sizes", default="40,80",
                        help="comma-separated grid parameters k; n = k*k")
    parser.add_argument("--lanes", default=None,
                        help="comma-separated lane ids; every lane otherwise")
    parser.add_argument("--iterations", type=int, default=50,
                        help="pinned iterations per solve in speed and quality "
                             "modes; the iteration cap in accuracy mode unless "
                             "--max-iterations sets one")
    parser.add_argument("--max-iterations", type=int, default=None,
                        help="the iteration cap in accuracy mode; --iterations "
                             "otherwise")
    parser.add_argument("--restart", type=int, default=30,
                        help="GMRES restart depth")
    parser.add_argument("--trials", type=int, default=7,
                        help="timed brackets per lane, taken in-process; the "
                             "minimum is reported")
    parser.add_argument("--repeats", type=int, default=None,
                        help="fixed repeats inside one bracket; grown "
                             "automatically otherwise")
    parser.add_argument("--min-seconds", type=float, default=1.0e-4,
                        help="bracket length a speed lane grows repeats to reach")
    parser.add_argument("--max-repeats", type=int, default=4096,
                        help="ceiling on that growth")
    parser.add_argument("--tolerance", type=float, default=1.0e-8,
                        help="relative residual an accuracy lane must reach")
    parser.add_argument("--mode", choices=MODES, default=None,
                        help="speed (the default) times pinned work per "
                             "iteration; accuracy times the whole solve to "
                             "--tolerance and reports the iterations it took; "
                             "quality runs each lane once and reports status "
                             "and residual only")
    parser.add_argument("--onemkl", action="store_true",
                        help="stage the oneMKL pack (several hundred MiB of "
                             "Intel runtime) and include it")
    parser.add_argument("-O", dest="optimization", type=int, default=2,
                        choices=(0, 1, 2, 3),
                        help="optimisation level for the benchmark programs")
    parser.add_argument("--json", default=None, help="also write rows here")
    parser.add_argument("--record", metavar="MACHINE",
                        help="run every mode and keep the run and its "
                             "provenance as the tracked record "
                             "results/MACHINE.json")
    args = parser.parse_args()
    if args.record and (args.mode or args.lanes or args.repeats is not None):
        parser.error("--record runs every mode and every lane with grown "
                     "repeats; it takes no --mode, --lanes or --repeats")

    build = args.build or os.environ.get("BUCLE_BUILD") or "dev"
    bucle = bucle_locator.resolve_or_exit(args.build, ROOT, announce=True)
    sizes = [int(value) for value in args.sizes.split(",") if value.strip()]
    lanes = ([int(value) for value in args.lanes.split(",") if value.strip()]
             if args.lanes else sorted(LANES))

    backends, skipped = discover_backends(build, args.onemkl)
    print(f"backends: {', '.join(name for name, _ in backends)}")
    for name, reason in skipped:
        print(f"  skipped {name}: {reason}")

    built = build_programs(bucle, args.optimization)
    modes = MODES if args.record else (args.mode or "speed",)
    results = {}
    for mode in modes:
        if len(modes) > 1:
            print(f"\n=== {mode} ===")
        results[mode] = sweep(built, backends, sizes, lanes, args, mode)
    rows = [row for mode in modes for row in results[mode]]

    if args.json:
        pathlib.Path(args.json).write_text(json.dumps(rows, indent=2),
                                           encoding="utf-8")
        print(f"\nwrote {args.json}")

    # A lane that did not reach the tolerance is a finding about the method,
    # not a defect in the suite - jacobi on a Laplacian is the textbook case -
    # so it is named separately and does not fail the run. What fails a run is
    # a lane that could not produce a result at all.
    bad = [row for row in rows if row["verdict"] in ("error", "failed")]
    slow = [row for row in rows if row["verdict"] == "unconverged"]
    print(f"\n{len(rows)} measurements, {len(bad)} failed")
    for row in bad:
        print(f"  {row['problem']} {row['backend']} {row['method']}: "
              f"{row['status_text']}")
    for row in slow:
        reached = ("unknown" if row["residual"] is None
                   else f"{row['residual']:.2e}")
        print(f"  no convergence within "
              f"{iteration_budget(args, 'accuracy')} iterations: "
              f"{row['problem']} {row['backend']} {row['method']} "
              f"(residual {reached})")
    if bad:
        if args.record:
            print("nothing recorded: a record keeps only a run in which every "
                  "lane produced a result")
        return 1
    if args.record:
        path = record(args, bucle, backends, sizes, results)
        print(f"\nrecorded {path.relative_to(ROOT).as_posix()}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
