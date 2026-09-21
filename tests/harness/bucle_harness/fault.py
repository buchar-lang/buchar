# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""FAULTALLOC allocation-failure sweep for behavioral compile cases.

BUCLE/HARN-7. `RUNTIME-7C` and `7-E` added failure paths - the
`ALLOCATION_FAILED` status, and the `bucle_rt_ws_abort` that makes a failed
kernel atomic - that no suite could execute, because nothing could make an
allocation fail. `--fault-alloc N` can. This lane is what turns that into a
standing observation rather than a one-off experiment.

A case marked `expect_alloc_fault` is compiled once under `--fault-alloc 0`,
which installs the run-time-selectable instrumentation. That executable first
counts the program's allocations and then runs once per allocation with
`BUCLE_FAULT_ALLOC=N`. Each run is classified and the whole sweep is compared
against `expected.alloc_fault.txt`.

HARN-7 recorded the classification rather than asserting the property, because
the property did not hold: `bucle_arc_alloc` returned NULL exactly as its ABI
promised and its callers dereferenced it, so 26 of `t649`'s 34 injection points
crashed. BUCLE/RUNTIME-8 closed that - every allocation a program performs now
reaches a checked door - so the property is asserted here rather than merely
described.

Three properties, on top of the golden, because a golden alone cannot tell a
working sweep from a vacuous one:

  * no run may be classified `crash`. That is RUNTIME-8's whole claim: an
    allocation failure is a diagnostic, and a nonzero exit carrying none is an
    access violation by another name.
  * at least one run must be `trapped`, or the case no longer reaches a failure
    path at all and proves nothing;
  * no run may leak, whatever else it did. That is the 7-E atomicity claim, and
    it is the one thing that must never regress silently.

The golden stays, and is now the record of WHICH operation each allocation
belongs to rather than of which ones survive - a reviewer reads `N=21 trapped
runtime error: '+' ran out of memory building the result at 3` and can see the
sweep is hitting the code it means to.

Both execution modes. An emitted executable is compiled once and receives its
per-run selector through the environment. A JIT sweep retains one `bucle run`
process per injection point because that command owns compilation and execution
together. Either process reports an access violation through its nonzero exit
status, so both are classified against the same golden.
"""

from dataclasses import dataclass, field
import pathlib
import re
import subprocess
import time

from .process import ROOT, norm_text, run_process


MARKER = "expect_alloc_fault"
GOLDEN = "expected.alloc_fault.txt"
PHASE = "allocation fault sweep"
SELECTOR_ENV = "BUCLE_FAULT_ALLOC"

LEAK_PREFIX = "HEAPTRC: memory leak:"
REPORT_RE = re.compile(r"^FAULTALLOC: (\d+) allocation\(s\)", re.MULTILINE)
DIAGNOSTIC_RE = re.compile(r"^runtime error: .*$", re.MULTILINE)

# An emitted sweep is one compile and N+1 runs; a JIT sweep is N+1 `bucle run`
# invocations. Either shape stalls on an unbounded allocation count, so the cap
# is a diagnostic rather than a silent truncation.
MAX_ALLOCATIONS = 200

# The sweep gets a far longer per-run timeout than an ordinary case. A swept
# program is not slow - a crashing one returns in under a tenth of a second even
# with sixteen of them running at once - but the sweep still creates one process
# per allocation, which is two orders of magnitude more process creation than
# any other case, and under `--jobs auto` an occasional execution has stalled
# well past the 5s an ordinary run is given.
RUN_TIMEOUT = 30

# A stall is machine state, not compiler behaviour, so one is retried rather
# than recorded. A second is not: an injection point that reliably hangs instead
# of crashing is a real observation about an unguarded allocation failure, and
# smoothing it away is exactly the blindness this lane exists to remove. The
# retry is reported even when it succeeds, so intermittency stays visible
# without entering the golden.
RUN_RETRIES = 1


@dataclass
class FaultResult:
    requested: bool = False
    observed: bool = False
    allocations: int = 0
    retried: list[str] = field(default_factory=list)
    lines: list[str] = field(default_factory=list)
    trapped: int = 0
    crashed: list[str] = field(default_factory=list)
    leaked: list[str] = field(default_factory=list)
    diagnostic: str = ""
    seconds: float = 0.0

    def report(self) -> str:
        """The recorded form, compared against GOLDEN."""
        return "\n".join([f"allocations {self.allocations}", *self.lines]) + "\n"


def requested(case_path: pathlib.Path) -> bool:
    return (case_path / MARKER).exists()


def _leak(text: str) -> str:
    for line in text.splitlines():
        if line.startswith(LEAK_PREFIX):
            return line
    return ""


def _classify(returncode: int, output: str) -> tuple[str, str]:
    """One run's outcome, as (verdict, detail)."""
    leak = _leak(output)
    if returncode == 0:
        return ("ok", leak)
    diagnosed = DIAGNOSTIC_RE.search(output)
    if diagnosed:
        return ("trapped", leak or diagnosed.group(0))
    # No diagnostic and a nonzero status: the allocation failure was not
    # handled. On Windows an access violation arrives as 0xC0000005, which is
    # worth naming rather than recording as an unsigned decimal.
    return ("crash", "status 0x{:08x}".format(returncode & 0xFFFFFFFF))


