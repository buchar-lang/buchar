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
"""

from dataclasses import dataclass
import pathlib
import subprocess
import time

from .process import ROOT, norm_text, run_process


MARKER = "expect_heap_balance"
# Every finding the runtime prints carries this prefix, and a clean program
# prints nothing at all, so one match is the whole contract.
REPORT_PREFIX = "HEAPTRC:"
LEAK_PREFIX = "HEAPTRC: memory leak:"
PHASE = "heap balance probe"


@dataclass
class HeapResult:
    requested: bool = False
    observed: bool = False
    findings: str = ""
    diagnostic: str = ""
    seconds: float = 0.0


def requested(case_path: pathlib.Path) -> bool:
    return (case_path / MARKER).exists()


def _findings(text: str) -> str:
    return "\n".join(line for line in text.splitlines()
                     if line.startswith(REPORT_PREFIX))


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
    finally:
        result.seconds = time.perf_counter() - started
    return result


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
    return True
