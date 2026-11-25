#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCHAR's `write` and `flush()` through a pipe, byte for byte.

BUCHAR/1-102 (DG-1-102-A). `write(...)` is `print` without the line end, and
`flush()` pushes standard output to its device now. The compile harness cannot
see either property: it reads a program's output as text after the program
exits, so a lone carriage return reaches it as a line end, a missing final line
end is stripped, and a flush makes no difference to output collected at exit.
This drives a running program instead.

Three properties, each in three domains - the executable `--emit exe` builds,
and `bucle run` in hardcoded and in dynamic mode - because a flush that reached
a different C runtime's stdout under the JIT would work ahead of time only.

1. THE BYTES ARE WHAT THE PROGRAM WROTE. `write` adds no line end, so the
   carriage return a progress line starts with reaches the pipe as itself, and
   the last write of the program arrives with nothing after it.

2. A FLUSHED WRITE ARRIVES WHILE THE PROGRAM RUNS. The program writes, flushes,
   creates a marker file and then blocks reading standard input. Its first bytes
   must be readable once the marker exists, before this audit has written the
   line the program waits for.

3. AN UNFLUSHED WRITE DOES NOT. The same program without `flush()` is the
   control: its bytes must still be held in the buffer after the marker exists.
   Without this the second property proves nothing, because a stream that was
   never buffered at all would pass it too.

Usage:
    python tests/runtime/check_buchar_flush.py [--build <dev|stable>] [--keep]

