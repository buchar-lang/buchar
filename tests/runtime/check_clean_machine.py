#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Validate that an installed compiler needs nothing but itself.

BUCLE/TOOLCHAIN T4, concept 16.1. The deployment claim this phase makes is
that `bucle.exe` plus the sysroot directory beside it is the whole product: no
Visual Studio, no Windows SDK, no LLVM on PATH, no `LIB`/`INCLUDE`, and no
absolute path baked in by the machine that built it. A developer machine is the
worst possible place to test that claim, because everything the compiler must
not need is installed and on PATH, and a dependency on any of it passes
silently.

This checker splits the claim into the part a developer machine *can* falsify
and the part only a clean machine can.

What runs anywhere
------------------
Every check runs the compiler as a **relocated copy** - `bucle.exe` and
`lib/targets/` copied out of the build tree - with a **scrubbed environment**:
`LIB`, `INCLUDE`, `VCToolsInstallDir`, `WindowsSdkDir` and
`UniversalCRTSdkDir` removed, and `PATH` cut to the two Windows system
directories. That last one is the substantive part. With PATH scrubbed, no
LLVM, Python, CMake or Ninja is reachable by name, so a compiler that shelled
out to any of them - or that needs a DLL from one of their directories - fails
here rather than on a user's machine. It is why this is worth running at all on
a machine where all four are installed.

Why the checks do not share one path
------------------------------------
Concept 16.1 asks for spaces and non-ASCII characters in paths, and the first
version of this file put both in one directory that every check then used.
That was a mistake worth recording: the non-ASCII half failed at the time, so
a single unwritable output directory made all nine checks fail and reported
one defect nine times while hiding whether anything else worked. Each property
now gets its own check and its own path, so one defect costs one failure.

That separation is still right, and the defect it isolated is gone.
BUCLE/TOOLCHAIN T4 made UTF-8 the process active code page through a manifest
applied to every shipped CLI (see the comment on `bucle_add_win_manifest` in
CMakeLists.txt), which closed the output-path half. Both non-ASCII checks pass.

BUCHAR/INSTALL-1 found this text still asserting the failure two phases later,
and two specifications had carried the claim forward from here - DG-INSTALL-1-F
was written to decide how an installer should cope with a defect that no longer
existed. Prose in a test script is not checked by anything, so it outlives what
it describes. Keep this paragraph honest, or delete it; do not leave it stale.

What is NOT checked here is the directory the compiler is installed in. Both
checks below use a non-ASCII *working* path against a compiler on an ASCII one,
and that is exactly the gap the stale claim hid. BUCHAR/INSTALL-1 measured the
install-directory case by hand and it works; asserting it belongs to the image
audit, which is where a relocated install is already being built.

What only a clean machine can answer
------------------------------------
A scrubbed PATH proves nothing is found *by name*; it cannot prove nothing is
found by absolute path, because `C:\\Program Files\\Microsoft Visual Studio`
still exists on the disk running this. Only an image where those directories
are absent closes that, which is what Windows Sandbox is for. The last check
reports that gap by name instead of pretending to cover it, and
`--clean-machine` turns the report into an assertion for the run inside
Sandbox.

Running it in Windows Sandbox
-----------------------------
Copy this file, the compiler directory (`bucle.exe` and `lib/`), and one
BUCHAR source into the sandbox. Python is needed to run this script and is
itself one of the things the last check wants absent, so run it from outside
the compiler's own directory:

    python check_clean_machine.py --clean-machine \\
        --compiler <dir>\\bucle.exe --fixture <dir>\\main.bu

Usage:
    python tests/runtime/check_clean_machine.py [--keep]
    python tests/runtime/check_clean_machine.py --clean-machine

