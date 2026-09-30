#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Compile and run every example under `examples/`, asserting nothing about output.

WHY THIS IS NOT A LANGUAGE HARNESS. `tests/<lang>/cases/` proves the compiler
right, and every case there carries a golden that must be kept in step with it.
An example has the opposite contract: it teaches a reader something they wanted
to know anyway, and its printed text is free to change whenever its author finds
a clearer way to say it. Putting examples behind goldens would put an
`update --write-missing` step between an author and a typo fix, and would turn
the corpus into the test cases it is meant not to be.

Unchecked is not the alternative, though. Measured on 2026-09-10, three of the
eight BUCHAR examples did not compile, each for a reason unrelated to what it
taught - so a reader met a broken file and could not tell, by reading it,
whether the language or the example was at fault. An example that does not
compile teaches the wrong thing about the language, which is worse than a
missing one.

So this checker asserts exactly two things, which is the least mechanism that
keeps the corpus trustworthy (DG-EX-C, option C2):

  * every example compiles;
  * every example then runs to a zero exit status.

Expected output belongs IN the example, as a trailing comment, matching the
convention `buchar_ai_guide.md` uses for its snippets: a reader sees what a
program should print without running it, and no second file has to be kept in
step with the first.

THERE ARE NO NEGATIVE EXAMPLES, and that is a decision about the corpus rather
than a gap in this checker. An example that fails on purpose - one that does not
compile, or that stops at run time to show a diagnostic - reads identically to
one that is simply broken, and a reader who cannot tell the two apart learns
nothing from either. A diagnostic worth demonstrating is demonstrated by a test
case under `tests/buchar/cases/`, where a golden says exactly what the compiler
must print. So there is no `expect_error` marker here: a failure is a failure.

