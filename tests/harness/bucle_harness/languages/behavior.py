# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Reusable BUCHAR-style behavioral compile adapter."""

from dataclasses import dataclass, field
import pathlib
import shutil
import subprocess
import time

from .. import fault, heap
from ..model import CaseResult, CaseRun, CaseSpec
from ..deep import GOLDENS as DEEP_GOLDENS, collect as collect_deep
from ..process import (LANGUAGES_DIR, ROOT, find_bucle, norm_text, program_args,
                       run_process, strip_bucle_banner, unit_cache_dir)


@dataclass(frozen=True)
class BehaviorConfig:
    language: str
    extension: str
    cases_root: pathlib.Path
    grammar: pathlib.Path
    timeout: int = 5
    # BUCLE/JIT-HEAP-PARALLEL. The two execution lanes do not time the same
    # work. `--emit exe` compiles in a separate, entirely untimed process and
    # `timeout` then bounds `main.exe` alone; `bucle run` compiles, generates
    # code and executes in ONE process, so one number has to cover all three.
    # Under `--jobs auto` the difference is what a JIT case actually hits, and
    # in a heap-marked case it surfaced as a probe reported unobserved rather
    # than as the timeout it was. Sized like fault.RUN_TIMEOUT: the exe lane
    # bounds its compile not at all, so any finite JIT budget is the stricter
    # of the two, and this one is reached only by a genuine hang.
    jit_timeout: int = 30


@dataclass
class ModeResult:
    mode: str
    compile_rc: int
    compile_output: str
    runtime_rc: int | None = None
    program_output: str = ""
    timed_out: bool = False
    execution_artifacts_changed: bool = False
    heap_balance: heap.HeapResult = field(default_factory=heap.HeapResult)
    alloc_fault: fault.FaultResult = field(default_factory=fault.FaultResult)
    timings: dict[str, float] = field(default_factory=dict)
    operations: dict[str, int] = field(default_factory=dict)
    deep_artifacts: dict[str, str] = field(default_factory=dict)


