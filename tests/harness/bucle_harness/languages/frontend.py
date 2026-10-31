# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Shared token/AST/diagnostic frontend snapshot adapter."""

from dataclasses import dataclass, field
import pathlib
import re
import time
from typing import Callable

from ..model import CaseResult, CaseRun, CaseSpec
from ..process import LANGUAGES_DIR, ROOT, find_bucle, norm_text, run_process


Normalizer = Callable[[str | None], str]
LOC_RE = re.compile(r":(?P<line>\d+):(?P<col>\d+):\s*error:")
GOT_LEX_RE = re.compile(r"got token:\s*id=\d+,\s*lexeme='([^']*)'")
GOT_INLINE_RE = re.compile(r"Expected [^,]+, got '([^']+)'")


@dataclass(frozen=True)
class FrontendConfig:
    language: str
    extension: str
    cases_root: pathlib.Path
    grammar: pathlib.Path
    include_dir: pathlib.Path
    normalize: Normalizer


@dataclass
class ModeResult:
    mode: str
    lex_rc: int
    parse_rc: int
    tokens: str
    ast: str
    diagnostics: str
    # Every grammar snippet the parse ran, in order (CLI/BUCLE-LAB-4). It has no
    # golden: the two modes are compared with each other only.
    trace: str
    timings: dict[str, float] = field(default_factory=dict)
    operations: dict[str, int] = field(default_factory=dict)


