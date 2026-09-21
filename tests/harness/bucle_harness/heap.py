# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""HEAPTRC heap-hygiene observation for behavioral compile cases.

A case is stdout-or-error otherwise, so what a program does to its heap is
invisible to it. A case marked `expect_heap_balance` is therefore compiled and
executed a second time under `--heaptrc`, and must reach exit with nothing to
report.

Two findings, not one (BUCLE/HARN-6):

  * a leak - it reached exit still holding a block;
  * an over-release - it gave up an ARC block it had already given up.

The second is why this lane could once pass a program that was corrupting its
own heap. Balance is the wrong question to ask about an ownership bug: a double
release leaves allocs equal to frees, because the second release never reaches
`free` at all - it decrements a refcount inside memory the program no longer
owns. The runtime now quarantines that block and stamps its header, so the
second release is named instead of absorbed, and the case fails.

Findings, never a trace. Whether a program leaked or over-released is a property
of the program; a backtrace is a property of the machine and the optimizer, and
could not be recorded as a golden. So the lane asserts the absence of any
`HEAPTRC:` line rather than comparing a recorded one, which also means a finding
this file has never heard of fails the case rather than passing quietly.

The regime is opt-in per case because it costs a second compilation and a
second execution, and because the exit report is emitted before every `return`
in `main`: a case that cannot reach a normal exit cannot be observed at all,
and says so rather than passing silently.

Saying so is `not_probed` (BUCLE/JIT-HEAP-PARALLEL). The probe runs only after
the ordinary run has reached a normal exit, so when that run failed there is no
probe to have a finding, and the lane's job is to name the run that failed
first rather than to complain about a report nobody tried to produce.

A third thing had to be made distinguishable (BUCLE/HARN-10): balance from
absence. `HARN-5` closed the lane over a hole it called unclosable - a marked
case that allocates nothing prints exactly what a balanced one prints, so the
marker passes while proving nothing - and `1-22` and `DYNARRAYVALUEINIT-B3b-(2)`
each answered it by reading emitted IR for an allocating call site by hand. The
report now opens with an unconditional `HEAPTRC-CENSUS:` line carrying the
allocation count, so the question is mechanical: a marked case whose count is
zero fails as a marker that proves nothing.

The census also replaces an inference with evidence. Observation used to be
argued from exit status 0 - the report is emitted before every `return`, so a
clean exit implies it ran. It is now read directly: the census line is present
iff the report ran, and its absence fails the case instead of reading as
silence.
"""

from dataclasses import dataclass
import pathlib
import re
import subprocess
import time

from .process import ROOT, norm_text, run_process


MARKER = "expect_heap_balance"
# Every finding the runtime prints carries this prefix, and a clean program
# prints no finding at all, so one match is the whole contract.
REPORT_PREFIX = "HEAPTRC:"
LEAK_PREFIX = "HEAPTRC: memory leak:"
# The census is not a finding and deliberately does not wear the finding prefix,
# so the rule above stays exactly as strict as it was.
CENSUS_RE = re.compile(
    r"^HEAPTRC-CENSUS: allocs=(\d+) frees=(\d+) live=(\d+)$", re.MULTILINE)
PHASE = "heap balance probe"


@dataclass
class HeapResult:
    requested: bool = False
    observed: bool = False
    findings: str = ""
    # None when the report did not run; otherwise the program's own history.
    allocs: int | None = None
    frees: int | None = None
    live: int | None = None
    diagnostic: str = ""
    seconds: float = 0.0


def requested(case_path: pathlib.Path) -> bool:
    return (case_path / MARKER).exists()


def _findings(text: str) -> str:
    return "\n".join(line for line in text.splitlines()
                     if line.startswith(REPORT_PREFIX))


def _census(result: HeapResult, text: str) -> None:
    """Read the last census line; a program may report from several `main`s."""
    found = None
    for found in CENSUS_RE.finditer(text):
        pass
    if found is None:
        return
    result.allocs, result.frees, result.live = (int(g) for g in found.groups())


def probe(run_command: list[str], *, compile_command: list[str] | None = None,
          cwd: pathlib.Path | None = None, stdin_text: str | None = None,
          timeout: int | None = None) -> HeapResult:
    """Build (when a command is given) and run one case under `--heaptrc`."""
    started = time.perf_counter()
    result = HeapResult(requested=True)
    try:
        if compile_command is not None:
            compiled = run_process(compile_command)
            if compiled.returncode != 0:
                result.diagnostic = (
                    "--heaptrc compilation failed: "
                    + norm_text(compiled.stdout + compiled.stderr).strip())
                return result
        try:
            executed = run_process(run_command, cwd=cwd or ROOT,
                                   stdin_text=stdin_text, timeout=timeout)
        except subprocess.TimeoutExpired:
            result.diagnostic = "--heaptrc execution timed out"
            return result
        output = norm_text(executed.stdout + executed.stderr)
        if executed.returncode != 0:
            result.diagnostic = (f"--heaptrc execution exited "
                                 f"{executed.returncode}: {output.strip()}")
            return result
        result.observed = True
        result.findings = _findings(output)
        _census(result, output)
    finally:
        result.seconds = time.perf_counter() - started
    return result


def not_probed(*, timed_out: bool, runtime_rc: int | None, output: str,
               timeout: int) -> HeapResult:
    """A requested probe the case's own run made impossible (JIT-HEAP-PARALLEL).

    The probe costs a second build and a second execution, so an adapter runs
    it only once the ordinary run has reached a normal exit. Until this
    existed, the marked case then carried its untouched `HeapResult` into
    `validate` and failed as `heap balance was not observed` with an empty
    diagnostic - the one arm of this lane that named nothing, because every
    arm inside `probe` sets one and this arm never enters `probe` at all.

    Under `--jobs auto` that was the whole visible symptom of a run that had
    timed out, which is why the four `direct_*` solver cases failed in the
    suite and passed under `--case`. Name the run that failed first instead:
    the probe is a consequence here, never the finding.
    """
    if timed_out:
        reason = (f"the case's own execution timed out after {timeout}s, "
                  f"before the probe could run")
    else:
        reason = (f"the case's own execution exited {runtime_rc} before the "
                  f"probe could run, and {MARKER} requires a case that "
                  f"reaches a normal exit: {output.strip()}")
    return HeapResult(requested=True, diagnostic=reason)


def validate(result: HeapResult, label: str, details: list[str]) -> bool:
    if not result.requested:
        return True
    if not result.observed:
        details.append(
            f"{label} heap balance was not observed: "
            + (result.diagnostic
               or f"{MARKER} requires a case that runs to a normal exit"))
        return False
    if result.findings:
        details.append(f"{label} reports a heap finding under --heaptrc")
        details.append(result.findings)
        return False
    # Ranked below findings on purpose: a leaking case must be told it leaks,
    # not told its report is missing, whatever else its output lacked.
    if result.allocs is None:
        details.append(
            f"{label} printed no --heaptrc census: the exit report did not run")
        return False
    if result.allocs == 0:
        details.append(
            f"{label} marker proves nothing: the program allocated nothing "
            f"under --heaptrc, so its balance is vacuous; mark a case that "
            f"exercises the lifetime in question, or drop {MARKER}")
        return False
    return True
