#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCHAR/1-43: the child-process SURFACE, behaviourally, in all three
languages.

`check_child_process.py` audits BUCLE/SYSTEM's fragment as C. This audits what
sits on top of it: `run` and `run_process` in BUCHAR, `ExecuteProcess` and
`CaptureProcess` in PASCALLI, and `SHELL` in BUBAS.

It exists for the reason `check_buchar_socket.py` exists. The compile harness
runs one program with no companion process and no machine-independent
executable to name, so a case that actually STARTS something cannot be a golden:
`cmd.exe` is not at one path on every machine, and a program cannot start itself
because `argv(0)` is the executable under `--emit exe` and the SOURCE FILE under
`bucle run` - never equal between the two lanes the harness runs. The goldens
therefore cover what is lane-stable, which is the failure vocabulary and every
refusal, and this audit covers what needs a real child.

Six properties. Each is something a golden cannot observe.

1. THE CONSOLE IS INHERITED AND THE EXIT CODE COMES BACK (BUCHAR). `run`
   redirects nothing, so the child's own line arrives in the DRIVER's stdout -
   which is the only way to demonstrate inheritance, because a mechanism that
   captured it would look identical from outside. The same call answers the
   child's exit code.

2. BOTH OUTPUT DIRECTIONS ARRIVE SEPARATELY (BUCHAR). `run_process` hands back
   a record whose `output` and `error` are distinct strings and whose `code` is
   the child's real exit code. A mechanism that merged the two streams -
   DG-SYS-B's option B3 - would pass every other property here.

3. THE ARGUMENT VECTOR SURVIVES THE COMMAND LINE (BUCHAR). This is DG-1-43-D at
   the language surface: the operands are BUCHAR strings, core materialises the
   vector from them, and `bucle_proc_quote` composes one Windows command line
   that the child's C runtime parses back. The child reports every argument it
   received, hex-encoded so no separator can be confused with content.

   The arguments are the ones a naive quoter breaks and a BUCHAR string literal
   can still express. BUCHAR performs no escape processing in a literal, so a
   tab, a newline or an embedded quote cannot be WRITTEN in one - those belong
   to `check_child_process.py`, which composes its bytes in C. What is left is
   the two that matter most: an argument ending in backslashes, which closes
   with `\\"` under a quoter that forgot to double the run and swallows every
   later argument into itself, and an ordinary Windows path, which a quoter that
   escaped token 0 like a later argument would hand the child with every
   separator doubled.

4. THE SAME THREE HOLD IN PASCALLI. One surface, two spellings: the record is
   `TProcessResult`, the vocabulary is `TProcStatus`, and the mechanism beneath
   is the same Tier-B lowering arm. Running it separately is what proves the arm
   is neutral rather than BUCHAR-shaped.

5. BUBAS INHERITS THE CONSOLE AND ANSWERS THE EXIT CODE. `SHELL` is BUBAS's
   whole surface - it has no record type, so it has no capturing form - and its
   answer is a BUBAS number.

6. A CHILD THAT COULD NOT BE STARTED IS DISTINGUISHED, in every language, from
   one that ran. This is DG-SYS-C reaching a program: the record carries
   `proc_not_found` where the int surface answers only -1.

Usage:
    python tests/runtime/check_language_process.py [--build <dev|stable>] [--keep]

Exit code 0 when all six hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "language_process"

# What the child writes and the codes it exits with. Asymmetric on purpose: a
# mechanism that wired both output directions to one file would pass with two
# equal strings.
#
# Neither carries a trailing newline, so each arrives as one line of the
# driver's own output and this audit compares text rather than parsing around a
# line ending. The child puts both streams into binary mode first, for
# check_child_process.py's reason: the capture's contract is "what the child
# wrote", and leaving the C runtime's text-mode translation in the path would
# make this assert the CRT's policy instead of the surface's fidelity.
EMIT_OUT = "this reached the output stream"
EMIT_ERR = "and this one the error stream"
EMIT_CODE = 3

HELLO_MARKER = "### the child wrote this to the inherited console ###"
HELLO_CODE = 7

# The arguments property 3 round-trips. Every one of them is expressible as a
# literal in all three languages, which is the constraint that shapes the list;
# see the module docstring for what each is for.
ARGUMENTS = [
    "plain",
    "with space",
    "",
    "C:\\dir\\sub\\file.txt",
    "ends in backslashes\\\\",
]

