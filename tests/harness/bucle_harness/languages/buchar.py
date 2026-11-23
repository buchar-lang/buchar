# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""BUCHAR adapter implementing the common behavioral golden contract."""

from dataclasses import dataclass, field
import pathlib
import re
import shutil
import subprocess
import time

from .. import fault, heap
from ..model import CaseResult, CaseRun, CaseSpec
from ..deep import GOLDENS as DEEP_GOLDENS, collect as collect_deep
from ..process import (LANGUAGES_DIR, ROOT, find_bucle, norm_text,
                       program_args, run_process, unit_cache_dir)


LANGUAGE = "buchar"
SUITE = "compile"
CASES_ROOT = ROOT / "tests" / LANGUAGE / "cases" / "compile"
GRAMMAR = ROOT / "languages" / LANGUAGE / "grammar" / "buchar.bg"
TMP_ROOT = ROOT / "local" / "tmp" / "unified_harness" / LANGUAGE / SUITE
SAVE_SINK = ROOT / "local" / "tmp" / "buchar_save_sink"
EXE_TIMEOUT = 5
# BUCLE/JIT-HEAP-PARALLEL. The two execution lanes do not time the same work.
# `--emit exe` compiles in a separate, entirely untimed process and EXE_TIMEOUT
# then bounds `main.exe` alone; `bucle run` compiles, generates code and
# executes in ONE process, so the same number has to cover all three. The
# heaviest case in the corpus spends 2.5s compiling and 0.13s running, which
# leaves the exe lane a 38x margin and the JIT lane 1.9x - and `--jobs auto`
# erases the second. What surfaced was not an honest timeout but the heap lane
# reporting a probe that never ran.
#
# Sized like fault.RUN_TIMEOUT, and for the same reason: the exe lane bounds
# its compile not at all, so any finite JIT budget is already the stricter of
# the two, and the number is chosen so that only a genuine hang reaches it.
JIT_TIMEOUT = 30
FIXTURES_DIR = "fixtures"
EXE_ONLY_MARKER = "exe_only"
# OTHER/HARN-14: a case whose execution the parallel batch itself can stall.
# t1429's final directory rename blocked in MoveFileExW for ~56s under
# `--jobs auto` - the file system busy with the suite's fresh executables - and
# passes alone in 0.04s. The marker puts the case in the scheduler's serial
# lane, after the parallel batch, rather than raising a budget for every case.
RUN_SERIAL_MARKER = "run_serial"
# BUCLE/HARN-13: the compile-time analogue of 1-18A's run-time write container.
#
# `@snapshot`, `@save` and `@load` resolve a relative `file=` against the
# COMPILER's working directory - the diagnostic says so - and the harness
# compiles every case from ROOT, so a case naming a bare `force.buex` writes it
# into the worktree root. `local/tmp/buchar_save_sink` already contains that for
# every case that can name it, but `ai175_snapshot_save_load` cannot: its
# `@load` line is rendered into `buchar_ai_guide.md`, and LA7 gives that reader
# no repository
# to resolve a `local/tmp/...` path against. So the containment moves from the
# path to the directory the path is resolved from, and the case keeps the bare
# name the guide needs.
COMPILE_CWD_MARKER = "compile_cwd"
COMPILE_CWD_ROOT = TMP_ROOT / "cwd"

EXPECTED_ERROR = "expected.error.txt"
EXPECTED_STDOUT = "expected.stdout.txt"
EXPECTED_RUNTIME_ERROR = "expected.runtime_error.txt"
EXPECTED_COMPILE_LOG = "expected.compile_log.txt"
EXPECTED_SAVED_DIR = "expected.saved"

COMPILE_LOG_CHROME = ("wrote ",)
COMPILE_LOG_SUBS = (
    (re.compile(r"\d{4}-\d{2}-\d{2}"), "<date>"),
    (re.compile(r"\d{2}:\d{2}:\d{2}"), "<time>"),
    (re.compile(r"\+\d+\.\d{3}s"), "<elapsed>"),
)