Two optional markers:

  stdin.txt       fed to the program on standard input
  configs/*.txt   one run per file, with its results kept beside the example

An example needing no input still runs, with standard input already at
end-of-file rather than a terminal - never inherited, so a checker run cannot
block on a program waiting for a person.

CONFIG-DRIVEN RUNS, AND WHY THEIR RESULTS ARE TRACKED. A solver is not
demonstrated by one run. `examples/buchar/pde` ships a `configs/` directory per
example, and this checker runs the built executable once per file in it:

    main.exe configs/<name>.txt results/<name>.solution.txt results/<name>

with the working directory set to the EXAMPLE's own directory, so every path is
relative and nothing in the recorded output names a machine. The program writes
the numeric solution itself; this checker writes what the program printed beside
it, as `results/<name>.console.txt`, because BUCHAR text files carry numbers only
and a program cannot put a header line in a file it writes.

The third argument is a prefix, not a file. A program that draws its result
writes each figure as `<prefix>.<figure>.svg` and a film as
`<prefix>.film.html` (BUCHAR/7-18), so every file a config produces is named by
that config's stem and a reader - or the web page presenting the example - finds
them by it. A program that draws nothing ignores the argument.

`results/` is part of the example and is tracked, which is the point: a reader
studying what a solver does under a stiff parameter should not have to build and
run anything to see it. That makes re-runnability a contract rather than a
convenience - the same build over the same config must produce byte-identical
files, or every checker run would dirty the tree. Two things follow, and both are
enforced here rather than hoped for: the captured console is normalised to LF,
because a Windows executable prints CRLF while `savetxt` writes LF; and a config
file is compared before and after its run, because `fdm_settings` rewrites a
settings file it cannot parse, and a checker that silently repaired its own
tracked inputs would be worse than one that failed.

The no-argument run still happens first, from the build directory as before, so
the trailing `# Output:` comment in an example stays the thing a reader can
trust without running anything.

Usage:
    python tests/examples/check_examples.py --build <dev|stable>
    python tests/examples/check_examples.py                   # BUCLE_BUILD
    python tests/examples/check_examples.py --filter basic

Exit code 0 when every example passes. Compilation artifacts go under
`local/tmp/examples/` per repository policy; the only thing written into the
examples tree is `results/`, and only for an example that ships `configs/`.
"""

import argparse
import os
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

EXAMPLES = ROOT / "examples"
OUT_ROOT = ROOT / "local" / "tmp" / "examples"

# The language a main file belongs to is its extension, which is also how the
# corpus is browsed: a reader opening `main.bu` knows what they are reading.
LANGUAGE_OF = {".bu": "buchar", ".pas": "pascalli", ".bas": "bubas"}

COMPILE_TIMEOUT = 120
RUN_TIMEOUT = 60


class Example:
    """One example directory: its main file, its markers, and where it builds."""

    def __init__(self, main: pathlib.Path):
        self.main = main
        self.directory = main.parent
        self.language = LANGUAGE_OF[main.suffix]
        self.name = str(self.directory.relative_to(EXAMPLES)).replace(os.sep, "/")
        stdin_file = self.directory / "stdin.txt"
        self.stdin = stdin_file.read_bytes() if stdin_file.exists() else b""
        self.output_dir = OUT_ROOT / self.name.replace("/", os.sep)
        config_dir = self.directory / "configs"
        self.configs = (sorted(config_dir.glob("*.txt"))
                        if config_dir.is_dir() else [])
        self.results_dir = self.directory / "results"


def discover(selector):
    """Every directory holding a `main.<known extension>`, in path order.

    Discovery is by file rather than by a manifest, so adding an example is
    adding a directory - the property that lets a corpus grow without a
    registration step nobody remembers.
    """
    found = []
    for main in sorted(EXAMPLES.rglob("main.*")):
        if main.suffix not in LANGUAGE_OF or not main.is_file():
            continue
        example = Example(main)
        if selector is None or selector in example.name:
            found.append(example)
    return found


class Report:
    """Every outcome, so one run names every broken example rather than the first."""

    def __init__(self):
        self.passed = []
        self.failures = []

    def ok(self, example, detail):
        print("[ok]   %s  (%s)" % (example.name, detail))
        self.passed.append(example.name)

    def fail(self, example, reason, output=""):
        print("[FAIL] %s" % example.name)
        print("       " + reason)
        for line in output.strip().splitlines()[-12:]:
            print("       | " + line)
        self.failures.append(example.name)


def compile_example(bucle, example):
    """Compile to a native executable, from the repository root.

    `--emit exe` rather than `bucle run` deliberately: the JIT reports a
    teardown crash to a parent process as a clean exit, so an example that
    segfaulted on the way out would pass a checker built on it. A real
    executable run as its own process reports what a reader would see.

    The compiler runs from the repository root, so the standard library is
    found through the working-directory root with no options - the way a
    reader following examples/README.md runs it.
    """
    if example.output_dir.exists():
        shutil.rmtree(example.output_dir)
    example.output_dir.mkdir(parents=True, exist_ok=True)
    source = str(example.main.relative_to(ROOT)).replace(os.sep, "/")
    return subprocess.run(
        [bucle, "compile",
         "--language", example.language,
         "--emit", "exe",
         "--output-dir", str(example.output_dir),
         source],
        cwd=str(ROOT), capture_output=True, text=True, timeout=COMPILE_TIMEOUT)


def run_example(example):
    """Run the built executable from its own output directory.

    The working directory is the output directory rather than the repository
    root, so an example that writes a file writes it beside its own artifacts
    instead of into the tree a reader is browsing.
    """
    executable = example.output_dir / (example.main.stem + ".exe")
    if not executable.exists():
        executable = example.output_dir / example.main.stem
    if not executable.exists():
        return None, "the compiler reported success but emitted no executable"
    completed = subprocess.run(
        [str(executable)], cwd=str(example.output_dir),
        input=example.stdin, capture_output=True, timeout=RUN_TIMEOUT)
    return completed, None


def run_with_config(example, config):
    """Run the built executable once against one config, from the example itself.

    The working directory is the EXAMPLE's directory rather than the build
    directory, which is the whole reason the recorded output is portable: both
    arguments are then relative, so nothing in `results/` names a machine, a
    user or a checkout. The executable still lives under `local/tmp`.

    Returns (completed, problem). `problem` is a sentence when the run could not
    be trusted rather than when the program failed - the caller reports that.
    """
    executable = example.output_dir / (example.main.stem + ".exe")
    if not executable.exists():
        executable = example.output_dir / example.main.stem
    example.results_dir.mkdir(parents=True, exist_ok=True)

    stem = config.stem
    relative_config = "configs/" + config.name
    relative_solution = "results/" + stem + ".solution.txt"
    relative_prefix = "results/" + stem
    before = config.read_bytes()

    completed = subprocess.run(
        [str(executable), relative_config, relative_solution, relative_prefix],
        cwd=str(example.directory), input=example.stdin,
        capture_output=True, timeout=RUN_TIMEOUT)

    if config.read_bytes() != before:
        return completed, ("the run rewrote its own config, %s - a settings file"
                           " that cannot be parsed is replaced by the defaults,"
                           " so this one does not match what the example reads"
                           % relative_config)

    # A Windows executable prints CRLF and `savetxt` writes LF. Normalising here
    # keeps both tracked artifacts in one convention, and keeps a re-run from
    # dirtying the tree on a platform that prints the other one.
    console = completed.stdout.replace(b"\r\n", b"\n")
    (example.results_dir / (stem + ".console.txt")).write_bytes(console)
    return completed, None


def orphaned_results(example):
    """Result files no config explains any more, named so they can be removed.

    Not an error and not deleted here: `results/` is tracked, and a checker that
    removed tracked files it did not create would be a worse trade than a line
    of output a reader can act on.
    """
    if not example.results_dir.is_dir():
        return []
    # A config owns every file its prefix names - the solution, the console,
    # and whatever figures the program drew.
    stems = set(config.stem for config in example.configs)
    return sorted(f.name for f in example.results_dir.iterdir()
                  if f.is_file() and f.name.split(".", 1)[0] not in stems)


def describe_exit(status):
    """Name a crash status, because the number alone teaches nothing.

    A Windows crash arrives as a large unsigned exit status rather than a
    signal, so 3221225477 has to be spelled out; a reader who sees "access
    violation" knows what happened and one who sees the number does not.
    """
    named = {3221225477: "access violation (0xC0000005)",
             3221225725: "stack overflow (0xC00000FD)",
             3221226356: "heap corruption (0xC0000374)",
             3221225620: "abort (0xC0000409, stack check failure)",
             -11: "segmentation fault",
             -6: "abort"}.get(status)
    detail = "exit status %d" % status
    return detail + " - " + named if named else detail


def check(bucle, example, report):
    try:
        compiled = compile_example(bucle, example)
    except subprocess.TimeoutExpired:
        report.fail(example, "compilation did not finish in %ds" % COMPILE_TIMEOUT)
        return

    if compiled.returncode != 0:
        report.fail(example,
                    "compilation failed with " + describe_exit(compiled.returncode),
                    compiled.stdout + compiled.stderr)
        return

    try:
        completed, problem = run_example(example)
    except subprocess.TimeoutExpired:
        report.fail(example, "the program did not finish in %ds" % RUN_TIMEOUT)
        return
    if problem is not None:
        report.fail(example, problem)
        return

    if completed.returncode != 0:
        report.fail(example,
                    "the program failed: " + describe_exit(completed.returncode),
                    completed.stdout.decode("utf-8", "replace")
                    + completed.stderr.decode("utf-8", "replace"))
        return

    for config in example.configs:
        try:
            completed, problem = run_with_config(example, config)
        except subprocess.TimeoutExpired:
            report.fail(example, "config %s did not finish in %ds"
                        % (config.name, RUN_TIMEOUT))
            return
        if problem is not None:
            report.fail(example, problem)
            return
        if completed.returncode != 0:
            report.fail(example,
                        "config %s failed: " % config.name
                        + describe_exit(completed.returncode),
                        completed.stdout.decode("utf-8", "replace")
                        + completed.stderr.decode("utf-8", "replace"))
            return

    detail = "compiled and ran"
    if example.configs:
        detail += ", %d config%s" % (len(example.configs),
                                     "" if len(example.configs) == 1 else "s")
    report.ok(example, detail)
    for name in orphaned_results(example):
        print("       note: results/%s matches no config - remove it" % name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", choices=("dev", "stable"), default=None,
                        help="which release tree to test; BUCLE_BUILD otherwise")
    parser.add_argument("--filter", default=None,
                        help="only examples whose path contains this substring")
    args = parser.parse_args()
    if args.build:
        os.environ["BUCLE_BUILD"] = args.build

    bucle = bucle_locator.resolve_or_exit(root=ROOT)
    print("compiler: " + str(bucle))
    print("examples: " + str(EXAMPLES))

    examples = discover(args.filter)
    if not examples:
        print("\nerror: no examples found"
              + (" matching %r" % args.filter if args.filter else ""),
              file=sys.stderr)
        return 2
    print("found:    %d\n" % len(examples))

    OUT_ROOT.mkdir(parents=True, exist_ok=True)
    report = Report()
    language = None
    for example in examples:
        if example.language != language:
            language = example.language
            print("-- %s --" % language)
        check(bucle, example, report)

    print()
    if report.failures:
        print("FAILED (%d of %d): %s"
              % (len(report.failures), len(examples), ", ".join(report.failures)))
        return 1
    print("All %d examples passed." % len(report.passed))
    return 0


if __name__ == "__main__":
    sys.exit(main())
