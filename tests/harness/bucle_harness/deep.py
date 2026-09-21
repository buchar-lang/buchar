# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Optional semantic, BIR, and LLVM artifact collection."""

from dataclasses import dataclass
import pathlib
import re
import time

from .process import LANGUAGES_DIR, find_bucle, norm_text, run_process


@dataclass
class DeepResult:
    returncode: int
    diagnostics: str
    artifacts: dict[str, str]
    seconds: float


def _sections(stdout: str) -> tuple[str, str]:
    stdout = re.sub(r"wrote [^\r\n]*\r?\n", "", stdout)
    sem_marker = "-- SEM --"
    bir_marker = "-- BIR --"
    sem_start = stdout.find(sem_marker)
    bir_start = stdout.find(bir_marker)
    sem = stdout[sem_start:bir_start] if sem_start >= 0 and bir_start > sem_start else ""
    bir = stdout[bir_start + len(bir_marker):] if bir_start >= 0 else ""
    return norm_text(sem), norm_text(bir.strip())


def collect(language: str, grammar: pathlib.Path, source: pathlib.Path,
            output_dir: pathlib.Path, mode: str) -> DeepResult:
    output_dir.mkdir(parents=True, exist_ok=True)
    command = [
        find_bucle(), "compile", "--mode", mode, "--language", language,
        "--emit", "ll", "--output-dir", str(output_dir),
        "--languages-dir", str(LANGUAGES_DIR), "--print-sem", "--print-bir",
    ]
    if mode == "dynamic":
        command += ["--syntax", str(grammar)]
    command.append(str(source))
    started = time.perf_counter()
    result = run_process(command)
    seconds = time.perf_counter() - started
    sem, bir = _sections(result.stdout)
    llvm_path = output_dir / f"{source.stem}.ll"
    llvm = (norm_text(llvm_path.read_text(encoding="utf-8"))
            if llvm_path.exists() else "")
    diagnostics = norm_text(result.stdout + result.stderr)
    return DeepResult(result.returncode, diagnostics,
                      {"sem": sem, "bir": bir, "ll": llvm}, seconds)


GOLDENS = {
    "sem": "expected.sem.txt",
    "bir": "expected.bir",
    "ll": "expected.ll",
}
