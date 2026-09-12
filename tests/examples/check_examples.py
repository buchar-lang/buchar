#!/usr/bin/env python3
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
convention `language_ai_guide.md` uses for its snippets: a reader sees what a
program should print without running it, and no second file has to be kept in
step with the first.

THERE ARE NO NEGATIVE EXAMPLES, and that is a decision about the corpus rather
than a gap in this checker. An example that fails on purpose - one that does not
compile, or that stops at run time to show a diagnostic - reads identically to
one that is simply broken, and a reader who cannot tell the two apart learns
nothing from either. A diagnostic worth demonstrating is demonstrated by a test
case under `tests/buchar/cases/`, where a golden says exactly what the compiler
must print. So there is no `expect_error` marker here: a failure is a failure.

The one marker, and it is optional:

  stdin.txt       fed to the program on standard input

An example needing no input still runs, with standard input already at
end-of-file rather than a terminal - never inherited, so a checker run cannot
block on a program waiting for a person.

Usage:
    python tests/examples/check_examples.py --build <dev|stable>
    python tests/examples/check_examples.py                   # BUCLE_BUILD
    python tests/examples/check_examples.py --filter basic

Exit code 0 when every example passes. Compilation artifacts go under
`local/tmp/examples/` per repository policy; nothing is written into the
examples tree or a build tree.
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

    report.ok(example, "compiled and ran")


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
