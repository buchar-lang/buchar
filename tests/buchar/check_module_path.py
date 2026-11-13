#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCLE/MODPATH-1: where an imported module is looked for.

WHY THIS IS ITS OWN ENTRY POINT rather than tNNN cases. Root discovery is a
property of the process a compiler runs in - its working directory and its
environment - and the compile harness pins the working directory to the
repository root for every case. The corpus keeps the case that belongs there:
t1052_module_path_stdlib_import resolves the standard library with no -I and no
BUCLE_MODULE_PATH, which is the working-directory root.

Every hardcoded lane runs the compiler from a directory with no
languages/buchar/stdlib/ beneath it, so none of them can pass by accident
through that root. Dynamic lanes run from the repository root instead, because
dynamic mode reads its semantic package through a working-directory-relative
manifest path, which is outside this phase. They still prove the roots reach
the dynamic pipeline: the probe libraries live outside the repository's
standard library, so only -I or BUCLE_MODULE_PATH can supply them.

  -I             a module resolves through -I, by `compile --emit exe` and by
                 `run`, in hardcoded and dynamic mode.
  environment    the same module resolves through BUCLE_MODULE_PATH.
  order          two -I roots both holding the module: the first wins, in
                 either order; -I outranks BUCLE_MODULE_PATH.
  list           one -I carrying a path-separator list keeps list order.
  languages-dir  --languages-dir supplies the standard library.
  not found      `module not found` names every directory it tried, in order.
  cut CLI        `buchar compile --emit exe` and `buchar run` take the same -I
                 and --module-path as the fused CLI (CLI/HELP-FIX-1).

Usage:
    python tests/buchar/check_module_path.py --build <dev|stable>
    python tests/buchar/check_module_path.py            # BUCLE_BUILD

Exit code 0 when every lane passes. Artifacts go under local/tmp/ per
repository policy.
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

OUT_ROOT = ROOT / "local" / "tmp" / "module_path"
GRAMMAR = ROOT / "languages" / "buchar" / "grammar" / "buchar.bg"
ENV_MODULE_PATH = "BUCLE_MODULE_PATH"
TIMEOUT = 300

# Two roots holding the same module path; the value printed says which one the
# compiler took.
MODULE_TEXT = """module mp_probe.origin;

def origin() -> int:
    return %d;
::
"""

PROGRAM_TEXT = """import mp_probe.origin;

print(origin());
"""

MISSING_TEXT = """import mp_probe.missing;

print(1);
"""

STDLIB_TEXT = """import physics.units.si_units;

print(1);
"""


class Audit:
    def __init__(self, bucle):
        self.bucle = bucle
        self.failures = []

    def check(self, lane, ok, detail=""):
        print("[%s] %s" % ("PASS" if ok else "FAIL", lane))
        if not ok:
            for line in detail.strip().splitlines()[-15:]:
                print("       | " + line)
            self.failures.append(lane)

    def invoke(self, args, env_extra=None, cwd=None, executable=None):
        env = dict(os.environ)
        env.pop(ENV_MODULE_PATH, None)
        if env_extra:
            env.update(env_extra)
        if cwd is None:
            cwd = ROOT if "dynamic" in args else ELSEWHERE
        executable = executable or self.bucle
        return subprocess.run([str(executable)] + [str(a) for a in args],
                              capture_output=True, text=True, timeout=TIMEOUT,
                              cwd=str(cwd), env=env)


def mode_args(mode):
    args = ["--mode", mode, "--language", "buchar"]
    if mode == "dynamic":
        args += ["--syntax", GRAMMAR]
    return args


def stage():
    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    for name, value in (("lib_a", 1), ("lib_b", 2)):
        module = OUT_ROOT / name / "mp_probe" / "origin.bu"
        module.parent.mkdir(parents=True)
        module.write_text(MODULE_TEXT % value, encoding="utf-8")
    program = OUT_ROOT / "program"
    program.mkdir()
    (program / "main.bu").write_text(PROGRAM_TEXT, encoding="utf-8")
    (program / "missing.bu").write_text(MISSING_TEXT, encoding="utf-8")
    (program / "stdlib.bu").write_text(STDLIB_TEXT, encoding="utf-8")
    ELSEWHERE.mkdir()


ELSEWHERE = OUT_ROOT / "elsewhere"
LIB_A = OUT_ROOT / "lib_a"
LIB_B = OUT_ROOT / "lib_b"
MAIN = OUT_ROOT / "program" / "main.bu"


def prints(result, expected):
    return result.returncode == 0 and result.stdout.strip().endswith(expected)


def report(result):
    return "rc=%d\n%s%s" % (result.returncode, result.stdout, result.stderr)


def lane_include(audit):
    for mode in ("hardcoded", "dynamic"):
        out = OUT_ROOT / ("exe_" + mode)
        compiled = audit.invoke(["compile"] + mode_args(mode)
                                + ["--emit", "exe", "--output-dir", out,
                                   "-I", LIB_A, MAIN])
        ok = compiled.returncode == 0 and (out / "main.exe").is_file()
        executed = None
        if ok:
            executed = subprocess.run([str(out / "main.exe")], capture_output=True,
                                      text=True, timeout=TIMEOUT, cwd=str(out))
            ok = executed.returncode == 0 and executed.stdout.strip() == "1"
        audit.check("-I, compile --emit exe, " + mode, ok,
                    report(executed if executed else compiled))

        ran = audit.invoke(["run"] + mode_args(mode) + ["-I", LIB_A, MAIN])
        audit.check("-I, run, " + mode, prints(ran, "1"), report(ran))

    long_form = audit.invoke(["run"] + mode_args("hardcoded")
                             + ["--module-path", LIB_A, MAIN])
    audit.check("--module-path spelling", prints(long_form, "1"), report(long_form))