# A path that cannot exist, for property 6. Named rather than composed so the
# same spelling appears in all three drivers.
MISSING = "no_such_program_language_audit.exe"

DRIVER_TIMEOUT_SECONDS = 180


CHILD_SOURCE = r"""
/* The child BUCHAR/1-43's surface audit runs.
 *
 * Three modes, one per property that needs a real process. It links nothing
 * from this repository: the oracle for the argument round trip here is the
 * operating system's OWN parser, reached through `argv`, because what is under
 * test is the language surface's delivery rather than BUCLE's splitter -
 * check_child_process.py already round-trips both readings against each other.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <io.h>

static void emit_hex(const char* text) {
  const unsigned char* p = (const unsigned char*)text;
  for (; *p; ++p) printf("%02x", (unsigned)*p);
}

int main(int argc, char** argv) {
  if (argc < 2) return 1;

  /* Binary mode on both directions: the capture reports what the child wrote,
   * and text-mode line-ending translation would make this audit assert the C
   * runtime's policy instead. */
  _setmode(_fileno(stdout), _O_BINARY);
  _setmode(_fileno(stderr), _O_BINARY);

  if (strcmp(argv[1], "hello") == 0) {
    fputs(HELLO_MARKER, stdout);
    fputc('\n', stdout);
    fflush(stdout);
    return HELLO_CODE;
  }

  if (strcmp(argv[1], "emit") == 0) {
    fputs(EMIT_OUT, stdout);
    fputs(EMIT_ERR, stderr);
    fflush(stdout);
    fflush(stderr);
    return EMIT_CODE;
  }

  if (strcmp(argv[1], "echo") == 0) {
    /* One line, hex-encoded, pipe-separated: no separator can be confused with
     * an argument's content, and an empty argument is still a field. */
    for (int i = 2; i < argc; ++i) {
      if (i > 2) fputc('|', stdout);
      emit_hex(argv[i]);
    }
    fflush(stdout);
    return 0;
  }

  return 1;
}
"""


def buchar_source(child: str) -> str:
    args = ", ".join('"' + a + '"' for a in ARGUMENTS)
    return f"""# =============================================
# File: local\\tmp\\language_process\\driver.bu
# =============================================
# This file is part of the Buchar and Bucle Project.
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# BUCHAR's Universal Computational Hammer for Analysis and Research
#
# Generated by tests/runtime/check_language_process.py. Not a golden: the child
# path below is this machine's, which is exactly why this cannot be a harness
# case.

let child: string = "{child}";

# 1 - the console is inherited and the exit code comes back. The child's own
# line lands in THIS program's stdout, above the key=value lines.
print("run_exit=" + str(run(child, "hello")));

# 2 - both directions, separately, with a real exit code.
let cap := run_process(child, "emit");
print("emit_ok=" + str(cap.status == proc_ok));
print("emit_code=" + str(cap.code));
print("emit_out=" + cap.output);
print("emit_err=" + cap.error);

# 3 - the argument vector.
let a := run_process(child, "echo", {args});
print("echo_ok=" + str(a.status == proc_ok));
print("echo_args=" + a.output);

# 6 - a child that could not be started.
let m := run_process("{MISSING}");
print("missing_not_found=" + str(m.status == proc_not_found));
print("missing_code=" + str(m.code));
print("missing_out_empty=" + str(m.output == ""));
print("missing_run=" + str(run("{MISSING}")));
"""


def pascalli_source(child: str) -> str:
    args = ", ".join("'" + a + "'" for a in ARGUMENTS)
    return f"""(* =============================================
   File: local\\tmp\\language_process\\driver.pas
   =============================================
   This file is part of the Buchar and Bucle Project.
   SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
   SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
   PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language
   Implementation

   Generated by tests/runtime/check_language_process.py. *)
program ProcessAudit;
var
  child: string;
  e: TProcessResult;
  a: TProcessResult;
  m: TProcessResult;
begin
  child := '{child}';

  write('run_exit=');
  writeln(ExecuteProcess(child, 'hello'));

  e := CaptureProcess(child, 'emit');
  write('emit_ok=');    writeln(e.status = ProcOk);
  write('emit_code=');  writeln(e.code);
  write('emit_out=');   writeln(e.output);
  write('emit_err=');   writeln(e.error);

  a := CaptureProcess(child, 'echo', {args});
  write('echo_ok=');    writeln(a.status = ProcOk);
  write('echo_args=');  writeln(a.output);

  m := CaptureProcess('{MISSING}');
  write('missing_not_found='); writeln(m.status = ProcNotFound);
  write('missing_code=');      writeln(m.code);
  write('missing_out_len=');   writeln(length(m.output));
  write('missing_run=');       writeln(ExecuteProcess('{MISSING}'))
end.
"""