@dataclass
class ModeResult:
    mode: str
    compile_rc: int
    compile_log: str
    emitted_log: str
    saved: dict[str, str]
    runtime_rc: int | None = None
    program_output: str = ""
    timed_out: bool = False
    execution_artifacts_changed: bool = False
    heap_balance: heap.HeapResult = field(default_factory=heap.HeapResult)
    alloc_fault: fault.FaultResult = field(default_factory=fault.FaultResult)
    timings: dict[str, float] = field(default_factory=dict)
    operations: dict[str, int] = field(default_factory=dict)
    deep_artifacts: dict[str, str] = field(default_factory=dict)


def _read(path: pathlib.Path) -> str:
    return norm_text(path.read_text(encoding="utf-8"))


def _normalize_case_root(text: str) -> str:
    return text.replace(
        "<repo>\\tests\\buchar\\sem\\",
        "<repo>\\tests\\buchar\\cases\\compile\\",
    ).replace(
        "<repo>/tests/buchar/sem/",
        "<repo>/tests/buchar/cases/compile/",
    )


def _normalize_compile_log(text: str) -> str:
    normalized = text.replace(str(ROOT), "<repo>").replace(ROOT.as_posix(), "<repo>")
    return _normalize_case_root(norm_text(normalized))


def _extract_compile_log(text: str) -> str:
    kept = [line for line in text.splitlines()
            if not line.startswith(COMPILE_LOG_CHROME)]
    output = "\n".join(kept)
    for pattern, replacement in COMPILE_LOG_SUBS:
        output = pattern.sub(replacement, output)
    return norm_text(output)


def _snapshot_saved() -> dict[str, str]:
    if not SAVE_SINK.exists():
        return {}
    return {
        path.relative_to(SAVE_SINK).as_posix(): _read(path)
        for path in sorted(SAVE_SINK.rglob("*")) if path.is_file()
    }


def _compile_cwd(case: CaseSpec, mode: str,
                 relative: pathlib.Path) -> pathlib.Path | None:
    """Make and return a marked case's compiler directory, else None for ROOT.

    Per mode, because parity compiles the same source twice and a case that
    writes would otherwise have the two runs racing over one set of names.
    """
    if not (case.path / COMPILE_CWD_MARKER).exists():
        return None
    directory = COMPILE_CWD_ROOT / mode / relative
    if directory.exists():
        shutil.rmtree(directory)
    directory.mkdir(parents=True, exist_ok=True)
    return directory


def _compile_cwd_conflict(case: CaseSpec) -> str | None:
    """The marker a `compile_cwd` case may not also carry, if it carries one."""
    if not (case.path / COMPILE_CWD_MARKER).exists():
        return None
    for marker in (heap.MARKER, fault.MARKER):
        if (case.path / marker).exists():
            return marker
    return None


def _compile_command(mode: str, source: pathlib.Path,
                     output_dir: pathlib.Path,
                     heaptrc: bool = False,
                     fault_alloc: int | None = None,
                     lto: str | None = None,
                     moved: bool = False) -> list[str]:
    compiler = find_bucle()
    command = [
        compiler, "compile", "--mode", mode, "--language", LANGUAGE,
        "--emit", "exe", "--output-dir", str(output_dir),
        "--unit-cache-dir", str(unit_cache_dir(compiler)),
    ]
    if mode == "dynamic":
        command += ["--syntax", str(GRAMMAR)]
    if heaptrc:
        command.append("--heaptrc")
    if fault_alloc is not None:
        command += ["--fault-alloc", str(fault_alloc)]
    if lto:
        command.append(f"--lto={lto}")
    command += languages_dir_args(moved)
    command.append(str(source))
    return command


def languages_dir_args(moved: bool) -> list[str]:
    """The language root a `compile_cwd` case lost with ROOT, else nothing.

    BUCHAR/1-98: the compiler's last module root is `<cwd>/languages`, and a
    build tree stages no stdlib beside its executable, so ROOT is what lets
    every case import one. A case the marker moves names that root instead;
    an unmoved case is left alone, because a `module not found` golden prints
    the search list and an explicit root would add an entry to it. Every
    corpus audit that honours the marker passes this too.
    """
    return ["--languages-dir", str(LANGUAGES_DIR)] if moved else []