Exit code 0 when every check that can run here passes. The relocated copies go
under local/tmp/ per repository artifact policy; the real build tree is never
written to.
"""

import argparse
import json
import os
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

# bucle_locator lives in the repository. Running inside Sandbox means running
# without one, so --compiler has to work when the import cannot.
try:
    sys.path.insert(0, str(ROOT / "tests" / "harness"))
    import bucle_locator
except ImportError:  # pragma: no cover - the Sandbox case
    bucle_locator = None

OUT_ROOT = ROOT / "local" / "tmp" / "clean_machine"

# The install directory name carries a space: concept 16.1 asks for one, and a
# space is supported, so it belongs in the path every check uses. Non-ASCII is
# NOT here - it has a check of its own, kept separate for the reason the module
# docstring gives. It no longer fails; the separation stays because a property
# with its own check reports its own failure.
RELOCATED_DIR = "installed program"
WORK_DIR = "clean machine work"
NON_ASCII_DIR = "výstup ěščř"

# The sysroot ships here, relative to the executable (kTargetSysrootRelDir).
SYSROOT_REL = pathlib.Path("lib/targets/x86_64-windows-ucrt")
MANIFEST = "toolchain.json"

# The C++ runtime the compiler is dynamically linked against. These are not
# packaged beside the executable today, which is what the relocation check
# reports; they are named here so that, when it fails, the remaining checks can
# still run against a copy with them added rather than collapsing.
RUNTIME_DLLS = ("libc++.dll", "libunwind.dll")

# Cleared for every child process. Concept 16.1's list; a compiler that needs
# any of them is reading the build machine's Visual Studio installation.
SCRUBBED_VARS = ("LIB", "INCLUDE", "VCToolsInstallDir", "WindowsSdkDir",
                 "UniversalCRTSdkDir", "CL", "_CL_", "LIBPATH")

# What the last check wants absent. `python` is here even though this script
# needs it: the compiler must not need it, and inside Sandbox this script runs
# from outside the compiler's directory.
HOST_TOOLS = ("cl", "link", "clang", "clang-cl", "lld-link", "llvm-nm",
              "python", "cmake", "ninja")

# Two lines of BUCHAR, no stdin, one line of stdout.
FIXTURE = pathlib.Path("tests/buchar/cases/compile/t01_hello_int/main.bu")
FIXTURE_GOLDEN = pathlib.Path(
    "tests/buchar/cases/compile/t01_hello_int/expected.stdout.txt")
FIXTURE_EXPECT = "42"

EMIT_KINDS = ("ll", "bc", "obj", "exe")

# STATUS_DLL_NOT_FOUND. A process that cannot resolve an import never reaches
# main, so there is no diagnostic to read - only this code.
_DLL_NOT_FOUND = 0xC0000135


def scrubbed_environment(extra_path: pathlib.Path | None = None) -> dict:
    """The child environment: no toolchain variables, PATH cut to the OS."""
    env = {key: value for key, value in os.environ.items()
           if key.upper() not in {v.upper() for v in SCRUBBED_VARS}}
    system_root = env.get("SystemRoot", r"C:\Windows")
    entries = [str(pathlib.Path(system_root) / "System32"), system_root]
    if extra_path:
        entries.append(str(extra_path))
    env["PATH"] = os.pathsep.join(entries)
    return env


def run(command: list, env: dict, cwd: pathlib.Path | None = None):
    """Run a child process, decoding output defensively.

    Diagnostics are ASCII by policy but carry paths, and some of these paths
    are deliberately not ASCII, so a strict decode is the wrong default.
    """
    done = subprocess.run([str(c) for c in command], capture_output=True,
                          env=env, cwd=str(cwd) if cwd else None)
    return (done.returncode,
            done.stdout.decode("utf-8", errors="replace"),
            done.stderr.decode("utf-8", errors="replace"))


def relocate(source_exe: pathlib.Path, destination: pathlib.Path) -> pathlib.Path:
    """Copy the executable and its sysroot to a path of our choosing."""
    destination.mkdir(parents=True, exist_ok=True)
    target_exe = destination / source_exe.name
    shutil.copy2(source_exe, target_exe)
    source_sysroot = source_exe.parent / SYSROOT_REL
    if not source_sysroot.is_dir():
        raise SystemExit(
            f"no target sysroot at {source_sysroot}; the install is incomplete "
            f"(configure BUCLE_TARGET_SYSROOT_SOURCE and rebuild)")
    shutil.copytree(source_sysroot, target_exe.parent / SYSROOT_REL,
                    dirs_exist_ok=True)
    return target_exe


def _find_on_ambient_path(name: str) -> pathlib.Path | None:
    """Where an unscrubbed PATH would find a DLL. Used only to keep going."""
    for entry in os.environ.get("PATH", "").split(os.pathsep):
        if not entry:
            continue
        candidate = pathlib.Path(entry) / name
        if candidate.is_file():
            return candidate
    return None


def check_environment(clean_machine: bool) -> list:
    """The toolchain variables are cleared, and on a clean machine unset."""
    present = sorted(name for name in SCRUBBED_VARS if os.environ.get(name))
    if clean_machine and present:
        return [f"the ambient environment still sets {', '.join(present)}; "
                f"a clean machine has none of them set"]
    if present:
        print(f"[ok] environment: {', '.join(present)} set here and cleared "
              f"for every child process below")
    else:
        print("[ok] environment: no toolchain variables set at all")
    return []


def check_relocation(source_exe: pathlib.Path, install: pathlib.Path):
    """The relocated install starts with nothing but the OS on PATH.

    Returns (executable to use for the remaining checks, failures). When the
    install is not self-contained the remaining checks would all fail for one
    reason, so the runtime DLLs are copied in and the rest of the gate still
    runs - reported, not hidden.
    """
    exe = relocate(source_exe, install)
    env = scrubbed_environment()
    code, out, err = run([exe], env)
    if code == 0:
        print(f"[ok] relocation: the install runs from {install.name} with "
              f"PATH cut to the system directories")
        return exe, env, []

    detail = (f"exit {code:#x} (STATUS_DLL_NOT_FOUND)"
              if (code & 0xFFFFFFFF) == _DLL_NOT_FOUND else
              f"exit {code}: {(err or out).strip()[:200]}")
    copied = []
    for name in RUNTIME_DLLS:
        beside = source_exe.parent / name
        found = beside if beside.is_file() else _find_on_ambient_path(name)
        if found:
            shutil.copy2(found, exe.parent / name)
            copied.append(f"{name} (from {found.parent})")
    recheck, _, _ = run([exe], scrubbed_environment())
    failure = (
        f"the installed compiler is not self-contained: a relocated copy of "
        f"{source_exe.name} and its sysroot does not start with PATH cut to "
        f"the system directories - {detail}. It needs "
        f"{', '.join(RUNTIME_DLLS)}, which the build does not package beside "
        f"the executable; they are found only because the LLVM-MinGW "
        f"toolchain directory is on a developer's PATH. On a machine without "
        f"that toolchain the compiler does not start at all.")
    if recheck == 0 and copied:
        print(f"[!!] relocation FAILED; continuing with {', '.join(copied)} "
              f"copied in so the remaining checks still report")
    return exe, scrubbed_environment(), [failure]


def check_startup(exe: pathlib.Path, env: dict) -> list:
    """The compiler starts and answers for help.

    Two invocations, because they fail differently. A bare run is startup: it
    loads the process and prints the banner. `compile --help` then reaches the
    command table. Help is per-command here - a bare `--help` is an unknown
    command and exits 2 by design - so asking for it that way would report a
    defect that is not one.
    """
    failures = []
    for label, arguments in (("startup", []),
                             ("compile --help", ["compile", "--help"])):
        code, out, err = run([exe] + arguments, env)
        text = out + err
        if code != 0 or not text.strip():
            failures.append(
                f"{label} failed (exit {code}): "
                f"{text.strip()[:300] or 'no output at all'}")
        else:
            print(f"[ok] {label}: {len(text.splitlines())} lines, exit {code}")
    return failures


def check_emission(exe: pathlib.Path, env: dict, work: pathlib.Path,
                   source: pathlib.Path) -> list:
    """Every emit kind is produced, into a path containing a space."""
    failures = []
    for kind in EMIT_KINDS:
        out_dir = work / f"emit {kind}"
        code, out, err = run(
            [exe, "compile", "--language", "buchar", "--mode", "hardcoded",
             "--emit", kind, "--output-dir", out_dir, source], env)
        produced = (sorted(p.name for p in out_dir.glob("*"))
                    if out_dir.is_dir() else [])
        if code != 0 or not produced:
            failures.append(
                f"--emit {kind} failed into a path containing a space "
                f"(exit {code}): {(err or out).strip()[:300]}")
        else:
            print(f"[ok] emission: --emit {kind} -> {', '.join(produced)}")
    return failures


def check_execution(exe: pathlib.Path, env: dict, work: pathlib.Path,
                    expect: str) -> list:
    """The emitted program runs and prints what the corpus expects."""
    program = work / "emit exe" / (FIXTURE.stem + ".exe")
    if not program.exists():
        return [f"no program to execute at {program}; --emit exe did not run"]
    code, out, err = run([program], env, cwd=work)
    got = out.strip().replace("\r\n", "\n")
    if code != 0:
        return [f"the emitted program exited {code}: "
                f"{(err or out).strip()[:300]}"]
    if got != expect:
        return [f"the emitted program printed {got!r}, expected {expect!r}"]
    print(f"[ok] execution: the emitted program printed {got!r} from a "
          f"relocated install")
    return []


def check_non_ascii_path(exe: pathlib.Path, env: dict, work: pathlib.Path,
                         source: pathlib.Path) -> list:
    """Concept 16.1: a path with non-ASCII characters in it.

    Its own check because input and output were not the same question: reading
    a source through a non-ASCII path always worked, writing an artifact to one
    did not, until T4's UTF-8 active-code-page manifest closed the second half.
    Both pass now, and both stay: this is the regression gate for a property a
    release depends on, and the failure it once reported is the reason the
    output side is asserted at all.
    """
    failures = []
    out_dir = work / NON_ASCII_DIR / "emit"
    code, out, err = run(
        [exe, "compile", "--language", "buchar", "--mode", "hardcoded",
         "--emit", "ll", "--output-dir", out_dir, source], env)
    if code != 0 or not out_dir.is_dir() or not any(out_dir.glob("*")):
        failures.append(
            f"emitting into a path with non-ASCII characters "
            f"({NON_ASCII_DIR!r}) failed (exit {code}): "
            f"{(err or out).strip()[:200]} - this passes today; look first at "
            f"whether the UTF-8 active-code-page manifest still reaches this "
            f"binary (bucle_add_win_manifest in CMakeLists.txt), because "
            f"without it argv arrives ANSI and LLVM's file API requires UTF-8")
    else:
        print(f"[ok] non-ASCII output path: --emit ll into {NON_ASCII_DIR!r}")

    # The input side, which works, checked so a future fix to the output side
    # cannot quietly break it.
    source_dir = work / NON_ASCII_DIR / "zdroj"
    source_dir.mkdir(parents=True, exist_ok=True)
    copied_source = source_dir / source.name
    shutil.copy2(source, copied_source)
    ascii_out = work / "from non-ascii source"
    code, out, err = run(
        [exe, "compile", "--language", "buchar", "--mode", "hardcoded",
         "--emit", "ll", "--output-dir", ascii_out, copied_source], env)
    if code != 0:
        failures.append(
            f"reading a source through a path with non-ASCII characters "
            f"failed (exit {code}): {(err or out).strip()[:200]}")
    else:
        print(f"[ok] non-ASCII source path: read through {NON_ASCII_DIR!r}")
    return failures


def _break_sysroot(exe: pathlib.Path, how: str) -> str:
    """Damage one copy's sysroot the way a broken install would be damaged."""
    sysroot = exe.parent / SYSROOT_REL
    manifest = sysroot / MANIFEST
    if how == "missing directory":
        shutil.rmtree(sysroot)
        return "target sysroot not found"
    if how == "corrupt manifest":
        manifest.write_text("{ this is not json", encoding="utf-8")
        return "is corrupt"
    if how == "manifest missing a field":
        data = json.loads(manifest.read_text(encoding="utf-8"))
        del data["startupObjects"]
        manifest.write_text(json.dumps(data), encoding="utf-8")
        return "missing a required field"
    if how == "missing startup object":
        (sysroot / "crt" / "crt2.o").unlink()
        return "startup object missing"
    raise AssertionError(how)