def _run_one(build, index: int, timeout: int | None, retried: list[str]):
    """Compile and run at one injection point; a string is a failure to observe.

    A `None` compile command means the run command does both, which is how the
    JIT reaches this lane: `bucle run --fault-alloc N` compiles in memory and
    executes in one process.
    """
    compile_command, run_command, cwd, env = build(index)
    for attempt in range(RUN_RETRIES + 1):
        if compile_command is not None:
            compiled = run_process(compile_command)
            if compiled.returncode != 0:
                return ("--fault-alloc compilation failed: "
                        + norm_text(compiled.stdout + compiled.stderr).strip())
        try:
            executed = run_process(run_command, cwd=cwd or ROOT,
                                   timeout=timeout or RUN_TIMEOUT, env=env)
        except subprocess.TimeoutExpired:
            if attempt == RUN_RETRIES:
                return "--fault-alloc execution timed out"
            retried.append(f"N={index} execution timed out and was retried")
            continue
        return (executed.returncode, norm_text(executed.stdout + executed.stderr))


def sweep(build, *, timeout: int | None = None) -> FaultResult:
    """Count a program's allocations, then fail each one in turn.

    `build` takes an allocation index (0 counts without failing) and returns the
    (compile_command, run_command, cwd, environment) tuple for that run. A
    `None` compile command means the executable has already been compiled, or
    the run command compiles and executes in one process.
    """
    started = time.perf_counter()
    result = FaultResult(requested=True)
    try:
        discovery = _run_one(build, 0, timeout, result.retried)
        if isinstance(discovery, str):
            result.diagnostic = discovery
            return result
        returncode, output = discovery
        found = REPORT_RE.search(output)
        if returncode != 0 or not found:
            result.diagnostic = (
                "--fault-alloc 0 did not reach the exit report: "
                + (output.strip() or "exit {}".format(returncode)))
            return result
        result.allocations = int(found.group(1))
        if result.allocations > MAX_ALLOCATIONS:
            result.diagnostic = (
                f"{result.allocations} allocations exceeds the sweep cap of "
                f"{MAX_ALLOCATIONS}; {MARKER} wants a case with a bounded "
                f"allocation count")
            return result
        if _leak(output):
            result.diagnostic = "the case leaks before any failure is injected"
            return result

        for index in range(1, result.allocations + 1):
            one = _run_one(build, index, timeout, result.retried)
            if isinstance(one, str):
                result.diagnostic = f"N={index}: {one}"
                return result
            verdict, detail = _classify(*one)
            leak = _leak(one[1])
            if leak:
                result.leaked.append(f"N={index} {leak}")
            if verdict == "trapped":
                result.trapped += 1
            elif verdict == "crash":
                result.crashed.append(f"N={index} {detail}")
            result.lines.append(
                f"N={index} {verdict}" + (f" {detail}" if detail else ""))
        result.observed = True
    finally:
        result.seconds = time.perf_counter() - started
    return result


def _diff(expected: str, actual: str) -> list[str]:
    """Only the lines that moved: a full sweep is too long to print twice."""
    want = expected.splitlines()
    got = actual.splitlines()
    lines = []
    for index in range(max(len(want), len(got))):
        left = want[index] if index < len(want) else "<missing>"
        right = got[index] if index < len(got) else "<missing>"
        if left != right:
            lines.append(f"  expected: {left}")
            lines.append(f"  got:      {right}")
    return lines


def validate(result: FaultResult, label: str, golden: pathlib.Path,
             details: list[str]) -> bool:
    if not result.requested:
        return True
    if not result.observed:
        details.append(f"{label} allocation fault sweep was not observed: "
                       + (result.diagnostic or "no reason recorded"))
        return False
    ok = True
    # Not a failure, but not silent either: a run that only completed on a
    # retry is the shape an intermittent hang would take.
    for note in result.retried:
        details.append(f"[NOTE] {label} {note}")
    # BUCLE/RUNTIME-8's claim: an allocation failure is reported, never suffered.
    # A nonzero exit carrying no `runtime error:` line is an access violation,
    # and the golden below would also catch it - but as a text difference among
    # thirty others, which says nothing about which of them mattered.
    if result.crashed:
        details.append(f"{label} crashes on an allocation-failure path instead "
                       f"of reporting it")
        details += result.crashed
        ok = False
    # The 7-E claim: whatever a run did, it gave every block back.
    if result.leaked:
        details.append(f"{label} leaks on an allocation-failure path")
        details += result.leaked
        ok = False
    # A sweep that never reaches a failure path records a tidy file of crashes
    # and proves nothing, so that is a defect in the case rather than in the code.
    if result.trapped == 0:
        details.append(f"{label} never reached a handled allocation failure; "
                       f"{MARKER} wants a case that does")
        ok = False
    if not golden.exists():
        details.append(f"[SKIP] no {GOLDEN} for {label}")
        return ok
    expected = norm_text(golden.read_text(encoding="utf-8"))
    actual = norm_text(result.report())
    if actual != expected:
        details.append(f"{label} differs from {GOLDEN}")
        details += _diff(expected, actual)
        ok = False
    return ok