def _jit_command(mode: str, source: pathlib.Path,
                 heaptrc: bool = False,
                 fault_alloc: int | None = None,
                 lto: str | None = None,
                 args: list[str] | tuple[str, ...] = (),
                 moved: bool = False) -> list[str]:
    command = [find_bucle(), "run", "--mode", mode, "--language", LANGUAGE]
    if mode == "dynamic":
        command += ["--syntax", str(GRAMMAR)]
    if heaptrc:
        command.append("--heaptrc")
    if fault_alloc is not None:
        command += ["--fault-alloc", str(fault_alloc)]
    if lto:
        command.append(f"--lto={lto}")
    command += languages_dir_args(moved)
    command.append(str(source))
    # BUCLE/CMDLN-ARGS-1: the program's own arguments follow `--`.
    if args:
        command += ["--", *args]
    return command


def _probe_heap(case: CaseSpec, mode: str, source: pathlib.Path,
                relative: pathlib.Path, execution: str,
                stdin_text: str | None) -> heap.HeapResult:
    args = program_args(case.path)
    if execution == "jit":
        return heap.probe(_jit_command(mode, source, heaptrc=True, args=args),
                          stdin_text=stdin_text, timeout=JIT_TIMEOUT)
    probe_dir = TMP_ROOT / "heaptrc" / mode / relative
    if probe_dir.exists():
        shutil.rmtree(probe_dir)
    probe_dir.mkdir(parents=True, exist_ok=True)
    fixtures = case.path / FIXTURES_DIR
    if fixtures.is_dir():
        shutil.copytree(fixtures, probe_dir / FIXTURES_DIR)
    # BUCHAR/1-18B: the probe needs the same relative write container the
    # ordinary run gets. Without it every I/O case with expect_heap_balance
    # passed VACUOUSLY: fopen does not create directories, so each open failed,
    # the program did no I/O at all, and the probe - which observes the exit code
    # and the report, never the output - saw a clean run of a program that had
    # done nothing. A case only noticed once one indexed a collection it expected
    # a load to have resized.
    (probe_dir / "out" / "test").mkdir(parents=True, exist_ok=True)
    return heap.probe(
        [str(probe_dir / "main.exe"), *args],
        compile_command=_compile_command(mode, source, probe_dir, heaptrc=True),
        cwd=probe_dir, stdin_text=stdin_text, timeout=EXE_TIMEOUT,
    )


def _sweep_alloc_faults(case: CaseSpec, mode: str, source: pathlib.Path,
                        relative: pathlib.Path,
                        execution: str) -> fault.FaultResult:
    """Fail each of the program's allocations in turn (BUCLE/HARN-7).

    BUCLE/RUNTIME-8 runs it under the JIT too; see the shared adapter in
    behavior.py for why the exe-only refusal HARN-7 wrote is gone. A JIT run
    needs no separate compile - `bucle run --fault-alloc N` does both - and no
    probe directory, because nothing is emitted; a case with fixtures reads them
    relative to the source, exactly as its ordinary JIT run does.
    """
    args = program_args(case.path)
    if execution == "jit":
        def build(index: int):
            return (None,
                    _jit_command(mode, source, heaptrc=True, fault_alloc=index,
                                 args=args),
                    None, {fault.SELECTOR_ENV: str(index)})
        return fault.sweep(build)

    fixtures = case.path / FIXTURES_DIR
    probe_root = TMP_ROOT / "faultalloc" / mode / relative
    compile_dir = probe_root / "build"

    def build(index: int):
        run_dir = probe_root / f"n{index}"
        if index == 0:
            if probe_root.exists():
                shutil.rmtree(probe_root)
            compile_dir.mkdir(parents=True, exist_ok=True)
        run_dir.mkdir(parents=True, exist_ok=True)
        if fixtures.is_dir():
            shutil.copytree(fixtures, run_dir / FIXTURES_DIR)
        # Give every injection point fresh runtime state while reusing the one
        # executable. The same write container the ordinary run and heap probe
        # get is required; see _probe_heap for what its absence did.
        (run_dir / "out" / "test").mkdir(parents=True, exist_ok=True)
        return (
            (_compile_command(mode, source, compile_dir, heaptrc=True,
                              fault_alloc=0) if index == 0 else None),
            [str(compile_dir / "main.exe"), *args],
            run_dir,
            {fault.SELECTOR_ENV: str(index)},
        )

    return fault.sweep(build)