def check_sysroot_diagnostics(source_exe: pathlib.Path, env: dict,
                             work: pathlib.Path, source: pathlib.Path,
                             carry_dlls: bool) -> list:
    """A missing or corrupt sysroot produces a diagnostic, not a crash.

    The spec is explicit that this gate exercises the path rather than adding
    one - `linkObjects()` already produces these diagnostics - and the point
    of exercising it is that a developer machine has a second toolchain to
    fall back to and a clean one does not. Each variant gets its own copy,
    because the first of them deletes the sysroot.
    """
    failures = []
    for index, how in enumerate(("missing directory", "corrupt manifest",
                                 "manifest missing a field",
                                 "missing startup object")):
        install = work / f"broken {index}" / RELOCATED_DIR
        exe = relocate(source_exe, install)
        if carry_dlls:
            for name in RUNTIME_DLLS:
                found = (source_exe.parent / name)
                if not found.is_file():
                    found = _find_on_ambient_path(name)
                if found:
                    shutil.copy2(found, exe.parent / name)
        expected = _break_sysroot(exe, how)
        code, out, err = run(
            [exe, "compile", "--language", "buchar", "--mode", "hardcoded",
             "--emit", "exe", "--output-dir", install / "out", source], env)
        text = out + err
        if code == 0:
            failures.append(
                f"a sysroot with a {how} still linked successfully; a broken "
                f"install must not produce a program")
        elif expected not in text:
            failures.append(
                f"a sysroot with a {how} did not produce the expected "
                f"diagnostic (wanted {expected!r}), got: {text.strip()[:300]}")
        else:
            print(f"[ok] sysroot {how}: diagnosed, exit {code}")
    return failures


