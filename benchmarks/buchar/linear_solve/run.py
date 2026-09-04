#!/usr/bin/env python3
"""Drive the BUCHAR linear solve benchmark: iterative, native direct, and
every external provider pack that is built.

WHY THE TIMING LIVES HERE AND NOT IN THE BENCHMARK. BUCHAR has no clock. No
builtin reads a monotonic time, so a BUCHAR program cannot time itself and the
only clock available is the one around a whole process. That single fact shapes
everything below.

Two consequences, and what is done about each.

  PROCESS OVERHEAD IS IN EVERY SAMPLE. Starting the executable, building the
  operator, forming the right-hand side, loading a provider library and
  computing a symbolic analysis all happen before or outside the repeated work.
  None of it is subtracted by a baseline lane; it is CANCELLED, by timing each
  lane at `repeats` and again at `2 * repeats` and taking the difference. Every
  one-off cost is identical in the two runs and drops out, whatever it consists
  of - which matters, because the fixed cost is not the same for every backend.
  Lane 0 is still measured and reported, but as information about setup, not as
  a term in the result.

  TIME-TO-CONVERGE IS THE WRONG QUANTITY. It mixes how fast an iteration is
  with how many iterations a method needs, and only the first is a property of
  the implementation. So the iterative lanes run a FIXED iteration count - the
  benchmark sets a tolerance no residual reaches - and the reported figure is
  time per iteration. How many iterations a method actually needs is a
  different question, and --mode quality answers it separately.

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

Usage:
    python benchmarks/buchar/linear_solve/run.py --build dev
    python benchmarks/buchar/linear_solve/run.py --build dev --mode quality
    python benchmarks/buchar/linear_solve/run.py --build dev --onemkl
    python benchmarks/buchar/linear_solve/run.py --build dev --sizes 40,80 --json r.json

Run it from anywhere; it re-roots itself at the repository, which BUCHAR module
resolution requires in order to find languages/buchar/stdlib.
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

HERE = ROOT / "benchmarks" / "buchar" / "linear_solve"
WORK = ROOT / "local" / "tmp" / "benchmarks" / "linear_solve"
PROBLEMS = ("laplacian2d", "convdiff2d")

# A lane's `unit` says what one repeat costs, so a measured time can be divided
# into something comparable across methods:
#   "iteration"  one repeat is `iterations` iterations; report time/iteration
#   "call"       one repeat is one call; report time/call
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


# ---------------------------------------------------------------------------
# building and running


def build_programs(bucle, optimization):
    """Compile each benchmark to an executable once.

    An executable, never `bucle run`: the JIT would put compilation inside the
    interval being timed, which is the one thing a wall-clock measurement of a
    whole process cannot subtract away.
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


def run_once(executable, provider, k, lane, repeats, iterations, restart):
    """One timed process. Returns (seconds, n, stored, status, residual)."""
    environment = dict(os.environ)
    if provider is None:
        environment.pop("BUCHAR_DIRECT_PROVIDER", None)
    else:
        environment["BUCHAR_DIRECT_PROVIDER"] = str(provider)

    payload = f"{k}\n{lane}\n{repeats}\n{iterations}\n{restart}\n"
    started = time.perf_counter()
    done = subprocess.run([str(executable)], input=payload, env=environment,
                          cwd=WORK, capture_output=True, text=True)
    elapsed = time.perf_counter() - started

    if done.returncode != 0:
        return elapsed, None, None, None, None
    lines = [line for line in done.stdout.splitlines() if line.strip()]
    if len(lines) < 4:
        return elapsed, None, None, None, None
    try:
        return (elapsed, int(lines[0]), int(lines[1]), int(lines[2]),
                float(lines[3]))
    except ValueError:
        return elapsed, None, None, None, None