class FrontendAdapter:
    suite = "frontend"

    def __init__(self, config: FrontendConfig):
        self.config = config

    @property
    def cases_root(self) -> pathlib.Path:
        return self.config.cases_root

    def discover_cases(self, exact_cases: list[str],
                       filters: list[str]) -> list[CaseSpec]:
        if not self.cases_root.exists():
            return []
        main_name = f"main.{self.config.extension}"
        exact = set(exact_cases)
        discovered = []
        for source in self.cases_root.rglob(main_name):
            if any(parent.name.startswith("_") for parent in source.parents):
                continue
            case_dir = source.parent
            if (case_dir / "harness.skip").exists():
                continue
            relative = case_dir.relative_to(self.cases_root).as_posix()
            if exact and case_dir.name not in exact and relative not in exact:
                continue
            if filters and not any(value in relative for value in filters):
                continue
            discovered.append(CaseSpec(self.config.language, self.suite,
                                       case_dir.name, case_dir))
        return sorted(discovered, key=lambda case: case.path.as_posix())

    def _trace_path(self, case: CaseSpec, mode: str) -> pathlib.Path:
        relative = case.path.relative_to(self.cases_root)
        return (ROOT / "local" / "tmp" / "unified_harness" / self.config.language
                / self.suite / relative / f"{mode}.snippets.txt")

    def _commands(self, mode: str, source: pathlib.Path, trace: pathlib.Path
                  ) -> tuple[list[str], list[str]]:
        common = ["--mode", mode, "--language", self.config.language,
                  "--languages-dir", str(LANGUAGES_DIR)]
        if mode == "dynamic":
            common += ["--syntax", str(self.config.grammar),
                       "--include", str(self.config.include_dir)]
        source_text = str(source)
        lex = [find_bucle(), "lex", *common, "--reference-output", source_text]
        parse = [find_bucle(), "parse", *common, "--print-ast",
                 "--reference-output", "--trace-snippets", str(trace),
                 source_text]
        return lex, parse

    def _run_mode(self, case: CaseSpec, mode: str) -> ModeResult:
        source = case.path / f"main.{self.config.extension}"
        trace = self._trace_path(case, mode)
        trace.parent.mkdir(parents=True, exist_ok=True)
        trace.unlink(missing_ok=True)
        lex_command, parse_command = self._commands(mode, source, trace)
        lex_started = time.perf_counter()
        lex = run_process(lex_command, cwd=case.path)
        lex_seconds = time.perf_counter() - lex_started
        parse_started = time.perf_counter()
        parse = run_process(parse_command, cwd=case.path)
        parse_seconds = time.perf_counter() - parse_started
        return ModeResult(
            mode=mode,
            lex_rc=lex.returncode,
            parse_rc=parse.returncode,
            tokens=self.config.normalize(lex.stdout),
            ast=self.config.normalize(parse.stdout),
            diagnostics=self.config.normalize(
                lex.stderr + ("\n" if lex.stderr and parse.stderr else "")
                + parse.stderr
            ),
            trace=(trace.read_text(encoding="utf-8") if trace.exists()
                   else "<no snippet trace written>"),
            timings={f"{mode} lexing": lex_seconds,
                     f"{mode} parsing": parse_seconds},
            operations={f"{mode} lexing": 1, f"{mode} parsing": 1},
        )

    @staticmethod
    def _read(path: pathlib.Path) -> str:
        return norm_text(path.read_text(encoding="utf-8"))

    def _compare(self, case: CaseSpec, filename: str, actual: str,
                 label: str, details: list[str]) -> bool:
        path = case.path / filename
        if not path.exists():
            details.append(f"[SKIP] no {filename} for {label}")
            return True
        expected = self.config.normalize(path.read_text(encoding="utf-8"))
        if actual == expected:
            return True
        details.append(f"{label} differs from {filename}")
        return False

    @staticmethod
    def _expect_error(case: CaseSpec) -> bool:
        return any((case.path / marker).exists() for marker in (
            "expect.error", "expect_error", "expected.diagnostics.txt"
        ))

    def _validate_mode(self, case: CaseSpec, result: ModeResult,
                       details: list[str]) -> bool:
        failed = result.lex_rc != 0 or result.parse_rc != 0
        if self._expect_error(case):
            if not failed:
                details.append(f"{result.mode} expected a frontend error")
                return False
            ok = True
            if (case.path / "expected.diagnostics.txt").exists():
                ok &= self._compare(case, "expected.diagnostics.txt",
                                    result.diagnostics,
                                    f"{result.mode} diagnostics", details)
            got_path = case.path / "expected.got.txt"
            if got_path.exists():
                match = GOT_LEX_RE.search(result.diagnostics) or GOT_INLINE_RE.search(result.diagnostics)
                got = match.group(1).rstrip() if match else ""
                if got.strip() != got_path.read_text(encoding="utf-8").strip():
                    details.append(f"{result.mode} offending lexeme differs")
                    ok = False
            loc_path = case.path / "expected.loc.txt"
            if loc_path.exists():
                match = LOC_RE.search(result.diagnostics)
                got = f"{match.group('line')}:{match.group('col')}" if match else ""
                if got != loc_path.read_text(encoding="utf-8").strip():
                    details.append(f"{result.mode} error location differs")
                    ok = False
            return ok
        if failed:
            details.append(f"{result.mode} frontend failed: {result.diagnostics.strip()}")
            return False
        return (self._compare(case, "expected.tokens.txt", result.tokens,
                              f"{result.mode} tokens", details)
                and self._compare(case, "expected.ast.txt", result.ast,
                                  f"{result.mode} AST", details))

    def _validate_parity(self, case: CaseSpec, results: dict[str, ModeResult],
                         details: list[str]) -> bool:
        if set(results) != {"hardcoded", "dynamic"}:
            return True
        hardcoded = results["hardcoded"]
        dynamic = results["dynamic"]
        if (hardcoded.lex_rc, hardcoded.parse_rc) != (dynamic.lex_rc, dynamic.parse_rc):
            details.append("hardcoded and dynamic frontend exit codes differ")
            return False
        if hardcoded.trace != dynamic.trace:
            details.append("hardcoded and dynamic grammar snippet traces differ")
            return False
        if self._expect_error(case):
            if hardcoded.diagnostics != dynamic.diagnostics:
                details.append("hardcoded and dynamic diagnostics differ")
                return False
            return True
        if hardcoded.tokens != dynamic.tokens:
            details.append("hardcoded and dynamic token output differs")
            return False
        if hardcoded.ast != dynamic.ast:
            details.append("hardcoded and dynamic AST output differs")
            return False
        return True

    def run_case(self, case_run: CaseRun) -> CaseResult:
        started = time.perf_counter()
        results = {mode: self._run_mode(case_run.case, mode)
                   for mode in case_run.modes}
        details: list[str] = []
        passed = all(self._validate_mode(case_run.case, result, details)
                     for result in results.values())
        passed = self._validate_parity(case_run.case, results, details) and passed
        timings: dict[str, float] = {}
        operations: dict[str, int] = {}
        for result in results.values():
            timings.update(result.timings)
            operations.update(result.operations)
        measured = sum(timings.values())
        timings["results and golden comparison"] = max(
            0.0, time.perf_counter() - started - measured
        )
        operations["results and golden comparison"] = 1
        marker = "; expected-error" if self._expect_error(case_run.case) else ""
        summary = f" ({','.join(case_run.modes)}{marker})"
        return CaseResult(case_run.case, passed, summary, details, timings, operations)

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
        results = {mode: self._run_mode(case_run.case, mode)
                   for mode in case_run.modes}
        details: list[str] = []
        case = case_run.case
        failed = {mode: result.lex_rc != 0 or result.parse_rc != 0
                  for mode, result in results.items()}
        expect_error = self._expect_error(case)
        passed = all(failed.values()) if expect_error else not any(failed.values())
        if not passed:
            details.append("frontend outcome does not match the case markers")
        passed = self._validate_parity(case, results, details) and passed

        if passed:
            hardcoded = results["hardcoded"]
            if expect_error:
                self._write(case.path / "expected.diagnostics.txt",
                            hardcoded.diagnostics, write_missing, force, details)
                match = (GOT_LEX_RE.search(hardcoded.diagnostics)
                         or GOT_INLINE_RE.search(hardcoded.diagnostics))
                if match:
                    self._write(case.path / "expected.got.txt",
                                match.group(1).rstrip() + "\n",
                                write_missing, force, details)
                match = LOC_RE.search(hardcoded.diagnostics)
                if match:
                    self._write(case.path / "expected.loc.txt",
                                f"{match.group('line')}:{match.group('col')}\n",
                                write_missing, force, details)
            else:
                self._write(case.path / "expected.tokens.txt", hardcoded.tokens,
                            write_missing, force, details)
                self._write(case.path / "expected.ast.txt", hardcoded.ast,
                            write_missing, force, details)

        timings: dict[str, float] = {}
        operations: dict[str, int] = {}
        for result in results.values():
            timings.update(result.timings)
            operations.update(result.operations)
        measured = sum(timings.values())
        timings["results and golden comparison"] = max(
            0.0, time.perf_counter() - started - measured
        )
        operations["results and golden comparison"] = 1
        return CaseResult(case, passed, " (golden update; parity)", details,
                          timings, operations)