def check_host_tools(clean_machine: bool) -> list:
    """The part only a clean machine answers."""
    present = sorted(tool for tool in HOST_TOOLS
                     if shutil.which(tool) or shutil.which(tool + ".exe"))
    if clean_machine:
        if present:
            return [f"these host tools are still on PATH: {', '.join(present)}; "
                    f"a clean machine has none of them"]
        print(f"[ok] host tools: none of {', '.join(HOST_TOOLS)} is present")
        return []
    print(f"[SKIP] host-tool absence: {', '.join(present) or 'none'} present "
          f"on this machine, so absence cannot be validated here. Every check "
          f"above ran with PATH cut to the system directories, which proves "
          f"the compiler reaches none of them BY NAME; proving it reaches none "
          f"of them by absolute path needs an image where they are not "
          f"installed. Re-run inside Windows Sandbox with --clean-machine.")
    return []


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Validate that an installed compiler needs nothing but itself.")
    parser.add_argument("--compiler", type=pathlib.Path,
                        help="the executable to validate; defaults to the "
                             "build tree bucle_locator selects")
    parser.add_argument("--fixture", type=pathlib.Path,
                        help="a BUCHAR source printing 42; defaults to the "
                             "repository's t01_hello_int")
    parser.add_argument("--clean-machine", action="store_true",
                        help="assert the host tools and toolchain variables "
                             "are absent, for a run inside Windows Sandbox")
    parser.add_argument("--keep", action="store_true",
                        help="keep the relocated copies for inspection")
    parser.add_argument("--out", type=pathlib.Path,
                        help="where to put the relocated copies; defaults to "
                             "local/tmp/clean_machine under the repository")
    args = parser.parse_args()

    # This checker deliberately puts non-ASCII in its paths and then prints
    # them, and a Windows console is routinely a legacy code page - cp1250 on
    # the machine this was written on - which raises rather than substituting.
    # Replacing is the right failure here: the check is about whether the
    # compiler handled the path, not whether the console can spell it.
    for stream in (sys.stdout, sys.stderr):
        try:
            stream.reconfigure(errors="replace")
        except (AttributeError, OSError):
            pass

    if args.compiler:
        source_exe = args.compiler.resolve()
        if not source_exe.is_file():
            raise SystemExit(f"no executable at {source_exe}")
    elif bucle_locator is None:
        raise SystemExit("--compiler is required outside the repository")
    else:
        source_exe = pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))
    print(f"compiler: {source_exe}")

    source = (args.fixture.resolve() if args.fixture else ROOT / FIXTURE)
    if not source.is_file():
        raise SystemExit(f"fixture missing: {source}")
    golden = ROOT / FIXTURE_GOLDEN
    expect = (golden.read_text(encoding="utf-8").strip()
              if args.fixture is None and golden.is_file() else FIXTURE_EXPECT)

    out_root = args.out.resolve() if args.out else OUT_ROOT
    if out_root.exists():
        shutil.rmtree(out_root, ignore_errors=True)
    work = out_root / WORK_DIR
    work.mkdir(parents=True, exist_ok=True)

    failures = check_environment(args.clean_machine)
    exe, env, relocation_failures = check_relocation(
        source_exe, work / RELOCATED_DIR)
    failures += relocation_failures
    carry_dlls = bool(relocation_failures)

    failures += check_startup(exe, env)
    failures += check_emission(exe, env, work, source)
    failures += check_execution(exe, env, work, expect)
    failures += check_non_ascii_path(exe, env, work, source)
    failures += check_sysroot_diagnostics(source_exe, env, work, source,
                                          carry_dlls)
    failures += check_host_tools(args.clean_machine)

    if not args.keep and out_root.exists():
        shutil.rmtree(out_root, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nthe installed compiler needs nothing but itself"
          + ("" if args.clean_machine else
             " (host-tool absence not validated here - see the SKIP above)"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