def lane_environment(audit):
    for mode in ("hardcoded", "dynamic"):
        ran = audit.invoke(["run"] + mode_args(mode) + [MAIN],
                           env_extra={ENV_MODULE_PATH: str(LIB_A)})
        audit.check("BUCLE_MODULE_PATH, " + mode, prints(ran, "1"), report(ran))

    listed = audit.invoke(["run"] + mode_args("hardcoded") + [MAIN],
                          env_extra={ENV_MODULE_PATH:
                                     str(LIB_B) + os.pathsep + str(LIB_A)})
    audit.check("BUCLE_MODULE_PATH list order", prints(listed, "2"), report(listed))


def lane_order(audit):
    ab = audit.invoke(["run"] + mode_args("hardcoded") + ["-I", LIB_A, "-I", LIB_B, MAIN])
    audit.check("first -I wins (a, b)", prints(ab, "1"), report(ab))
    ba = audit.invoke(["run"] + mode_args("hardcoded") + ["-I", LIB_B, "-I", LIB_A, MAIN])
    audit.check("first -I wins (b, a)", prints(ba, "2"), report(ba))
    over = audit.invoke(["run"] + mode_args("hardcoded") + ["-I", LIB_B, MAIN],
                        env_extra={ENV_MODULE_PATH: str(LIB_A)})
    audit.check("-I outranks BUCLE_MODULE_PATH", prints(over, "2"), report(over))


def lane_list(audit):
    for first, expected in ((LIB_B, "2"), (LIB_A, "1")):
        second = LIB_A if first == LIB_B else LIB_B
        ran = audit.invoke(["run"] + mode_args("hardcoded")
                           + ["-I", str(first) + os.pathsep + str(second), MAIN])
        audit.check("one -I carrying a list, %s first" % first.name,
                    prints(ran, expected), report(ran))


def lane_languages_dir(audit):
    stdlib = OUT_ROOT / "program" / "stdlib.bu"
    without = audit.invoke(["run"] + mode_args("hardcoded") + [stdlib])
    audit.check("no standard library from an unrelated directory",
                without.returncode != 0
                and "module not found: physics.units.si_units" in without.stderr + without.stdout,
                report(without))
    ran = audit.invoke(["run"] + mode_args("hardcoded")
                       + ["--languages-dir", ROOT / "languages", stdlib])
    audit.check("--languages-dir supplies the standard library",
                prints(ran, "1"), report(ran))


def lane_not_found(audit):
    for mode in ("hardcoded", "dynamic"):
        missing = OUT_ROOT / "program" / "missing.bu"
        expected = [str(OUT_ROOT / "program"), str(LIB_A), str(LIB_B)]
        if mode == "hardcoded":
            args = ["-I", LIB_A, "--languages-dir", ROOT / "languages", missing]
            expected += [str(ROOT / "languages" / "buchar" / "stdlib"),
                         str(ELSEWHERE / "languages" / "buchar" / "stdlib")]
        else:
            # Run from the repository root, whose working-directory root is the
            # last entry; --languages-dir would name the same directory.
            args = ["-I", LIB_A, missing]
            expected += [str(ROOT / "languages" / "buchar" / "stdlib")]
        ran = audit.invoke(["run"] + mode_args(mode) + args,
                           env_extra={ENV_MODULE_PATH: str(LIB_B)})
        text = ran.stdout + ran.stderr
        line = next((l for l in text.splitlines()
                     if "module not found: mp_probe.missing (searched: " in l), "")
        positions = [line.find(path) for path in expected]
        ok = (ran.returncode != 0 and line != "" and -1 not in positions
              and positions == sorted(positions))
        audit.check("module not found names every root in order, " + mode, ok,
                    report(ran) + "\nexpected, in order:\n" + "\n".join(expected))


def lane_cut_cli(audit):
    bindir = pathlib.Path(audit.bucle).parent
    buchar = next((c for c in (bindir / "buchar.exe", bindir / "buchar")
                   if c.is_file()), None)
    if buchar is None:
        print("[SKIP] cut CLI: no buchar beside %s" % audit.bucle)
        return
    out = OUT_ROOT / "exe_cut_cli"
    compiled = audit.invoke(["compile", "--emit", "exe", "--output-dir", out,
                             "-I", LIB_A, MAIN], executable=buchar)
    ok = compiled.returncode == 0 and (out / "main.exe").is_file()
    executed = None
    if ok:
        executed = subprocess.run([str(out / "main.exe")], capture_output=True,
                                  text=True, timeout=TIMEOUT, cwd=str(out))
        ok = executed.returncode == 0 and executed.stdout.strip() == "1"
    audit.check("buchar compile --emit exe -I", ok,
                report(executed if executed else compiled))

    ran = audit.invoke(["run", "-I", LIB_A, MAIN], executable=buchar)
    audit.check("buchar run -I", prints(ran, "1"), report(ran))
    long_form = audit.invoke(["run", "--module-path", LIB_B, MAIN], executable=buchar)
    audit.check("buchar run --module-path", prints(long_form, "2"), report(long_form))


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--build", choices=bucle_locator.PRESETS)
    args = parser.parse_args()
    bucle = bucle_locator.resolve_or_exit(args.build, root=ROOT)

    stage()
    audit = Audit(bucle)
    lane_include(audit)
    lane_environment(audit)
    lane_order(audit)
    lane_list(audit)
    lane_languages_dir(audit)
    lane_not_found(audit)
    lane_cut_cli(audit)

    if audit.failures:
        print("\n%d lane(s) failed: %s" % (len(audit.failures), ", ".join(audit.failures)))
        return 1
    print("\nAll module-path lanes passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