def _run_mode(case: CaseSpec, mode: str, deep: bool = False,
              execution: str = "exe", lto: str | None = None) -> ModeResult:
    source = case.path / "main.bu"
    relative = case.path.relative_to(CASES_ROOT)
    output_dir = TMP_ROOT / mode / relative
    compile_phase = f"{mode} compilation"
    timings: dict[str, float] = {}
    operations = {compile_phase: 1}

    started = time.perf_counter()
    if output_dir.exists():
        shutil.rmtree(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    if case.exclusive and SAVE_SINK.exists():
        shutil.rmtree(SAVE_SINK)
    compile_cwd = _compile_cwd(case, mode, relative)
    compile_result = run_process(_compile_command(mode, source, output_dir,
                                                  lto=lto,
                                                  moved=compile_cwd is not None),
                                 cwd=compile_cwd or ROOT)
    compile_log = _normalize_compile_log(compile_result.stdout + compile_result.stderr)
    timings[compile_phase] = time.perf_counter() - started
    # --lto rejects --heaptrc and --fault-alloc (DG-RT14-C), so under an LTO lane
    # neither marker lane runs; run_case says so in the details.
    lanes = lto is None
    result = ModeResult(
        mode=mode,
        compile_rc=compile_result.returncode,
        compile_log=compile_log,
        emitted_log=_extract_compile_log(compile_log),
        saved=_snapshot_saved() if case.exclusive else {},
        heap_balance=heap.HeapResult(requested=lanes and heap.requested(case.path)),
        alloc_fault=fault.FaultResult(requested=lanes and fault.requested(case.path)),
        timings=timings,
        operations=operations,
    )
    if deep and compile_result.returncode == 0:
        deep_phase = f"{mode} deep artifacts"
        deep_result = collect_deep(
            LANGUAGE, GRAMMAR, source, output_dir / "deep", mode,
            cwd=compile_cwd,
        )
        result.timings[deep_phase] = deep_result.seconds
        result.operations[deep_phase] = 1
        if deep_result.returncode != 0:
            result.compile_rc = deep_result.returncode
            result.compile_log = deep_result.diagnostics
        else:
            result.deep_artifacts = deep_result.artifacts
    if compile_result.returncode != 0 or (case.path / "compile_only").exists():
        return result

    fixtures = case.path / FIXTURES_DIR
    if fixtures.is_dir():
        shutil.copytree(fixtures, output_dir / FIXTURES_DIR)

    stdin_path = case.path / "stdin.txt"
    stdin_text = stdin_path.read_text(encoding="utf-8") if stdin_path.exists() else None
    args = program_args(case.path)
    run_phase = "program execution"
    run_started = time.perf_counter()
    result.operations[run_phase] = 1

    # BUCHAR/1-18A: one relative container for whatever a program WRITES.
    #
    # 1-18Z put the emitted executable in its own per-case directory and left the
    # JIT running from the repository root, which is right for reading fixtures
    # and wrong for writing: a case that creates a file would drop it beside the
    # sources under --execution jit. Creating `out/test` in whichever directory
    # the program is about to run from lets a case name `out/test/<case>.bin`
    # once and have it mean an isolated, git-ignored place in BOTH modes -
    # per-case under exe, and the repository's own `out/` under jit.
    #
    # fopen does not create directories, so this has to exist before the program
    # starts; the language deliberately offers no mkdir.
    # BUCLE/HARN-13: under the JIT one process compiles AND runs, so a marked
    # case moves both - which is the containment the marker asked for, and the
    # `out/test` container below is created wherever that lands.
    run_cwd = ((compile_cwd or ROOT) if execution == "jit" else output_dir)
    (run_cwd / "out" / "test").mkdir(parents=True, exist_ok=True)

    try:
        if execution == "jit":
            before = {path.relative_to(output_dir).as_posix()
                      for path in output_dir.rglob("*") if path.is_file()}
            run_result = run_process(_jit_command(mode, source, lto=lto, args=args,
                                                  moved=compile_cwd is not None),
                                     cwd=run_cwd, stdin_text=stdin_text,
                                     timeout=JIT_TIMEOUT)
            after = {path.relative_to(output_dir).as_posix()
                     for path in output_dir.rglob("*") if path.is_file()}
            result.execution_artifacts_changed = before != after
            stdout = run_result.stdout
            # BUCHAR/1-98: `bucle run` repeats what the compile printed ahead of
            # the program's own output, but on the streams the compile used: a
            # `@log` or `@dimcheck` line is stdout, a compiler warning stderr.
            # Counting the whole emitted log dropped one real output line per
            # warning, so only the compile's stdout, less its chrome, is cut.
            compile_lines = len(_extract_compile_log(
                _normalize_compile_log(compile_result.stdout)).rstrip().splitlines())
            if compile_lines:
                stdout = "".join(stdout.splitlines(keepends=True)[compile_lines:])
        else:
            executable = output_dir / "main.exe"
            if not executable.exists():
                result.runtime_rc = -1
                result.program_output = f"exe not found: {executable}\n"
                if result.heap_balance.requested:
                    result.heap_balance = heap.not_probed(
                        timed_out=False,
                        runtime_rc=result.runtime_rc,
                        output=result.program_output,
                        timeout=EXE_TIMEOUT)
                return result
            run_result = run_process([str(executable), *args], cwd=output_dir,
                                     stdin_text=stdin_text,
                                     timeout=EXE_TIMEOUT)
            stdout = run_result.stdout
        result.runtime_rc = run_result.returncode
        if run_result.returncode == 0:
            result.program_output = norm_text(stdout)
        else:
            result.program_output = norm_text(stdout + run_result.stderr)
    except subprocess.TimeoutExpired:
        result.timed_out = True
    finally:
        result.timings[run_phase] = time.perf_counter() - run_started

    # The balance probe is a second build and a second execution, so it runs
    # only for a case that asked for it and only once that case has already
    # reached a normal exit; anything else has no report to observe. That
    # `else` used to leave the marker's untouched result to speak for itself,
    # which said nothing at all - see heap.not_probed.
    if result.heap_balance.requested:
        if result.runtime_rc == 0:
            result.heap_balance = _probe_heap(case, mode, source, relative,
                                              execution, stdin_text)
            result.timings[heap.PHASE] = result.heap_balance.seconds
            result.operations[heap.PHASE] = 1
        else:
            result.heap_balance = heap.not_probed(
                timed_out=result.timed_out, runtime_rc=result.runtime_rc,
                output=result.program_output,
                timeout=JIT_TIMEOUT if execution == "jit" else EXE_TIMEOUT)

    # The sweep is one instrumented compile and one run per allocation, so it
    # runs only for a case that asked for it and only once that case has reached
    # a normal exit - a program that already fails has no baseline to perturb.
    if result.alloc_fault.requested and result.runtime_rc == 0:
        result.alloc_fault = _sweep_alloc_faults(case, mode, source, relative,
                                                 execution)
        result.timings[fault.PHASE] = result.alloc_fault.seconds
        result.operations[fault.PHASE] = result.alloc_fault.allocations + 1
    return result


def discover_cases(exact_cases: list[str], filters: list[str]) -> list[CaseSpec]:
    discovered = []
    exact = set(exact_cases)
    for source in CASES_ROOT.rglob("main.bu"):
        if any(parent.name.startswith("_") for parent in source.parents):
            continue
        case_dir = source.parent
        if (case_dir / "harness.skip").exists():
            continue
        relative = case_dir.relative_to(CASES_ROOT).as_posix()
        if exact and case_dir.name not in exact and relative not in exact:
            continue
        if filters and not any(value in relative for value in filters):
            continue
        source_text = source.read_text(encoding="utf-8")
        exclusive = ("local/tmp/buchar_save_sink" in source_text
                     or (case_dir / EXPECTED_SAVED_DIR).is_dir()
                     or (case_dir / RUN_SERIAL_MARKER).exists())
        discovered.append(CaseSpec(
            LANGUAGE, SUITE, case_dir.name, case_dir,
            exclusive=exclusive,
            exe_only=(case_dir / EXE_ONLY_MARKER).exists(),
        ))
    return sorted(discovered, key=lambda case: case.path.as_posix())


def _compare_golden(case: CaseSpec, filename: str, actual: str,
                    label: str, details: list[str]) -> bool:
    path = case.path / filename
    if not path.exists():
        details.append(f"[SKIP] no {filename} for {label}")
        return True
    expected = _read(path)
    if filename in (EXPECTED_ERROR, EXPECTED_RUNTIME_ERROR):
        expected = _normalize_case_root(expected)
    if actual == expected:
        return True
    details += [f"{label} differs from {filename}",
                f"expected: {expected!r}", f"got:      {actual!r}"]
    return False


def _expected_saved(case: CaseSpec) -> dict[str, str] | None:
    directory = case.path / EXPECTED_SAVED_DIR
    if not directory.is_dir():
        return None
    return {
        path.relative_to(directory).as_posix(): _read(path)
        for path in sorted(directory.rglob("*")) if path.is_file()
    }


def _validate_mode(case: CaseSpec, result: ModeResult,
                   details: list[str], deep: bool = False) -> bool:
    expect_compile_error = ((case.path / "expect_error").exists()
                            or (case.path / EXPECTED_ERROR).exists())
    expect_runtime_error = (case.path / "expect_runtime_error").exists()
    compile_only = (case.path / "compile_only").exists()
    label = result.mode

    if expect_compile_error:
        if result.compile_rc == 0:
            details.append(f"{label} unexpectedly compiled")
            return False
        # BUCLE/HARN-10: a marker on a case that never produces a program
        # is inert. This arm returns before the marker lanes below run, so
        # `expect_heap_balance` and `expect_alloc_fault` sat here unchecked -
        # the same vacuous pass, arrived at by placement rather than by a
        # program that allocates nothing. Each lane's own "was not observed"
        # is exactly the right complaint, so ask it here too.
        return (_compare_golden(case, EXPECTED_ERROR, result.compile_log,
                                f"{label} compiler diagnostics", details)
                and heap.validate(result.heap_balance, label, details)
                and fault.validate(result.alloc_fault, label,
                                   case.path / fault.GOLDEN, details))

    if result.compile_rc != 0:
        details.append(f"{label} compilation failed: {result.compile_log.strip()}")
        return False
    if result.execution_artifacts_changed:
        details.append(f"{label} JIT execution changed compile artifacts")
        return False

    ok = True
    if (case.path / EXPECTED_COMPILE_LOG).exists():
        ok &= _compare_golden(case, EXPECTED_COMPILE_LOG, result.emitted_log,
                              f"{label} compile log", details)
    expected_saved = _expected_saved(case)
    if expected_saved is not None and result.saved != expected_saved:
        details.append(f"{label} saved files differ from {EXPECTED_SAVED_DIR}")
        ok = False
    if deep:
        for artifact, filename in DEEP_GOLDENS.items():
            ok = _compare_golden(case, filename,
                                 result.deep_artifacts.get(artifact, ""),
                                 f"{label} {artifact}", details) and ok
    ok = heap.validate(result.heap_balance, label, details) and ok
    ok = fault.validate(result.alloc_fault, label,
                        case.path / fault.GOLDEN, details) and ok
    if compile_only:
        return ok
    if expect_runtime_error:
        if result.runtime_rc in (None, 0):
            details.append(f"{label} expected a nonzero runtime exit")
            return False
        return (_compare_golden(case, EXPECTED_RUNTIME_ERROR,
                                result.program_output,
                                f"{label} runtime diagnostics", details) and ok)
    if result.timed_out:
        return ok
    if result.runtime_rc != 0:
        details.append(f"{label} execution failed: {result.program_output.strip()}")
        return False
    return (_compare_golden(case, EXPECTED_STDOUT, result.program_output,
                            f"{label} stdout", details) and ok)


def _validate_parity(case: CaseSpec, results: dict[str, ModeResult],
                     details: list[str], deep: bool = False) -> bool:
    if set(results) != {"hardcoded", "dynamic"}:
        return True
    hardcoded = results["hardcoded"]
    dynamic = results["dynamic"]
    expect_compile_error = ((case.path / "expect_error").exists()
                            or (case.path / EXPECTED_ERROR).exists())
    expect_runtime_error = (case.path / "expect_runtime_error").exists()
    compile_only = (case.path / "compile_only").exists()

    if hardcoded.compile_rc != dynamic.compile_rc:
        details.append("hardcoded and dynamic compiler exit codes differ")
        return False
    if expect_compile_error:
        if hardcoded.compile_log != dynamic.compile_log:
            details.append("hardcoded and dynamic compiler diagnostics differ")
            return False
        return True
    if (case.path / EXPECTED_COMPILE_LOG).exists() and hardcoded.emitted_log != dynamic.emitted_log:
        details.append("hardcoded and dynamic compile logs differ")
        return False
    if _expected_saved(case) is not None and hardcoded.saved != dynamic.saved:
        details.append("hardcoded and dynamic saved files differ")
        return False
    if deep and hardcoded.deep_artifacts != dynamic.deep_artifacts:
        details.append("hardcoded and dynamic deep artifacts differ")
        return False
    if compile_only:
        return True
    if hardcoded.timed_out != dynamic.timed_out:
        details.append("only one compilation mode timed out")
        return False
    if hardcoded.timed_out:
        return True
    if hardcoded.runtime_rc != dynamic.runtime_rc:
        details.append("hardcoded and dynamic runtime exit codes differ")
        return False
    if hardcoded.program_output != dynamic.program_output:
        channel = "runtime diagnostics" if expect_runtime_error else "stdout"
        details.append(f"hardcoded and dynamic {channel} differ")
        return False
    return True


def run_case(case_run: CaseRun) -> CaseResult:
    # BUCLE/HARN-13. The heap and allocation-fault lanes compile again through
    # heap.probe and fault.sweep, which are language-neutral and compile from
    # ROOT; fault.sweep reaches its directories through a fixed four-tuple that
    # every language adapter builds, so giving those two lanes a compiler
    # directory is not a change to this file. A marker that held in three lanes
    # of four would be discovered by exactly the symptom it exists to prevent,
    # so the combination is refused instead - and the refusal names what to
    # implement on the day a case needs both.
    conflict = _compile_cwd_conflict(case_run.case)
    if conflict:
        return CaseResult(
            case_run.case, False,
            f" ({COMPILE_CWD_MARKER}; {conflict})",
            [f"'{COMPILE_CWD_MARKER}' cannot be combined with '{conflict}': "
             f"that lane compiles from the repository root, so the case's "
             f"compile-time writes would escape the marker's directory"],
        )

    if case_run.execution == "jit" and case_run.case.exe_only:
        return CaseResult(
            case_run.case,
            False,
            " (jit; exe-only)",
            ["case requires an emitted executable and was not run"],
            skipped=True,
        )

    started = time.perf_counter()
    mode_results = {mode: _run_mode(case_run.case, mode, case_run.deep,
                                    case_run.execution, case_run.lto)
                    for mode in case_run.modes}
    details: list[str] = []
    if case_run.lto and (heap.requested(case_run.case.path)
                         or fault.requested(case_run.case.path)):
        details.append(f"[SKIP] --lto={case_run.lto}: the heap-balance and "
                       f"allocation-fault lanes do not run, because --lto "
                       f"rejects --heaptrc and --fault-alloc")
    passed = all(_validate_mode(case_run.case, result, details, case_run.deep)
                 for result in mode_results.values())
    passed = _validate_parity(case_run.case, mode_results, details,
                              case_run.deep) and passed

    timings: dict[str, float] = {}
    operations: dict[str, int] = {}
    for result in mode_results.values():
        for phase, seconds in result.timings.items():
            timings[phase] = timings.get(phase, 0.0) + seconds
        for phase, count in result.operations.items():
            operations[phase] = operations.get(phase, 0) + count
    measured = sum(timings.values())
    timings["results and golden comparison"] = max(
        0.0, time.perf_counter() - started - measured
    )
    operations["results and golden comparison"] = 1

    markers = []
    if (case_run.case.path / "compile_only").exists():
        markers.append("compile-only")
    elif ((case_run.case.path / "expect_error").exists()
          or (case_run.case.path / EXPECTED_ERROR).exists()):
        markers.append("expected-error")
    elif (case_run.case.path / "expect_runtime_error").exists():
        markers.append("expected-runtime-error")
    if heap.requested(case_run.case.path):
        markers.append("heap-balance")
    if fault.requested(case_run.case.path):
        markers.append("alloc-fault")
    if case_run.case.exe_only:
        markers.append("exe-only")
    mode_label = ",".join(case_run.modes)
    suffix = f" ({'; '.join([mode_label, case_run.execution, *markers])})"
    return CaseResult(case_run.case, passed, suffix, details, timings, operations)


class BucharAdapter:
    cases_root = CASES_ROOT

    @staticmethod
    def discover_cases(exact_cases: list[str], filters: list[str]) -> list[CaseSpec]:
        return discover_cases(exact_cases, filters)

    @staticmethod
    def run_case(case_run: CaseRun) -> CaseResult:
        return run_case(case_run)

    @staticmethod
    def update_case(case_run: CaseRun, write_missing: bool,
                    force: bool) -> CaseResult:
        return update_case(case_run, write_missing, force)


def _write_golden(path: pathlib.Path, content: str, write_missing: bool,
                  force: bool, details: list[str]) -> None:
    if path.exists() and not force:
        details.append(f"kept {path.name} (use --force to overwrite)")
        return
    if not path.exists() and not (write_missing or force):
        details.append(f"skipped missing {path.name}")
        return
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8")
    details.append(f"wrote {path.name}")


def update_case(case_run: CaseRun, write_missing: bool,
                force: bool) -> CaseResult:
    started = time.perf_counter()
    results = {mode: _run_mode(case_run.case, mode, case_run.deep,
                               case_run.execution)
               for mode in case_run.modes}
    case = case_run.case
    details: list[str] = []
    expect_compile_error = ((case.path / "expect_error").exists()
                            or (case.path / EXPECTED_ERROR).exists())
    expect_runtime_error = (case.path / "expect_runtime_error").exists()
    compile_only = (case.path / "compile_only").exists()
    if expect_compile_error:
        passed = all(result.compile_rc != 0 for result in results.values())
    else:
        passed = all(result.compile_rc == 0 for result in results.values())
        if passed and not compile_only and expect_runtime_error:
            passed = all(result.runtime_rc not in (None, 0)
                         for result in results.values())
        elif passed and not compile_only:
            passed = all(result.timed_out or result.runtime_rc == 0
                         for result in results.values())
    if not passed:
        details.append("compile/runtime outcome does not match the case markers")
    if not expect_compile_error:
        for result in results.values():
            passed = heap.validate(result.heap_balance, result.mode,
                                   details) and passed
            # Gate on the sweep's properties but not on the golden itself:
            # rewriting the record is the whole point of an update, while a
            # leaking or vacuous sweep must never be recorded as expected.
            passed = fault.validate(result.alloc_fault, result.mode,
                                    case.path / "does-not-exist",
                                    details) and passed
    passed = _validate_parity(case, results, details, case_run.deep) and passed

    if passed:
        hardcoded = results["hardcoded"]
        if expect_compile_error:
            _write_golden(case.path / EXPECTED_ERROR, hardcoded.compile_log,
                          write_missing, force, details)
        elif expect_runtime_error:
            _write_golden(case.path / EXPECTED_RUNTIME_ERROR,
                          hardcoded.program_output, write_missing, force, details)
        else:
            if hardcoded.emitted_log or (case.path / EXPECTED_COMPILE_LOG).exists():
                _write_golden(case.path / EXPECTED_COMPILE_LOG,
                              hardcoded.emitted_log, write_missing, force, details)
            if hardcoded.saved or (case.path / EXPECTED_SAVED_DIR).is_dir():
                for relative, content in hardcoded.saved.items():
                    _write_golden(case.path / EXPECTED_SAVED_DIR / relative,
                                  content, write_missing, force, details)
            if not compile_only and not hardcoded.timed_out:
                _write_golden(case.path / EXPECTED_STDOUT,
                              hardcoded.program_output, write_missing, force, details)
            if case_run.deep:
                for artifact, filename in DEEP_GOLDENS.items():
                    _write_golden(case.path / filename,
                                  hardcoded.deep_artifacts.get(artifact, ""),
                                  write_missing, force, details)
            if hardcoded.alloc_fault.observed:
                _write_golden(case.path / fault.GOLDEN,
                              hardcoded.alloc_fault.report(),
                              write_missing, force, details)

    timings: dict[str, float] = {}
    operations: dict[str, int] = {}
    for result in results.values():
        for phase, seconds in result.timings.items():
            timings[phase] = timings.get(phase, 0.0) + seconds
        for phase, count in result.operations.items():
            operations[phase] = operations.get(phase, 0) + count
    measured = sum(timings.values())
    timings["results and golden comparison"] = max(
        0.0, time.perf_counter() - started - measured
    )
    operations["results and golden comparison"] = 1
    return CaseResult(case, passed, " (golden update; parity)", details,
                      timings, operations)


ADAPTER = BucharAdapter()