Exit code 0 when every property holds in every domain. Artifacts are emitted
under local/tmp/ per repository artifact policy.
"""

import argparse
import os
import pathlib
import shutil
import subprocess
import sys
import threading
import time

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "buchar_flush"
LANGUAGES_DIR = ROOT / "languages"
GRAMMAR = LANGUAGES_DIR / "buchar" / "grammar" / "buchar.bg"

# How long the program may take to reach its marker. `bucle run` compiles first,
# so this is a compile and a start, not a flush.
MARKER_TIMEOUT_SECONDS = 120.0
# How long the flushed bytes may take to cross the pipe once the marker exists.
# They were written before the marker was created, so this is generous.
ARRIVAL_SECONDS = 5.0
# How long the control is watched for bytes that must not arrive. A buffer that
# leaked would leak at once; this is a margin, not a measurement.
QUIET_SECONDS = 1.5

FIRST = b"ready"
ANSWER = b"go"
# The whole output: no line end after `ready`, a lone carriage return, and no
# line end after the last write.
EXPECT = FIRST + b"\rgot " + ANSWER


def program_source(flush: bool, marker: str) -> str:
    return "\n".join([
        f'write("{FIRST.decode()}");',
        "flush();" if flush else "# no flush: the control",
        f'var m: file = open("{marker}", "write");',
        "let c := m.close();",
        "let line := input();",
        'write(chr(13) + "got " + line);',
        "",
    ])


class Reader(threading.Thread):
    """Collect a pipe's bytes as they arrive, so the main thread can ask what
    has arrived so far without blocking on a read."""

    def __init__(self, pipe):
        super().__init__(daemon=True)
        self.pipe = pipe
        self.lock = threading.Lock()
        self.data = b""

    def run(self):
        fd = self.pipe.fileno()
        while True:
            chunk = os.read(fd, 4096)
            if not chunk:
                return
            with self.lock:
                self.data += chunk

    def snapshot(self) -> bytes:
        with self.lock:
            return self.data


def wait_for(predicate, deadline: float) -> bool:
    while time.time() < deadline:
        if predicate():
            return True
        time.sleep(0.02)
    return predicate()


def compile_program(compiler: pathlib.Path, source: pathlib.Path,
                    work: pathlib.Path) -> pathlib.Path:
    step = [str(compiler), "compile", "--language", "buchar",
            "--emit", "exe", "--output-dir", str(work), str(source)]
    result = subprocess.run(step, capture_output=True, text=True,
                            cwd=str(ROOT))
    if result.returncode != 0:
        raise SystemExit("compile failed:\n  " + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    executable = work / (source.stem + ".exe")
    if not executable.exists():
        raise SystemExit(f"no {executable.name} under {work}")
    return executable


def drive(command: list[str], work: pathlib.Path, marker: pathlib.Path,
          flushed: bool, label: str, failures: list, notes: list):
    process = subprocess.Popen(command, cwd=str(work), stdin=subprocess.PIPE,
                               stdout=subprocess.PIPE,
                               stderr=subprocess.DEVNULL)
    reader = Reader(process.stdout)
    reader.start()
    try:
        if not wait_for(marker.exists,
                        time.time() + MARKER_TIMEOUT_SECONDS):
            failures.append(f"{label}: the program never created its marker")
            return
        if flushed:
            arrived = wait_for(lambda: reader.snapshot() == FIRST,
                               time.time() + ARRIVAL_SECONDS)
            if arrived:
                notes.append(f"[ok]  2. {label}: {FIRST!r} arrived before "
                             "the program was given its input")
            else:
                failures.append(
                    f"2. {label}: after flush() the pipe held "
                    f"{reader.snapshot()!r}, expected {FIRST!r} while the "
                    "program waits for input")
        else:
            time.sleep(QUIET_SECONDS)
            held = reader.snapshot()
            if held:
                failures.append(
                    f"3. {label}: without flush() the pipe already held "
                    f"{held!r}, so standard output is not buffered here and "
                    "property 2 proves nothing")
            else:
                notes.append(f"[ok]  3. {label}: without flush() nothing "
                             "arrived while the program waited")
        process.stdin.write(ANSWER + b"\n")
        process.stdin.close()
        process.wait(timeout=MARKER_TIMEOUT_SECONDS)
    finally:
        if process.poll() is None:
            process.kill()
            process.wait()
    reader.join(timeout=ARRIVAL_SECONDS)
    output = reader.snapshot()
    if process.returncode != 0:
        failures.append(f"{label}: exit code {process.returncode}")
    if output == EXPECT:
        notes.append(f"[ok]  1. {label}: the pipe received exactly "
                     f"{EXPECT!r}")
    else:
        failures.append(f"1. {label}: the pipe received {output!r}, "
                        f"expected {EXPECT!r}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=("dev", "stable"),
                        help="which build tree's compiler builds the program")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted programs and their markers")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")

    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    failures: list = []
    notes: list = []

    for flushed in (True, False):
        name = "flushed" if flushed else "unflushed"
        work = OUT_ROOT / name
        work.mkdir(parents=True, exist_ok=True)
        source = work / f"{name}.bu"
        marker_name = f"{name}.marker"
        source.write_bytes(program_source(flushed, marker_name).encode("utf-8"))
        executable = compile_program(compiler, source, work)

        # The JIT commands are the compile harness's own: dynamic mode reads
        # the grammar it is given rather than the one compiled into bucle.
        run = [str(compiler), "run", "--language", "buchar",
               "--languages-dir", str(LANGUAGES_DIR)]
        domains = [
            ("--emit exe", [str(executable)]),
            ("bucle run hardcoded", run + ["--mode", "hardcoded",
                                           str(source)]),
            ("bucle run dynamic", run + ["--mode", "dynamic",
                                         "--syntax", str(GRAMMAR),
                                         str(source)]),
        ]
        for domain, command in domains:
            marker = work / marker_name
            if marker.exists():
                marker.unlink()
            drive(command, work, marker, flushed, f"{name}, {domain}",
                  failures, notes)

    for line in notes:
        print(line)
    for line in failures:
        print(f"[FAIL] {line}")
    if not args.keep:
        shutil.rmtree(OUT_ROOT, ignore_errors=True)
    if failures:
        print(f"{len(failures)} failure(s)")
        return 1
    print("all properties hold")
    return 0


if __name__ == "__main__":
    sys.exit(main())