class BehaviorAdapter:
    def __init__(self, config: BehaviorConfig):
        self.config = config
        self.tmp_root = (ROOT / "local" / "tmp" / "unified_harness"
                         / config.language / "compile")

    @property
    def cases_root(self) -> pathlib.Path:
        return self.config.cases_root

    def discover_cases(self, exact_cases: list[str],
                       filters: list[str]) -> list[CaseSpec]:
        discovered = []
        exact = set(exact_cases)
        main_name = f"main.{self.config.extension}"
        for source in self.config.cases_root.rglob(main_name):
            if any(parent.name.startswith("_") for parent in source.parents):
                continue
            case_dir = source.parent
            if (case_dir / "harness.skip").exists():
                continue
            relative = case_dir.relative_to(self.config.cases_root).as_posix()
            if exact and case_dir.name not in exact and relative not in exact:
                continue
            if filters and not any(value in relative for value in filters):
                continue
            discovered.append(CaseSpec(self.config.language, "compile",
                                       case_dir.name, case_dir))
        return sorted(discovered, key=lambda case: case.path.as_posix())

    def _compile_command(self, mode: str, source: pathlib.Path,
                         output_dir: pathlib.Path,
                         heaptrc: bool = False,
                         fault_alloc: int | None = None,
                         lto: str | None = None) -> list[str]:
        compiler = find_bucle()
        command = [
            compiler, "compile", "--mode", mode,
            "--language", self.config.language,
            "--emit", "exe", "--output-dir", str(output_dir),
            "--unit-cache-dir", str(unit_cache_dir(compiler)),
            "--languages-dir", str(LANGUAGES_DIR),
        ]
        if mode == "dynamic":
            command += ["--syntax", str(self.config.grammar)]
        if heaptrc:
            command.append("--heaptrc")
        if fault_alloc is not None:
            command += ["--fault-alloc", str(fault_alloc)]
        if lto:
            command.append(f"--lto={lto}")
        command.append(str(source))
        return command

    def _jit_command(self, mode: str, source: pathlib.Path,
                     heaptrc: bool = False,
                     fault_alloc: int | None = None,
                     lto: str | None = None,
                     args: list[str] | tuple[str, ...] = ()) -> list[str]:
        command = [
            find_bucle(), "run", "--mode", mode,
            "--language", self.config.language,
            "--languages-dir", str(LANGUAGES_DIR),
        ]
        if mode == "dynamic":
            command += ["--syntax", str(self.config.grammar)]
        if heaptrc:
            command.append("--heaptrc")
        if fault_alloc is not None:
            command += ["--fault-alloc", str(fault_alloc)]
        if lto:
            command.append(f"--lto={lto}")
        command.append(str(source))
        # BUCLE/CMDLN-ARGS-1: the program's own arguments follow `--`.
        if args:
            command += ["--", *args]
        return command

    def _probe_heap(self, mode: str, source: pathlib.Path,
                    relative: pathlib.Path, execution: str,
                    stdin_text: str | None,
                    args: list[str] | tuple[str, ...] = ()) -> heap.HeapResult:
        if execution == "jit":
            return heap.probe(self._jit_command(mode, source, heaptrc=True,
                                                args=args),
                              stdin_text=stdin_text,
                              timeout=self.config.jit_timeout)
        probe_dir = self.tmp_root / "heaptrc" / mode / relative
        if probe_dir.exists():
            shutil.rmtree(probe_dir)
        probe_dir.mkdir(parents=True, exist_ok=True)
        return heap.probe(
            [str(probe_dir / "main.exe"), *args],
            compile_command=self._compile_command(mode, source, probe_dir,
                                                  heaptrc=True),
            stdin_text=stdin_text, timeout=self.config.timeout,
        )

    def _sweep_alloc_faults(self, mode: str, source: pathlib.Path,
                            relative: pathlib.Path,
                            execution: str,
                            args: list[str] | tuple[str, ...] = ()) -> fault.FaultResult:
        """Fail each of the program's allocations in turn (BUCLE/HARN-7).

        BUCLE/RUNTIME-8 runs it under the JIT too. HARN-7 refused to, believing
        an access violation inside the JIT did not reach this process as a
        nonzero status; HARN-9 measured that and found the opposite - the JIT
        returns 0xC0000005 at every injection point the exe does - and corrected
        docs/cli/run.md while leaving the refusal in place. What that refusal
        cost was not coverage but honesty: a marked case scored FAIL under
        --execution jit with no defect behind it, and a FAIL no fix can clear is
        the one thing a suite must never report.

        The property is the same in both modes, so one golden serves both: an
        allocation failure is reported, never suffered, whichever way the
        program was executed.
        """
        if execution == "jit":
            def build(index: int):
                return (None,
                        self._jit_command(mode, source, heaptrc=True,
                                          fault_alloc=index, args=args),
                        None, {fault.SELECTOR_ENV: str(index)})
            return fault.sweep(build)

        probe_root = self.tmp_root / "faultalloc" / mode / relative
        compile_dir = probe_root / "build"

        def build(index: int):
            run_dir = probe_root / f"n{index}"
            if index == 0:
                if probe_root.exists():
                    shutil.rmtree(probe_root)
                compile_dir.mkdir(parents=True, exist_ok=True)
            run_dir.mkdir(parents=True, exist_ok=True)
            return (
                (self._compile_command(mode, source, compile_dir, heaptrc=True,
                                       fault_alloc=0) if index == 0 else None),
                [str(compile_dir / "main.exe"), *args],
                run_dir,
                {fault.SELECTOR_ENV: str(index)},
            )

        return fault.sweep(build)

    def _run_mode(self, case: CaseSpec, mode: str, deep: bool = False,
                  execution: str = "exe", lto: str | None = None) -> ModeResult:
        source = case.path / f"main.{self.config.extension}"
        relative = case.path.relative_to(self.config.cases_root)
        output_dir = self.tmp_root / mode / relative
        compile_phase = f"{mode} compilation"
        started = time.perf_counter()
        if output_dir.exists():
            shutil.rmtree(output_dir)
        output_dir.mkdir(parents=True, exist_ok=True)
        compile_result = run_process(self._compile_command(mode, source, output_dir,
                                                           lto=lto))
        # --lto rejects --heaptrc and --fault-alloc (DG-RT14-C), so under an LTO
        # lane neither marker lane runs; run_case says so in the details.
        lanes = lto is None
        result = ModeResult(
            mode,
            compile_result.returncode,
            norm_text(compile_result.stdout + compile_result.stderr),
            heap_balance=heap.HeapResult(
                requested=lanes and heap.requested(case.path)),
            alloc_fault=fault.FaultResult(
                requested=lanes and fault.requested(case.path)),
            timings={compile_phase: time.perf_counter() - started},
            operations={compile_phase: 1},
        )
        if deep and compile_result.returncode == 0:
            deep_phase = f"{mode} deep artifacts"
            deep_result = collect_deep(
                self.config.language, self.config.grammar, source,
                output_dir / "deep", mode,
            )
            result.timings[deep_phase] = deep_result.seconds
            result.operations[deep_phase] = 1
            if deep_result.returncode != 0:
                result.compile_rc = deep_result.returncode
                result.compile_output = deep_result.diagnostics
            else:
                result.deep_artifacts = deep_result.artifacts
        if compile_result.returncode != 0 or (case.path / "compile_only").exists():
            return result

        stdin_path = case.path / "stdin.txt"
        stdin_text = stdin_path.read_text(encoding="utf-8") if stdin_path.exists() else None
        args = program_args(case.path)
        run_started = time.perf_counter()
        result.operations["program execution"] = 1
        try:
            if execution == "jit":
                before = {path.relative_to(output_dir).as_posix()
                          for path in output_dir.rglob("*") if path.is_file()}
                run_result = run_process(
                    self._jit_command(mode, source, lto=lto, args=args),
                    stdin_text=stdin_text,
                    timeout=self.config.jit_timeout,
                )
                after = {path.relative_to(output_dir).as_posix()
                         for path in output_dir.rglob("*") if path.is_file()}
                result.execution_artifacts_changed = before != after
                stdout = strip_bucle_banner(run_result.stdout)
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
                            timeout=self.config.timeout)
                    return result
                run_result = run_process([str(executable), *args],
                                         stdin_text=stdin_text,
                                         timeout=self.config.timeout)
                stdout = run_result.stdout
            result.runtime_rc = run_result.returncode
            result.program_output = norm_text(
                stdout if run_result.returncode == 0
                else stdout + run_result.stderr
            )
        except subprocess.TimeoutExpired:
            result.timed_out = True
        finally:
            result.timings["program execution"] = time.perf_counter() - run_started

        # The balance probe is a second build and a second execution, so it runs
        # only for a case that asked for it and only once that case has already
        # reached a normal exit; anything else has no report to observe. That
        # `else` used to leave the marker's untouched result to speak for
        # itself, which said nothing at all - see heap.not_probed.
        if result.heap_balance.requested:
            if result.runtime_rc == 0:
                result.heap_balance = self._probe_heap(mode, source, relative,
                                                       execution, stdin_text,
                                                       args)
                result.timings[heap.PHASE] = result.heap_balance.seconds
                result.operations[heap.PHASE] = 1
            else:
                result.heap_balance = heap.not_probed(
                    timed_out=result.timed_out, runtime_rc=result.runtime_rc,
                    output=result.program_output,
                    timeout=(self.config.jit_timeout if execution == "jit"
                             else self.config.timeout))

        # The sweep is one instrumented compile and one run per allocation, so
        # it runs only for a case that asked for it and only once that case has
        # reached a normal exit - a program that already fails has no baseline
        # to perturb.
        if result.alloc_fault.requested and result.runtime_rc == 0:
            result.alloc_fault = self._sweep_alloc_faults(mode, source,
                                                          relative, execution,
                                                          args)
            result.timings[fault.PHASE] = result.alloc_fault.seconds
            result.operations[fault.PHASE] = result.alloc_fault.allocations + 1
        return result

    @staticmethod
    def _read(path: pathlib.Path) -> str:
        return norm_text(path.read_text(encoding="utf-8"))

    def _compare_golden(self, case: CaseSpec, filename: str, actual: str,
                        label: str, details: list[str]) -> bool:
        path = case.path / filename
        if not path.exists():
            details.append(f"[SKIP] no {filename} for {label}")
            return True
        expected = self._read(path)
        if actual == expected:
            return True
        details += [f"{label} differs from {filename}",
                    f"expected: {expected!r}", f"got:      {actual!r}"]
        return False

    def _validate_mode(self, case: CaseSpec, result: ModeResult,
                       details: list[str], deep: bool = False) -> bool:
        expect_compile_error = ((case.path / "expect_error").exists()
                                or (case.path / "expected.error.txt").exists())
        expect_runtime_error = (case.path / "expect_runtime_error").exists()
        if expect_compile_error:
            if result.compile_rc == 0:
                details.append(f"{result.mode} unexpectedly compiled")
                return False
        # BUCLE/HARN-10: a marker on a case that never produces a program
        # is inert. This arm returns before the marker lanes below run, so
        # `expect_heap_balance` and `expect_alloc_fault` sat here unchecked -
        # the same vacuous pass, arrived at by placement rather than by a
        # program that allocates nothing. Each lane's own "was not observed"
        # is exactly the right complaint, so ask it here too.
            return (self._compare_golden(
                        case, "expected.error.txt", result.compile_output,
                        f"{result.mode} compiler diagnostics", details)
                    and heap.validate(result.heap_balance, result.mode, details)
                    and fault.validate(result.alloc_fault, result.mode,
                                       case.path / fault.GOLDEN, details))
        if result.compile_rc != 0:
            details.append(f"{result.mode} compilation failed: "
                           f"{result.compile_output.strip()}")
            return False
        if result.execution_artifacts_changed:
            details.append(f"{result.mode} JIT execution changed compile artifacts")
            return False
        ok = True
        if deep:
            for artifact, filename in DEEP_GOLDENS.items():
                ok = self._compare_golden(
                    case, filename, result.deep_artifacts.get(artifact, ""),
                    f"{result.mode} {artifact}", details,
                ) and ok
        ok = heap.validate(result.heap_balance, result.mode, details) and ok
        ok = fault.validate(result.alloc_fault, result.mode,
                            case.path / fault.GOLDEN, details) and ok
        if (case.path / "compile_only").exists():
            return ok
        if expect_runtime_error:
            if result.runtime_rc in (None, 0):
                details.append(f"{result.mode} expected a nonzero runtime exit")
                return False
            return (self._compare_golden(case, "expected.runtime_error.txt",
                                         result.program_output,
                                         f"{result.mode} runtime diagnostics", details)
                    and ok)
        if result.timed_out:
            return ok
        if result.runtime_rc != 0:
            details.append(f"{result.mode} execution failed: "
                           f"{result.program_output.strip()}")
            return False
        return (self._compare_golden(case, "expected.stdout.txt",
                                     result.program_output,
                                     f"{result.mode} stdout", details)
                and ok)

    @staticmethod
    def _validate_parity(case: CaseSpec, results: dict[str, ModeResult],
                         details: list[str], deep: bool = False) -> bool:
        if set(results) != {"hardcoded", "dynamic"}:
            return True
        hardcoded = results["hardcoded"]
        dynamic = results["dynamic"]
        expect_compile_error = ((case.path / "expect_error").exists()
                                or (case.path / "expected.error.txt").exists())
        compile_only = (case.path / "compile_only").exists()
        if hardcoded.compile_rc != dynamic.compile_rc:
            details.append("hardcoded and dynamic compiler exit codes differ")
            return False
        if expect_compile_error:
            if hardcoded.compile_output != dynamic.compile_output:
                details.append("hardcoded and dynamic compiler diagnostics differ")
                return False
            return True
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
            details.append("hardcoded and dynamic program output differs")
            return False
        return True

    def run_case(self, case_run: CaseRun) -> CaseResult:
        started = time.perf_counter()
        results = {mode: self._run_mode(case_run.case, mode, case_run.deep,
                                        case_run.execution, case_run.lto)
                   for mode in case_run.modes}
        details: list[str] = []
        if case_run.lto and (heap.requested(case_run.case.path)
                             or fault.requested(case_run.case.path)):
            details.append(f"[SKIP] --lto={case_run.lto}: the heap-balance and "
                           f"allocation-fault lanes do not run, because --lto "
                           f"rejects --heaptrc and --fault-alloc")
        passed = all(self._validate_mode(case_run.case, result, details,
                                         case_run.deep)
                     for result in results.values())
        passed = self._validate_parity(case_run.case, results, details,
                                       case_run.deep) and passed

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

        markers = []
        if (case_run.case.path / "compile_only").exists():
            markers.append("compile-only")
        elif ((case_run.case.path / "expect_error").exists()
              or (case_run.case.path / "expected.error.txt").exists()):
            markers.append("expected-error")
        elif (case_run.case.path / "expect_runtime_error").exists():
            markers.append("expected-runtime-error")
        if heap.requested(case_run.case.path):
            markers.append("heap-balance")
        if fault.requested(case_run.case.path):
            markers.append("alloc-fault")
        suffix = f" ({'; '.join([','.join(case_run.modes), case_run.execution, *markers])})"
        return CaseResult(case_run.case, passed, suffix, details, timings, operations)

    @staticmethod
    def _write(path: pathlib.Path, content: str, write_missing: bool,
               force: bool, details: list[str]) -> None:
        if path.exists() and not force:
            details.append(f"kept {path.name} (use --force to overwrite)")
            return
        if not path.exists() and not (write_missing or force):
            details.append(f"skipped missing {path.name}")
            return
        path.write_text(content, encoding="utf-8")
        details.append(f"wrote {path.name}")

    def update_case(self, case_run: CaseRun, write_missing: bool,
                    force: bool) -> CaseResult:
        started = time.perf_counter()
        results = {mode: self._run_mode(case_run.case, mode, case_run.deep,
                                        case_run.execution)
                   for mode in case_run.modes}
        case = case_run.case
        details: list[str] = []
        expect_compile_error = ((case.path / "expect_error").exists()
                                or (case.path / "expected.error.txt").exists())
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
        passed = self._validate_parity(case, results, details,
                                       case_run.deep) and passed

        if passed:
            hardcoded = results["hardcoded"]
            if expect_compile_error:
                self._write(case.path / "expected.error.txt",
                            hardcoded.compile_output, write_missing, force, details)
            elif expect_runtime_error:
                self._write(case.path / "expected.runtime_error.txt",
                            hardcoded.program_output, write_missing, force, details)
            elif not compile_only and not hardcoded.timed_out:
                self._write(case.path / "expected.stdout.txt",
                            hardcoded.program_output, write_missing, force, details)
            if case_run.deep:
                for artifact, filename in DEEP_GOLDENS.items():
                    self._write(case.path / filename,
                                hardcoded.deep_artifacts.get(artifact, ""),
                                write_missing, force, details)
            if hardcoded.alloc_fault.observed:
                self._write(case.path / fault.GOLDEN,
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