def bubas_source(child: str) -> str:
    return f"""REM =============================================
REM File: local\\tmp\\language_process\\driver.bas
REM =============================================
REM This file is part of the Buchar and Bucle Project.
REM SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
REM SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
REM BUBAS's Ultrasimple BUCLE Applied Syntax
REM
REM Generated by tests/runtime/check_language_process.py.
10 LET C$ = "{child}"
20 PRINT "run_exit="; SHELL(C$, "hello")
30 PRINT "missing_run="; SHELL("{MISSING}")
"""


def find_clang() -> str:
    found = shutil.which("clang") or shutil.which("clang.exe")
    if found:
        return found
    raise SystemExit("clang not found on PATH; it builds the child this audit "
                     "gives each language to run")


def build_child(clang: str, work: pathlib.Path) -> pathlib.Path:
    out = work / "child.exe"
    path = work / "child.c"
    path.write_text(CHILD_SOURCE, encoding="utf-8")
    step = [clang, "-O1", "-o", str(out), str(path),
            f'-DHELLO_MARKER="{HELLO_MARKER}"',
            f"-DHELLO_CODE={HELLO_CODE}",
            f'-DEMIT_OUT="{EMIT_OUT}"',
            f'-DEMIT_ERR="{EMIT_ERR}"',
            f"-DEMIT_CODE={EMIT_CODE}"]
    result = subprocess.run(step, capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit("child build failed:\n  " + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    return out


def compile_program(compiler: pathlib.Path, language: str,
                    source: pathlib.Path, work: pathlib.Path) -> pathlib.Path:
    out = work / language
    step = [str(compiler), "compile", "--language", language,
            "--emit", "exe", "--output-dir", str(out), str(source)]
    result = subprocess.run(step, capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"{language} driver failed to compile:\n  "
                         + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    built = out / (source.stem + ".exe")
    if not built.is_file():
        raise SystemExit(f"{language} driver produced no executable at {built}")
    return built


def run_driver(executable: pathlib.Path) -> tuple:
    process = subprocess.run([str(executable)], capture_output=True, text=True,
                             timeout=DRIVER_TIMEOUT_SECONDS)
    reported, console = {}, []
    for line in process.stdout.splitlines():
        key, sep, value = line.partition("=")
        if sep and key and " " not in key:
            reported[key] = value
        else:
            console.append(line)
    return process, reported, console


def expected_args_hex() -> str:
    return "|".join(a.encode("utf-8").hex() for a in ARGUMENTS)


def check(failures: list, language: str, key: str, got, want) -> None:
    if got != want:
        failures.append(f"{language}: {key} is {got!r}, expected {want!r}")


def audit_capturing(failures: list, language: str, process, reported, console,
                    code_is_float: bool = False) -> None:
    """Properties 1, 2, 3 and 6 for a language whose surface has both forms."""
    if process.returncode != 0:
        failures.append(f"{language}: driver exited {process.returncode}: "
                        f"{process.stderr}")

    # 1 - the inherited console. The marker is in the DRIVER's stdout, not in
    # any capture, which is the whole of what "inherits" means here.
    if HELLO_MARKER not in console:
        failures.append(
            f"{language}: property 1 - the uncaptured child's own line is not "
            f"in the driver's stdout, so the console was not inherited. Saw: "
            f"{console!r}")
    check(failures, language, "run_exit", reported.get("run_exit"),
          str(HELLO_CODE))

    # 2 - two directions, one exit code.
    check(failures, language, "emit_ok", reported.get("emit_ok"), "true")
    check(failures, language, "emit_code", reported.get("emit_code"),
          str(EMIT_CODE))
    check(failures, language, "emit_out", reported.get("emit_out"), EMIT_OUT)
    check(failures, language, "emit_err", reported.get("emit_err"), EMIT_ERR)
    if reported.get("emit_out") == reported.get("emit_err"):
        failures.append(
            f"{language}: property 2 - both streams read back the same text, "
            f"which is what merging them into one would look like")

    # 3 - the argument vector.
    check(failures, language, "echo_ok", reported.get("echo_ok"), "true")
    got = reported.get("echo_args")
    want = expected_args_hex()
    if got != want:
        detail = []
        for index, (g, w) in enumerate(
                zip((got or "").split("|"), want.split("|"))):
            if g != w:
                try:
                    shown = bytes.fromhex(g).decode("utf-8", "replace")
                except ValueError:
                    shown = "<not hex>"
                detail.append(f"    argument {index}: child saw {shown!r}, "
                              f"driver passed {ARGUMENTS[index]!r}")
        failures.append(
            f"{language}: property 3 - the argument vector did not survive the "
            f"command line:\n" + ("\n".join(detail) or
                                  f"    got {got!r}, expected {want!r}"))

    # 6 - a child that could not be started.
    check(failures, language, "missing_not_found",
          reported.get("missing_not_found"), "true")
    check(failures, language, "missing_code", reported.get("missing_code"), "-1")
    check(failures, language, "missing_run", reported.get("missing_run"), "-1")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=("dev", "stable"),
                        help="which build tree's compiler builds the drivers")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted drivers and child")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    clang = find_clang()

    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    OUT_ROOT.mkdir(parents=True, exist_ok=True)

    child = build_child(clang, OUT_ROOT)
    print(f"child: {child.relative_to(ROOT).as_posix()}")
    child_literal = str(child).replace("\\", "\\")

    failures = []

    # ── BUCHAR: properties 1, 2, 3, 6 ───────────────────────────────────────
    source = OUT_ROOT / "driver.bu"
    source.write_text(buchar_source(child_literal), encoding="utf-8")
    process, reported, console = run_driver(
        compile_program(compiler, "buchar", source, OUT_ROOT))
    audit_capturing(failures, "buchar", process, reported, console)
    check(failures, "buchar", "missing_out_empty",
          reported.get("missing_out_empty"), "true")

    # ── PASCALLI: property 4, which is 1, 2, 3 and 6 again ──────────────────
    source = OUT_ROOT / "driver.pas"
    source.write_text(pascalli_source(child_literal), encoding="utf-8")
    process, reported, console = run_driver(
        compile_program(compiler, "pascalli", source, OUT_ROOT))
    audit_capturing(failures, "pascalli", process, reported, console)
    check(failures, "pascalli", "missing_out_len",
          reported.get("missing_out_len"), "0")

    # ── BUBAS: property 5 ───────────────────────────────────────────────────
    source = OUT_ROOT / "driver.bas"
    source.write_text(bubas_source(child_literal), encoding="utf-8")
    process, reported, console = run_driver(
        compile_program(compiler, "bubas", source, OUT_ROOT))
    if process.returncode != 0:
        failures.append(f"bubas: driver exited {process.returncode}: "
                        f"{process.stderr}")
    if HELLO_MARKER not in console:
        failures.append(
            "bubas: property 5 - the child's own line is not in the driver's "
            f"stdout, so SHELL did not inherit the console. Saw: {console!r}")
    # BUBAS has one numeric type, so an exit code arrives as a number rather
    # than an integer and its spelling is the language's, not this audit's.
    for key, want in (("run_exit", HELLO_CODE), ("missing_run", -1)):
        raw = (reported.get(key) or "").strip()
        try:
            if float(raw) != float(want):
                raise ValueError
        except ValueError:
            failures.append(f"bubas: {key} is {raw!r}, expected {want}")

    if failures:
        print()
        for failure in failures:
            print("FAIL " + failure)
        print(f"\n{len(failures)} of 6 properties did not hold")
        return 1

    print("[ok] 1. buchar: the console is inherited and the exit code returns")
    print("[ok] 2. buchar: both output directions arrive separately")
    print(f"[ok] 3. buchar: {len(ARGUMENTS)} arguments survive the command line")
    print("[ok] 4. pascalli: the same three, through its own spellings")
    print("[ok] 5. bubas: SHELL inherits the console and answers the exit code")
    print("[ok] 6. a child that could not be started is distinguished")
    print("\nthe child-process surface holds in all three languages")

    if not args.keep:
        shutil.rmtree(OUT_ROOT, ignore_errors=True)
    else:
        print(f"\nkept: {OUT_ROOT.relative_to(ROOT).as_posix()}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