def measure(executable, provider, k, lane, repeats, iterations, restart,
            trials):
    """The minimum of `trials` samples, with the last run's reported outcome.

    The minimum rather than the mean: on a wall clock every source of error is
    additive - scheduling, other processes, frequency scaling - so the smallest
    sample is the least contaminated, and averaging folds contamination in
    rather than out.
    """
    samples = []
    outcome = (None, None, None, None)
    for _ in range(trials):
        elapsed, n, stored, status, residual = run_once(
            executable, provider, k, lane, repeats, iterations, restart)
        samples.append(elapsed)
        outcome = (n, stored, status, residual)
    return min(samples), outcome


def calibrate(executable, provider, k, lane, iterations, restart, baseline,
              target, cap):
    """Grow `repeats` until the lane's own work dominates everything fixed."""
    repeats = 1
    while True:
        elapsed, outcome = measure(executable, provider, k, lane, repeats,
                                   iterations, restart, 1)
        if outcome[2] is None or outcome[2] < 0:
            return repeats
        if elapsed - baseline >= target or repeats >= cap:
            return repeats
        repeats *= 2


def marginal_cost(executable, provider, k, lane, repeats, iterations, restart,
                  trials):
    """The cost of ONE unit of the lane's work, by a two-point slope.

    Time a process at `repeats` and again at `2 * repeats`, and take the
    difference. Everything that happens once - starting the process, building
    the operator, forming the right-hand side, loading a provider library,
    computing the symbolic analysis - is identical in both runs and cancels
    exactly, leaving the marginal cost of the repeated work.

    This replaces subtracting a lane-0 baseline, which could only remove the
    overhead lane 0 also has. It could not remove a provider load, and that
    omission was not academic: the first oneMKL numbers were dominated by
    mapping several hundred megabytes of Intel runtime, which lane 0 never
    touches and so never subtracted. A slope removes fixed cost without having
    to know what the fixed cost consists of.

    Returns (seconds_per_repeat, outcome, low, high).
    """
    low, outcome = measure(executable, provider, k, lane, repeats, iterations,
                           restart, trials)
    high, outcome = measure(executable, provider, k, lane, 2 * repeats,
                            iterations, restart, trials)
    return (high - low) / repeats, outcome, low, high


# ---------------------------------------------------------------------------
# the sweep


def admissible(problem, lane, backend):
    """Whether this (problem, lane, backend) triple is a thing to measure."""
    if lane == 0:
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


def verdict(kind, status, net, quality=False):
    """What the row is worth as a measurement.

    A pinned iterative lane is SUPPOSED to end at its iteration limit. Ending
    early means the run did not do the work the timing is divided by, so the
    figure is not comparable and is marked rather than quietly tabulated.

    That rule is about timing only. In quality mode nothing is divided by
    anything, so converging early is the good outcome rather than a short
    sample, and it is not marked.
    """
    if status is None:
        return "error"
    if status == -2:
        return "declined"
    if status in (6, 7, 8):
        return "unavailable"
    if kind == "iterative":
        if status == 0:
            return "ok" if quality else "short"
        if status != 1:
            return "failed"
    elif status != 0:
        return "failed"
    if net is not None and net <= 0:
        return "below noise"
    return "ok"


def report_row(row):
    # A figure is printed only for a row that earned one. A lane the pack
    # refused still consumed wall time, and showing it would put a number in
    # the table for work that never ran.
    per = row["seconds_per_unit"] if row["verdict"] == "ok" else None
    figure = f"{per * 1e6:9.2f} us" if per and per > 0 else "        -    "
    residual = "" if row["residual"] is None or row["residual"] < 0 \
        else f"  res={row['residual']:.2e}"
    print(f"  {row['problem']:<12} n={row['n'] or 0:<6} {row['backend']:<8} "
          f"{row['method']:<19} {figure}/{row['unit']:<9} "
          f"x{row['repeats']:<5} {row['verdict']:<12}{residual}")


