# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Wall-clock diagnostics for unified harness suites."""

import pathlib
import subprocess
import sys
import time


ROOT = pathlib.Path(__file__).resolve().parents[4]
CONTROL_PANEL = ROOT / "tests" / "harness" / "test.py"
SUITES = {
    "pascalli-frontend": ("PASCALLI frontend", ["run", "pascalli", "frontend"]),
    "pascalli-compile": ("PASCALLI compile", ["run", "pascalli", "compile"]),
    "bubas-frontend": ("BUBAS frontend", ["run", "bubas", "frontend"]),
    "bubas-compile": ("BUBAS compile", ["run", "bubas", "compile"]),
    "buchar-frontend": ("BUCHAR frontend", ["run", "buchar", "frontend"]),
    "buchar-compile": ("BUCHAR compile", ["run", "buchar", "compile"]),
    "idempotence": ("Regeneration idempotence", ["idempotence"]),
}


def run(selected: list[str], show_progress: bool = False) -> int:
    results = []
    for key in selected or list(SUITES):
        label, arguments = SUITES[key]
        command = [sys.executable, "-u", str(CONTROL_PANEL), *arguments]
        if arguments[0] == "run":
            command += ["--strategy", "parity", "--jobs", "auto", "--timings"]
        if show_progress:
            command.append("--show-progress")
        print(f"\n=== {label} ===", flush=True)
        started = time.perf_counter()
        completed = subprocess.run(command, cwd=ROOT)
        results.append((label, time.perf_counter() - started,
                        completed.returncode))

    print("\nUnified harness timing diagnostics")
    print("| Harness/test | Seconds | Status |")
    print("|---|---:|---|")
    for label, seconds, returncode in results:
        status = "PASS" if returncode == 0 else f"FAIL ({returncode})"
        print(f"| {label} | {seconds:.3f} | {status} |")
    total = sum(result[1] for result in results)
    status = "PASS" if all(result[2] == 0 for result in results) else "FAIL"
    print(f"| Total | {total:.3f} | {status} |")
    return 0 if status == "PASS" else 1
