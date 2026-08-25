"""HEAPTRC heap-balance observation for behavioral compile cases.

A case is stdout-or-error otherwise, so a runtime leak is invisible to it. A
case marked `expect_heap_balance` is therefore compiled and executed a second
time under `--heaptrc`, and must reach exit having freed every heap block it
allocated.

Balance only, never a trace. `allocs == frees` is a property of the program;
a backtrace is a property of the machine and the optimizer, and could not be
recorded as a golden.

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
LEAK_PREFIX = "HEAPTRC: memory leak:"
PHASE = "heap balance probe"


@dataclass
class HeapResult:
    requested: bool = False
    observed: bool = False
    leak: str = ""
    diagnostic: str = ""
    seconds: float = 0.0


def requested(case_path: pathlib.Path) -> bool:
    return (case_path / MARKER).exists()


def _leak_report(text: str) -> str:
    return "\n".join(line for line in text.splitlines()
                     if line.startswith(LEAK_PREFIX))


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
        result.leak = _leak_report(output)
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
    if result.leak:
        details.append(f"{label} leaks heap blocks under --heaptrc")
        details.append(result.leak)
        return False
    return True