def sweep(built, backends, sizes, lanes, iterations, restart, trials, repeats,
          target, cap, quality):
    rows = []
    for problem in PROBLEMS:
        executable = built[problem]
        for k in sizes:
            # One baseline per (problem, size). It is a property of the
            # program's setup, which no provider takes part in, so it is
            # measured once and shared by every backend at this size.
            baseline, base_outcome = measure(executable, None, k, 0, 1,
                                             iterations, restart, trials)
            print(f"\n{problem}  k={k}  n={base_outcome[0]}  "
                  f"stored={base_outcome[1]}  "
                  f"setup={baseline * 1e3:.1f} ms")

            for backend, provider in backends:
                for lane in lanes:
                    if not admissible(problem, lane, backend):
                        continue
                    name, unit, kind = LANES[lane]

                    # Probe once before timing anything. A lane the operator or
                    # the pack refuses costs one process to find out, instead of
                    # a calibration sweep and ten trials that produce a number
                    # with nothing behind it.
                    probe_seconds, outcome = measure(
                        executable, provider, k, lane, 1, iterations, restart, 1)
                    n, stored, status, residual = outcome
                    state = verdict(kind, status, None, quality)

                    chosen = 1
                    per_repeat = None
                    low = high = None
                    if state == "ok" and not quality:
                        chosen = repeats if repeats is not None else calibrate(
                            executable, provider, k, lane, iterations, restart,
                            baseline, target, cap)
                        per_repeat, outcome, low, high = marginal_cost(
                            executable, provider, k, lane, chosen, iterations,
                            restart, trials)
                        n, stored, status, residual = outcome
                        state = verdict(kind, status, per_repeat, quality)

                    work = iterations if unit == "iteration" else 1
                    rows.append({
                        "problem": problem, "k": k, "n": n, "stored": stored,
                        "backend": backend, "lane": lane, "method": name,
                        "kind": kind, "unit": unit, "repeats": chosen,
                        "iterations": iterations if unit == "iteration" else None,
                        "status": status,
                        "status_text": STATUS.get(status, "declined"
                                                  if status == -2 else "error"),
                        "residual": residual,
                        "seconds_setup": baseline,
                        "seconds_at_repeats": low,
                        "seconds_at_double": high,
                        "seconds_per_repeat": per_repeat,
                        "seconds_per_unit": ((per_repeat / work)
                                             if per_repeat is not None and work
                                             else None),
                        "verdict": state,
                    })
                    report_row(rows[-1])
    return rows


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
                        help="pinned iterations per iterative solve")
    parser.add_argument("--restart", type=int, default=30,
                        help="GMRES restart depth")
    parser.add_argument("--trials", type=int, default=5,
                        help="samples per measurement; the minimum is reported")
    parser.add_argument("--repeats", type=int, default=None,
                        help="fixed repeat count; calibrated automatically otherwise")
    parser.add_argument("--target-seconds", type=float, default=0.35,
                        help="net time a calibrated lane aims for")
    parser.add_argument("--max-repeats", type=int, default=4096,
                        help="calibration ceiling")
    parser.add_argument("--mode", choices=("speed", "quality"), default="speed",
                        help="speed times pinned work; quality runs each lane "
                             "once and reports status and residual only")
    parser.add_argument("--onemkl", action="store_true",
                        help="stage the oneMKL pack (several hundred MiB of "
                             "Intel runtime) and include it")
    parser.add_argument("-O", dest="optimization", type=int, default=2,
                        choices=(0, 1, 2, 3),
                        help="optimisation level for the benchmark programs")
    parser.add_argument("--json", default=None, help="also write rows here")
    args = parser.parse_args()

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
    rows = sweep(built, backends, sizes, lanes, args.iterations, args.restart,
                 args.trials, args.repeats, args.target_seconds,
                 args.max_repeats, args.mode == "quality")

    if args.json:
        pathlib.Path(args.json).write_text(json.dumps(rows, indent=2),
                                           encoding="utf-8")
        print(f"\nwrote {args.json}")

    bad = [row for row in rows if row["verdict"] in ("error", "failed")]
    print(f"\n{len(rows)} measurements, {len(bad)} failed")
    for row in bad:
        print(f"  {row['problem']} {row['backend']} {row['method']}: "
              f"{row['status_text']}")
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
