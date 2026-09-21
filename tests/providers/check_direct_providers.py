#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the BUCHAR/7-2D external direct-solver provider registry.

WHY THIS IS ITS OWN ENTRY POINT rather than a set of tNNN cases. Everything
7-2D has to prove is a property of the ENVIRONMENT a program runs in - which
directory it was started from, what %PATH% held, where a pack sat relative to
the executable, whether a configured path was set - and the BUCHAR compile
harness deliberately controls none of those per case: it compiles into a
per-case directory and runs from it. A harness feature for it would widen
shared infrastructure for one phase's needs, and the two negatives that matter
most (the working directory and %PATH%) still would not fit the per-case model.

So the lanes live here, and the corpus keeps the case that belongs there:
t983_direct_provider_policy already proves what every ordinary run sees, which
is a machine with no pack installed.

What is audited, in the order the phase specifies:

  D3 discovery   the configured absolute path and the executable-relative pack
                 are found; the working directory, %PATH% and a pack beside a
                 DIFFERENT executable are not.
  D4 fixtures    every fixture produces its specified structured status: a
                 wrong ABI version, a wrong structure size, a hole in the
                 table, a capability advertised and declined, a failure inside
                 each lifecycle phase, a provider that leaks, a library that is
                 not a provider, and a file that is not a library.
  D5 policy      dfp_auto reaches a provider when one is usable and a native
                 backend otherwise, never the dense reference;
                 dfp_external_required distinguishes the three refusals and
                 never falls back; dfp_native is unaffected by all of it.
  lifetime       a module stays mapped while a factor derived from it is alive,
                 proven from both sides - the solve succeeds after its analysis
                 is gone, and the fixture's own trace log shows `detach` after
                 `release_factor`.
  hygiene        --heaptrc reports a balanced heap and --fault-alloc finds no
                 allocation whose failure leaves a resource or a module behind.
  independence   a generated EXE with no pack runs on the native solver, and
                 imports no provider at static link time.

BUCHAR/7-2E adds three lanes:

  dependency     a provider whose numerical core is a SEPARATE library beside
                 it, which is the shape every pack shipping a vendor runtime
                 has. Both modules are repository-owned, so the lane runs with
                 no vendor SDK - and it is what proves that the loader's safe
                 search resolves a DEPENDENCY from the provider's own directory
                 while still refusing the working directory and %PATH%.
  E4 oracle      the native sparse LU and SuperLU solve the same 10000-unknown
                 system and are compared on ||A x - b||, at a size the dense
                 reference cannot reach. Both value sets of one analysis are
                 solved, so the comparison covers refactorization.
  E5 pack        the adapter exports exactly one symbol and imports no
                 third-party library, MC64 is absent from it, the documented
                 pack layout loads through a subdirectory in the index,
                 relocating the pack changes nothing, and the manifest the
                 build script generated matches the bytes shipped beside it.

Both SKIP VISIBLY when no adapter has been built, which is every machine where
nobody asked for SuperLU. A skip is printed per lane and again in the summary,
and never changes the exit code - the point being that an optional oracle whose
absence looked like success would stop being run.

Usage:
    python tests/providers/check_direct_providers.py --build <dev|stable>
    python tests/providers/check_direct_providers.py            # BUCLE_BUILD

Exit code 0 when every lane passes. Artifacts go under local/tmp/ per
repository policy; nothing is written into a build tree.
"""

import argparse
import hashlib
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

PROBES = ROOT / "tests" / "providers" / "probes"
OUT_ROOT = ROOT / "local" / "tmp" / "direct_providers"
TIMEOUT = 30

# The pack layout a real application ships, in miniature. `direct_v1.index` is
# what makes a library a candidate: discovery reads the packager's list rather
# than whatever DLL is lying about, which is the same reason %PATH% is refused.
PACK_DIR = "providers"
INDEX_NAME = "direct_v1.index"

ENV_PROVIDER = "BUCHAR_DIRECT_PROVIDER"
ENV_LOG = "BUCHAR_DIRECT_FIXTURE_LOG"

# The two instrumentation regimes' own vocabulary, matching tests/harness.
HEAPTRC_PREFIX = "HEAPTRC:"
HEAPTRC_LEAK = "HEAPTRC: memory leak:"
FAULTALLOC_RE = re.compile(r"^FAULTALLOC: (\d+) allocation\(s\)", re.MULTILINE)
RUNTIME_ERROR_RE = re.compile(r"^runtime error: .*$", re.MULTILINE)

# One compile and one run per allocation is two orders of magnitude more process
# creation than any other lane here, so the sweep is capped. The cap is a
# diagnostic rather than a silent truncation: it is printed when it bites.
MAX_FAULT_SWEEP = 80

# numerical_status ordinals, from stdlib/sparse.bu. Named here because a lane
# asserting `6` says nothing and a lane asserting UNAVAILABLE says everything.
OK = 0
INVALID = 3
SINGULAR = 4
NOT_POSITIVE_DEFINITE = 5
UNAVAILABLE = 6
INCOMPATIBLE = 7
CAPABILITY = 8


class Lane:
    """One named check and its outcome, so a run reports every failure."""

    def __init__(self):
        self.failures = []
        self.skips = []

    def check(self, name, actual, expected):
        if actual == expected:
            print("[ok] " + name)
        else:
            print("[FAIL] " + name)
            print("       expected: " + repr(expected))
            print("       actual:   " + repr(actual))
            self.failures.append(name)

    def below(self, name, actual, limit):
        """A tolerance check, for the residuals the differential lane compares.

        Separate from `check` because two independent pivoting factorizations
        agree to a tolerance and never to a value, so asserting equality here
        would be asserting something untrue.
        """
        if isinstance(actual, float) and actual >= 0.0 and actual < limit:
            print("[ok] %s (%.3e < %.0e)" % (name, actual, limit))
        else:
            print("[FAIL] " + name)
            print("       expected: 0 <= value < %r" % limit)
            print("       actual:   " + repr(actual))
            self.failures.append(name)

    def skip(self, name, reason):
        """A lane that cannot run says so, loudly, and is never a pass.

        BUCHAR/7-2E turns on this method. SuperLU is an optional provider built
        from source by the packager, so its lanes have nothing to run against on
        a machine where nobody built it - and an oracle whose absence looked
        like success is exactly how an oracle rots. A skip is therefore visible
        in the per-lane output AND in the final summary, and it carries the
        command that would make it run.
        """
        print("[skip] " + name)
        print("       " + reason)
        self.skips.append(name)


def pe_imports(image_path: pathlib.Path) -> list:
    """The DLL names in a PE image's import directory.

    Hand-rolled because the alternative is a dependency, and the walk is short:
    e_lfanew to the COFF header, past the optional header's magic to data
    directory 1, then each 20-byte import descriptor until the null one, with
    each descriptor's Name field an RVA to an ASCII string. RVAs are translated
    through the section table, which is what makes this read the file on disk
    rather than a loaded image.
    """
    data = image_path.read_bytes()
    pe = int.from_bytes(data[0x3C:0x40], "little")
    if data[pe:pe + 4] != b"PE\0\0":
        raise SystemExit("not a PE image: " + str(image_path))
    coff = pe + 4
    sections = int.from_bytes(data[coff + 2:coff + 4], "little")
    optional_size = int.from_bytes(data[coff + 16:coff + 18], "little")
    optional = coff + 20
    magic = int.from_bytes(data[optional:optional + 2], "little")
    # PE32+ puts the data directories 16 bytes further in than PE32 does.
    directories = optional + (112 if magic == 0x20B else 96)
    import_rva = int.from_bytes(data[directories + 8:directories + 12], "little")
    if import_rva == 0:
        return []

    table = []
    for index in range(sections):
        entry = optional + optional_size + index * 40
        virtual = int.from_bytes(data[entry + 12:entry + 16], "little")
        size = int.from_bytes(data[entry + 16:entry + 20], "little")
        raw = int.from_bytes(data[entry + 20:entry + 24], "little")
        table.append((virtual, size, raw))

    def offset_of(rva):
        for virtual, size, raw in table:
            if virtual <= rva < virtual + size:
                return raw + (rva - virtual)
        return None

    names = []
    at = offset_of(import_rva)
    while at is not None:
        descriptor = data[at:at + 20]
        if len(descriptor) < 20 or descriptor == bytes(20):
            break
        name_rva = int.from_bytes(descriptor[12:16], "little")
        name_at = offset_of(name_rva)
        if name_at is None:
            break
        end = data.index(b"\0", name_at)
        names.append(data[name_at:end].decode("ascii", "replace"))
        at += 20
    return names


def pe_exports(image_path: pathlib.Path) -> list:
    """The names in a PE image's export directory.

    The mirror of `pe_imports`, and BUCHAR/7-2E needs it for one claim the
    provider ABI makes and nothing had yet checked: a provider exports EXACTLY
    ONE symbol. That is not automatic on Windows - a MinGW link with no
    explicitly exported symbol exports everything it can reach, which for the
    SuperLU adapter would publish the whole of SuperLU and its CBLAS out of the
    module. The walk is data directory 0 rather than 1, then the name-pointer
    table it points at.
    """
    data = image_path.read_bytes()
    pe = int.from_bytes(data[0x3C:0x40], "little")
    if data[pe:pe + 4] != b"PE\0\0":
        raise SystemExit("not a PE image: " + str(image_path))
    coff = pe + 4
    sections = int.from_bytes(data[coff + 2:coff + 4], "little")
    optional_size = int.from_bytes(data[coff + 16:coff + 18], "little")
    optional = coff + 20
    magic = int.from_bytes(data[optional:optional + 2], "little")
    directories = optional + (112 if magic == 0x20B else 96)
    export_rva = int.from_bytes(data[directories:directories + 4], "little")
    if export_rva == 0:
        return []

    table = []
    for index in range(sections):
        entry = optional + optional_size + index * 40
        virtual = int.from_bytes(data[entry + 12:entry + 16], "little")
        size = int.from_bytes(data[entry + 16:entry + 20], "little")
        raw = int.from_bytes(data[entry + 20:entry + 24], "little")
        table.append((virtual, size, raw))

    def offset_of(rva):
        for virtual, size, raw in table:
            if virtual <= rva < virtual + size:
                return raw + (rva - virtual)
        return None

    at = offset_of(export_rva)
    if at is None:
        return []
    count = int.from_bytes(data[at + 24:at + 28], "little")
    names_rva = int.from_bytes(data[at + 32:at + 36], "little")
    names_at = offset_of(names_rva)
    if names_at is None:
        return []
    names = []
    for index in range(count):
        entry = names_at + index * 4
        name_at = offset_of(int.from_bytes(data[entry:entry + 4], "little"))
        if name_at is None:
            continue
        end = data.index(b"\0", name_at)
        names.append(data[name_at:end].decode("ascii", "replace"))
    return names


def fixture_dir(build_dir: pathlib.Path) -> pathlib.Path:
    return build_dir / "providers" / "fixtures"


def fixture(build_dir: pathlib.Path, name: str) -> pathlib.Path:
    return fixture_dir(build_dir) / ("buchar_direct_" + name + "_v1.dll")


# ---------------------------------------------------------------------------
# BUCHAR/7-2E - the SuperLU provider.
#
# The adapter is built only when a packager hands CMake an explicit SuperLU
# root, so on an ordinary machine it is absent and every lane below skips
# VISIBLY. That is the whole mitigation for the risk the phase names: SuperLU is
# the independent differential oracle for BUCHAR's own sparse LU, and an oracle
# behind a manual download stops being run. A lane that failed would make the
# suite red for everyone who never asked for SuperLU; a lane that quietly passed
# would let the oracle rot unnoticed. So it skips, and says how to turn it on.

SUPERLU_LIBRARY = "buchar_direct_superlu_v1.dll"
SUPERLU_SOURCE = ROOT / "providers" / "superlu"
PACKAGE_ROOT = ROOT / "out" / "package"

# Imports every module on this platform carries. What is left after removing
# them is the set a pack has to SHIP, which is what `provider.json` declares.
SYSTEM_IMPORT_PREFIXES = ("api-ms-win-", "kernel32", "msvcrt", "ucrtbase",
                          "advapi32", "user32", "ntdll")


def third_party_imports(image: pathlib.Path) -> list:
    """The imports a pack must ship beside `image`.

    This is the check that replaced "imports no third-party library". That
    phrasing only ever fitted a statically linked adapter; the general property
    is that the import table and the manifest's declared dependency list agree,
    which is checkable for an empty set and a non-empty one alike.
    """
    return sorted(name for name in pe_imports(image)
                  if not name.lower().startswith(SYSTEM_IMPORT_PREFIXES))

SUPERLU_BUILD_HINT = (
    "build it with: powershell -File "
    "src/scripts/windows/providers/build_superlu_provider.ps1 -Build <dev|stable>")

# The residuals both solvers reach on the differential system are around 1e-15,
# so 1e-10 is four orders of slack: it catches a solver that is wrong without
# failing one that is merely differently rounded.
RESIDUAL_LIMIT = 1e-10
# The two solutions agree to about 1e-14 on that system. This bound is a
# DIFFERENTIAL check, not an identity check - see the probe's own header.
AGREEMENT_LIMIT = 1e-8


SUPERLU_VENDOR = "libsuperlu.dll"


def superlu_adapter(build_dir: pathlib.Path) -> pathlib.Path:
    return build_dir / "providers" / "superlu" / SUPERLU_LIBRARY


def superlu_vendor(build_dir: pathlib.Path) -> pathlib.Path:
    """The shared SuperLU the adapter imports.

    BUCHAR/7-2E2. It sits beside the adapter in the build tree because that
    directory has to be a complete provider: the adapter cannot load without it.
    """
    return build_dir / "providers" / "superlu" / SUPERLU_VENDOR


def staged_superlu_packs() -> list:
    """Every pack the build script has staged under out/package/.

    Read rather than created, because only the script generates a manifest, and
    a manifest this file wrote would prove nothing about the script.
    """
    if not PACKAGE_ROOT.exists():
        return []
    return sorted(path for path in PACKAGE_ROOT.glob("*/providers/superlu")
                  if (path / SUPERLU_LIBRARY).exists())


def stage_provider_pack(directory: pathlib.Path, subdir: str,
                        provider: pathlib.Path, dependencies=(), notices=(),
                        manifest=None):
    """The documented pack layout, in miniature: the provider in its own
    subdirectory, whatever it needs beside it, and an index naming a
    PACK-RELATIVE path with a directory component in it.

    That last detail is why this does not reuse `stage_pack`: every 7-2D fixture
    sat flat in providers/, so `superlu/buchar_direct_superlu_v1.dll` is the
    first index entry with a subdirectory in it, and the deployment layout the
    campaign documents has one. An index path that only worked flat would be a
    defect nobody had yet been in a position to see.

    `dependencies` are copied ALONGSIDE the provider rather than anywhere else,
    because that placement is the one the loader's safe search supports: the
    module's own directory is searched for its dependencies, and the working
    directory and %PATH% are not.
    """
    pack = directory / PACK_DIR
    inner = pack / subdir
    inner.mkdir(parents=True, exist_ok=True)
    shutil.copy2(provider, inner / provider.name)
    for dependency in dependencies:
        shutil.copy2(dependency, inner / dependency.name)
    if notices:
        licenses = inner / "licenses"
        licenses.mkdir(parents=True, exist_ok=True)
        for notice in notices:
            shutil.copy2(notice, licenses / notice.name)
    if manifest is not None:
        (inner / "provider.json").write_bytes(
            json.dumps(manifest, indent=2).encode("utf-8"))
    text = ("# BUCHAR/7-2E provider index.\n"
            + subdir + "/" + provider.name + "\n")
    (pack / INDEX_NAME).write_bytes(text.encode("utf-8"))
    return pack


def stage_superlu_pack(directory: pathlib.Path, adapter: pathlib.Path,
                       vendor: pathlib.Path = None):
    return stage_provider_pack(
        directory, "superlu", adapter,
        dependencies=[vendor] if vendor else [],
        notices=sorted((SUPERLU_SOURCE / "licenses").glob("*.txt")))


def compile_probe(bucle: pathlib.Path, probe: str, out: pathlib.Path,
                  mode: str = "hardcoded", heaptrc: bool = False,
                  fault_alloc=None) -> pathlib.Path:
    """Compile one probe to its own directory and return the executable.

    The exe is named after the source basename, so every probe is `main.bu`
    and every executable is `main.exe`.
    """
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True, exist_ok=True)
    command = [str(bucle), "compile", "--mode", mode, "--language", "buchar",
               "--emit", "exe", "--output-dir", str(out)]
    if mode == "dynamic":
        command += ["--syntax",
                    str(ROOT / "languages" / "buchar" / "grammar" / "buchar.bgsyn")]
    if heaptrc:
        command.append("--heaptrc")
    if fault_alloc is not None:
        command += ["--fault-alloc", str(fault_alloc)]
    command.append(str(PROBES / probe / "main.bu"))
    result = subprocess.run(command, capture_output=True, text=True,
                            timeout=TIMEOUT, cwd=str(ROOT))
    if result.returncode != 0:
        raise SystemExit("compiling probe " + probe + " failed:\n"
                         + result.stdout + result.stderr)
    return out / "main.exe"


def stage_pack(directory: pathlib.Path, libraries, index_lines=None):
    """Copy libraries into <directory>/providers/ and write the index.

    `index_lines` defaults to the copied file names, in the order given, which
    is the ordinary case: the packager lists what she shipped.
    """
    pack = directory / PACK_DIR
    pack.mkdir(parents=True, exist_ok=True)
    for library in libraries:
        shutil.copy2(library, pack / library.name)
    if index_lines is None:
        index_lines = [library.name for library in libraries]
    text = ("# BUCHAR/7-2D provider index, one library per line.\n"
            + "\n".join(index_lines) + "\n")
    (pack / INDEX_NAME).write_bytes(text.encode("utf-8"))
    return pack


def run(executable: pathlib.Path, cwd: pathlib.Path, env_extra=None,
        path_extra=None):
    env = dict(os.environ)
    env.pop(ENV_PROVIDER, None)
    env.pop(ENV_LOG, None)
    if path_extra:
        env["PATH"] = str(path_extra) + os.pathsep + env.get("PATH", "")
    if env_extra:
        env.update({k: str(v) for k, v in env_extra.items()})
    result = subprocess.run([str(executable)], capture_output=True, text=True,
                            timeout=TIMEOUT, cwd=str(cwd), env=env)
    return result


# Lines the INSTRUMENTATION writes to stdout, which are not the probe's output.
# A `--heaptrc` program ends with a census line, and `--fault-alloc` reports its
# count, so a lane reading a probe's values has to separate the two streams. The
# prefixes are matched rather than the lines counted, because a probe's own
# output is all numbers and a diagnostic never is.
INSTRUMENTATION_PREFIXES = ("HEAPTRC", "FAULTALLOC")


def lines_of(result) -> list:
    return [line.strip() for line in result.stdout.strip().splitlines()
            if line.strip()
            and not line.strip().startswith(INSTRUMENTATION_PREFIXES)]


def numbers(result) -> list:
    """The probe's output as a list of values, ints where they are ints.

    BUCHAR prints a float as a decimal, so the solution entries arrive as
    strings like `1.000000`; comparing them as floats is what the lanes want.
    """
    out = []
    for line in lines_of(result):
        try:
            out.append(int(line))
        except ValueError:
            out.append(round(float(line), 6))
    return out


def values_of(result) -> list:
    """The probe's output as raw floats.

    `numbers` rounds to six decimals, which is right for a status and a
    solution entry and destroys a residual: 3.04e-15 rounds to 0.0, and a lane
    comparing that against a tolerance would pass on any value small enough to
    print as zero - including one produced by a solver that never ran.
    """
    return [float(line) for line in lines_of(result)]


def trace_events(log: pathlib.Path) -> list:
    if not log.exists():
        return []
    return [line.strip() for line in
            log.read_text(encoding="utf-8").splitlines() if line.strip()]


# ---------------------------------------------------------------------------
# The lanes.


def lane_no_pack(lane: Lane, bucle, build_dir):
    """A machine with nothing installed. The base distribution's whole story."""
    out = OUT_ROOT / "no_pack"
    exe = compile_probe(bucle, "policy", out)
    result = run(exe, out)
    lane.check("no pack: exit code", result.returncode, 0)
    # required refuses and names the absence; auto and native both solve, and
    # auto's answer is the native solver's because there is nothing else.
    lane.check("no pack: policy results", numbers(result),
               [UNAVAILABLE, OK, OK, 0.0, OK, 1.0, OK])

    # No provider is imported at STATIC LINK time, read off the executable's own
    # import table rather than inferred from a run that happened to work. This
    # is the property that makes a provider optional at all: the base
    # distribution is one executable, and a machine with no pack must not merely
    # cope, it must not require anything.
    #
    # A string scan would not do. The registry's own constants - the environment
    # variable's name, `providers`, `direct_v1.index` - are in the data section
    # of every program that links it, so `buchar_direct_` appears in an image
    # that imports nothing at all.
    imported = pe_imports(exe)
    lane.check("no pack: no provider in the import table",
               [name for name in imported
                if "buchar_direct" in name.lower()], [])
    print("       imports: " + ", ".join(sorted(imported)))


def lane_configured_path(lane: Lane, bucle, build_dir):
    """BUCHAR_DIRECT_PROVIDER, the one absolute path discovery will accept."""
    out = OUT_ROOT / "configured"
    exe = compile_probe(bucle, "policy", out)
    log = out / "trace.txt"
    result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, "good"),
                            ENV_LOG: log})
    lane.check("configured: exit code", result.returncode, 0)
    # The provider answers under both policies, and the solution proves it did
    # the arithmetic rather than merely being selected.
    lane.check("configured: policy results", numbers(result),
               [OK, OK, OK, 1.0, OK, 1.0, OK])
    events = trace_events(log)
    lane.check("configured: the module was queried", "good query" in events, True)
    lane.check("configured: the module was unloaded",
               events[-1] if events else "", "good detach")

    # An empty value is not a configuration. It must fall through to the
    # executable-relative place rather than being treated as a path.
    result = run(exe, out, {ENV_PROVIDER: ""})
    lane.check("configured: empty value is not a path", numbers(result),
               [UNAVAILABLE, OK, OK, 0.0, OK, 1.0, OK])

    # A configured path that names nothing is that operator's failure, reported
    # rather than papered over by searching somewhere else.
    result = run(exe, out, {ENV_PROVIDER: out / "absent_v1.dll"})
    lane.check("configured: absent file", numbers(result)[0], UNAVAILABLE)

    # A relative path is refused by the loader before anything is opened: the
    # phase's contract is an ALREADY-RESOLVED absolute path, and resolving a
    # relative one would re-engage the search this mechanism switches off.
    result = run(exe, out, {ENV_PROVIDER: "providers/buchar_direct_good_v1.dll"})
    lane.check("configured: relative path refused", numbers(result)[0],
               UNAVAILABLE)


def lane_executable_relative(lane: Lane, bucle, build_dir):
    """The pack an application ships, beside its own executable."""
    for mode in ("hardcoded", "dynamic"):
        out = OUT_ROOT / ("pack_" + mode)
        exe = compile_probe(bucle, "policy", out, mode=mode)
        stage_pack(out, [fixture(build_dir, "good")])
        log = out / "trace.txt"
        result = run(exe, out, {ENV_LOG: log})
        lane.check("pack (" + mode + "): policy results", numbers(result),
                   [OK, OK, OK, 1.0, OK, 1.0, OK])
        lane.check("pack (" + mode + "): the module was queried",
                   "good query" in trace_events(log), True)

    # Relocation. The same executable and the same pack, moved together, must
    # behave identically - that is what "application-local" means.
    moved = OUT_ROOT / "pack_relocated" / "deep" / "elsewhere"
    if moved.parent.parent.exists():
        shutil.rmtree(moved.parent.parent)
    shutil.copytree(OUT_ROOT / "pack_hardcoded", moved)
    result = run(moved / "main.exe", moved)
    lane.check("pack: relocated", numbers(result),
               [OK, OK, OK, 1.0, OK, 1.0, OK])

    # And run from a completely unrelated working directory. The anchor is the
    # executable, never the caller's shell.
    other = OUT_ROOT / "pack_relocated" / "cwd"
    other.mkdir(parents=True, exist_ok=True)
    result = run(moved / "main.exe", other)
    lane.check("pack: found from an unrelated working directory",
               numbers(result), [OK, OK, OK, 1.0, OK, 1.0, OK])

    # A pack with an index that lists nothing is a pack with no providers. The
    # library is present and is deliberately not reached, which is the whole
    # difference between an index and a directory scan.
    unlisted = OUT_ROOT / "pack_unlisted"
    exe = compile_probe(bucle, "policy", unlisted)
    stage_pack(unlisted, [fixture(build_dir, "good")],
               index_lines=["# nothing listed"])
    result = run(exe, unlisted)
    lane.check("pack: an unlisted library is not loaded", numbers(result)[0],
               UNAVAILABLE)


def lane_refused_places(lane: Lane, bucle, build_dir):
    """The three places discovery must never look."""
    out = OUT_ROOT / "refused"
    exe = compile_probe(bucle, "policy", out)

    # 1. The working directory. A full, valid pack, in the directory the
    # program is started from and nowhere near the executable.
    elsewhere = OUT_ROOT / "refused_cwd"
    if elsewhere.exists():
        shutil.rmtree(elsewhere)
    elsewhere.mkdir(parents=True)
    stage_pack(elsewhere, [fixture(build_dir, "good")])
    result = run(exe, elsewhere)
    lane.check("refused: the working directory", numbers(result)[0], UNAVAILABLE)

    # 2. %PATH%. The directory holding the library is on it, and the library is
    # named exactly as the index would name it.
    result = run(exe, out, path_extra=fixture_dir(build_dir))
    lane.check("refused: %PATH%", numbers(result)[0], UNAVAILABLE)

    # 3. A pack beside a DIFFERENT executable. This is the compiler-installation
    # case in the form a generated program can actually be exposed to: the
    # anchor is GetModuleFileNameW of the RUNNING process, so a pack beside any
    # other executable - the compiler's, a sibling tool's - is unreachable.
    neighbour = OUT_ROOT / "refused_neighbour"
    if neighbour.exists():
        shutil.rmtree(neighbour)
    neighbour.mkdir(parents=True)
    shutil.copy2(exe, neighbour / "neighbour.exe")
    stage_pack(neighbour, [fixture(build_dir, "good")])
    result = run(exe, out)
    lane.check("refused: a pack beside another executable",
               numbers(result)[0], UNAVAILABLE)
    # ...and the proof that the pack itself is good: the copy beside it finds it.
    result = run(neighbour / "neighbour.exe", neighbour)
    lane.check("refused: the same pack IS found by its own executable",
               numbers(result)[0], OK)


def lane_negotiation(lane: Lane, bucle, build_dir):
    """Every fixture whose defect is caught before the first numerical call."""
    out = OUT_ROOT / "negotiation"
    exe = compile_probe(bucle, "policy", out)

    expected = {
        # The version is the first field for exactly this: a table claiming
        # ABI 2 is refused before any other field is read.
        "badversion": INCOMPATIBLE,
        # Same version, different header. Only the size can catch it.
        "badsize": INCOMPATIBLE,
        # A hole in the table. A class a provider does not implement is
        # answered with UNSUPPORTED from the call, never with a null slot.
        "nullslot": INCOMPATIBLE,
        # A library that loads and exports no query symbol. Installed and
        # unusable, so incompatible rather than absent.
        "notprovider": INCOMPATIBLE,
    }
    for name, category in expected.items():
        result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, name)})
        lane.check("negotiation: " + name, numbers(result)[0], category)
        # Whatever the refusal, `auto` still solves and `native` is untouched.
        lane.check("negotiation: " + name + " does not disturb auto/native",
                   numbers(result)[4:], [OK, 1.0, OK])

    # A file that is not a library at all. The loader reports it and the
    # registry reports an incompatible provider - something is installed there.
    junk = out / "not_a_library_v1.dll"
    junk.write_bytes(b"this is not a portable executable\n")
    result = run(exe, out, {ENV_PROVIDER: junk})
    lane.check("negotiation: a file that is not a library",
               numbers(result)[0], INCOMPATIBLE)

    # A capability advertised and declined. Negotiation passes - the bit is
    # set - and the provider refuses at the call, which BUCHAR reports as a
    # missing capability and never converts into a fallback.
    result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, "overclaim")})
    lane.check("negotiation: an overclaimed capability",
               numbers(result)[0], CAPABILITY)
    lane.check("negotiation: an overclaimed capability is not a fallback",
               numbers(result)[3], 0.0)


def lane_phases(lane: Lane, bucle, build_dir):
    """A failure inside each of analyze, factor and solve."""
    out = OUT_ROOT / "phases"
    exe = compile_probe(bucle, "phases", out)
    log = out / "trace.txt"
    result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, "failphase"),
                            ENV_LOG: log})
    lane.check("phases: exit code", result.returncode, 0)
    lane.check("phases: one failure per lifecycle phase", numbers(result),
               [SINGULAR,                 # analyze refused
                OK, NOT_POSITIVE_DEFINITE,  # analyze ok, factor refused
                OK, OK, INCOMPATIBLE])      # analyze and factor ok, solve refused
    events = trace_events(log)
    # Each phase was actually entered before it failed, and each attempt
    # unloaded its module - a failed create publishes no live module.
    lane.check("phases: analyze failed inside the provider",
               "failphase analyze-fail" in events, True)
    lane.check("phases: factor failed inside the provider",
               "failphase factor-fail" in events, True)
    lane.check("phases: solve failed inside the provider",
               "failphase solve-fail" in events, True)
    lane.check("phases: every attempt unloaded its module",
               events.count("failphase attach"),
               events.count("failphase detach"))


def lane_lifetime(lane: Lane, bucle, build_dir):
    """A module unloaded while a factor derived from it is alive."""
    out = OUT_ROOT / "lifetime"
    exe = compile_probe(bucle, "lifetime", out)
    log = out / "trace.txt"
    result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, "good"),
                            ENV_LOG: log})
    lane.check("lifetime: exit code", result.returncode, 0)
    # The solve ran, and produced the right answer, AFTER its analysis was gone.
    lane.check("lifetime: solved after the analysis was released",
               numbers(result), [OK, OK, OK, 1.0])
    events = trace_events(log)
    # And the module outlived the analysis by exactly as long as the factor did.
    order = [e for e in events
             if e in ("good release_analysis", "good solve",
                      "good release_factor", "good detach")]
    lane.check("lifetime: release order", order,
               ["good release_analysis", "good solve", "good release_factor",
                "good detach"])


def lane_leaky(lane: Lane, bucle, build_dir):
    """A provider that leaks its own handles does not make the host leak."""
    out = OUT_ROOT / "leaky"
    exe = compile_probe(bucle, "policy", out)
    log = out / "trace.txt"
    result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, "leaky"),
                            ENV_LOG: log})
    lane.check("leaky: exit code", result.returncode, 0)
    lane.check("leaky: still solves", numbers(result),
               [OK, OK, OK, 1.0, OK, 1.0, OK])
    events = trace_events(log)
    # It was asked to release and did not - that is the fixture's defect.
    lane.check("leaky: the provider was asked to release",
               "leaky leak_factor" in events, True)
    # The host released its own resource and its module reference anyway. A
    # provider's leak stays the provider's.
    lane.check("leaky: the host still unloaded the module",
               events.count("leaky attach"), events.count("leaky detach"))


def lane_hygiene(lane: Lane, bucle, build_dir):
    """--heaptrc and --fault-alloc over the provider path.

    The two regimes ask different questions and the second is the sharper one.
    `--heaptrc` observes the happy path: everything the program allocated it
    also released. `--fault-alloc` makes one allocation fail per run, which is
    the only way to execute the failure paths a provider path has that nothing
    else does - a module opened and then abandoned because the record that was
    to own it could not be allocated, and a factor whose module reference was
    taken a step before the call that failed.

    Both lanes verify their own instrumentation first. A `--heaptrc` run that
    prints nothing looks identical whether the program was clean or the regime
    was never enabled, and that is exactly how a probe passes for years while
    observing nothing.
    """
    out = OUT_ROOT / "heaptrc"
    exe = compile_probe(bucle, "policy", out, heaptrc=True)
    result = run(exe, out, {ENV_PROVIDER: fixture(build_dir, "good")})
    lane.check("heaptrc: exit code", result.returncode, 0)
    report = result.stdout + result.stderr
    # Every finding the runtime prints carries this prefix and a clean program
    # prints none, so one match is the whole contract.
    lane.check("heaptrc: no finding reported",
               [line for line in report.splitlines()
                if line.startswith(HEAPTRC_PREFIX)], [])
    lane.check("heaptrc: the provider still answered", numbers(result),
               [OK, OK, OK, 1.0, OK, 1.0, OK])

    # Instrumentation, proven rather than assumed: --fault-alloc 0 fails nothing
    # and reports how many allocations it counted. A zero here would mean every
    # sweep below was inspecting a program the regime never touched.
    counted = OUT_ROOT / "faultalloc" / "count"
    exe = compile_probe(bucle, "policy", counted, heaptrc=True, fault_alloc=0)
    result = run(exe, counted, {ENV_PROVIDER: fixture(build_dir, "good")})
    match = FAULTALLOC_RE.search(result.stdout + result.stderr)
    total = int(match.group(1)) if match else 0
    lane.check("fault-alloc: the regime counts allocations", total > 0, True)
    if total == 0:
        return
    if total > MAX_FAULT_SWEEP:
        print("       (sweeping the first %d of %d allocations)"
              % (MAX_FAULT_SWEEP, total))
        total = MAX_FAULT_SWEEP

    crashed = []
    leaked = []
    trapped = 0
    for index in range(1, total + 1):
        probe_dir = OUT_ROOT / "faultalloc" / ("n%d" % index)
        faulted = compile_probe(bucle, "policy", probe_dir, heaptrc=True,
                                fault_alloc=index)
        result = run(faulted, probe_dir,
                     {ENV_PROVIDER: fixture(build_dir, "good")})
        output = result.stdout + result.stderr
        if any(line.startswith(HEAPTRC_LEAK) for line in output.splitlines()):
            leaked.append(index)
        if result.returncode == 0:
            continue
        if RUNTIME_ERROR_RE.search(output):
            # A checked allocation door trapped with a diagnostic naming the
            # operation. That is the intended outcome, not a defect.
            trapped += 1
            continue
        # A nonzero status carrying no diagnostic is an access violation by
        # another name - an allocation failure nobody handled.
        crashed.append("n%d status 0x%08x"
                       % (index, result.returncode & 0xFFFFFFFF))
    lane.check("fault-alloc: no unhandled allocation failure", crashed, [])
    lane.check("fault-alloc: no run leaks", leaked, [])
    # And the sweep reached a failure path at all. Without this the lane passes
    # on a program whose allocations the regime never intercepted.
    lane.check("fault-alloc: at least one allocation was trapped",
               trapped > 0, True)


def lane_dependent_library(lane: Lane, bucle, build_dir):
    """BUCHAR/7-2E - a provider whose numerical core is a SEPARATE library.

    This is the shape a real pack has: an adapter plus the vendor runtime it
    links against. It works because `bucle_dynlib_open` opens the adapter with
    LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR, so the adapter's own directory is searched
    for its dependencies - and the working directory and %PATH% are not.

    Nothing had tested that. The SuperLU adapter links its vendor statically
    (SuperLU's internal CBLAS cannot be a Windows DLL: it needs symbols from
    SuperLU's own SRC, which links against it in turn, and a DLL must resolve
    fully at link time), so it has no dependent library at all. The first pack
    with one would have been 7-2F's, where the dependency problem and Intel's
    import boundary would have arrived together.

    So the dependency is one this repository OWNS - 7-2D's own move, one level
    down. The lane is then authoritative rather than a guess about somebody
    else's library, and it runs with no vendor SDK anywhere.
    """
    provider = fixture(build_dir, "dependent")
    kernel = fixture_dir(build_dir) / "buchar_direct_fixture_kernel.dll"
    if not provider.exists() or not kernel.exists():
        lane.skip("dependency: a provider with a dependent library",
                  "the dependent fixture pair is not built; it is an ordinary "
                  "target of the release presets")
        return

    # The dependency is a real PE import rather than something the fixture
    # resolves for itself. Without this the whole lane could pass on a provider
    # that never needed the second library.
    lane.check("dependency: the provider carries a real import",
               third_party_imports(provider),
               ["buchar_direct_fixture_kernel.dll"])
    lane.check("dependency: the dependent library exports its one entry point",
               sorted(pe_exports(kernel)), ["buchar_fixture_kernel_lu_solve"])

    solved = [OK, OK, OK, 1.0, OK, 1.0, OK]
    # `auto` and `native` must be untouched by every arrangement below, which is
    # what makes a refusal a refusal rather than a broken program.
    refused = [UNAVAILABLE, OK, OK, 0.0, OK, 1.0, OK]

    # 1. Side by side in the pack, which is the shipping arrangement.
    out = OUT_ROOT / "dependency_pack"
    exe = compile_probe(bucle, "policy", out)
    manifest = {
        "schema": "buchar.direct_provider.pack/1",
        "dependencies": ["buchar_direct_fixture_kernel.dll"],
        "hashes": {
            provider.name: hashlib.sha256(provider.read_bytes()).hexdigest(),
            kernel.name: hashlib.sha256(kernel.read_bytes()).hexdigest(),
        },
    }
    stage_provider_pack(out, "dependent", provider, dependencies=[kernel],
                        manifest=manifest)
    log = out / "trace.txt"
    result = run(exe, out, {ENV_LOG: log})
    lane.check("dependency: side by side in the pack", numbers(result), solved)
    events = trace_events(log)
    # Mapped AND ENTERED. A dependency that is merely present, whose code never
    # runs, would let this lane pass for the wrong reason - so the trace has to
    # show the call, not just the attach.
    lane.check("dependency: the dependent library was mapped",
               "kernel attach" in events, True)
    lane.check("dependency: the dependent library was actually called",
               "kernel lu_solve" in events, True)
    lane.check("dependency: it was unmapped again",
               events.count("kernel attach"), events.count("kernel detach"))

    # The manifest's declared set against the import table, and its hashes
    # against the bytes. This is the machinery a real pack needs and the reason
    # a non-empty dependency list is worth exercising at all.
    inner = out / PACK_DIR / "dependent"
    lane.check("dependency: the manifest declares what is imported",
               third_party_imports(inner / provider.name),
               manifest["dependencies"])
    mismatched = [name for name, digest in manifest["hashes"].items()
                  if hashlib.sha256((inner / name).read_bytes()).hexdigest()
                  != digest]
    lane.check("dependency: the manifest hashes match the staged bytes",
               mismatched, [])

    # 2. The dependency removed. A pack missing it must fail cleanly - not
    # half-load, not fall back - which is also what stops case 1 being vacuous.
    (inner / kernel.name).unlink()
    result = run(exe, out)
    lane.check("dependency: a pack missing it is unavailable",
               numbers(result), refused)

    # 3. Reachable only through %PATH%.
    onpath = OUT_ROOT / "dependency_path"
    if onpath.exists():
        shutil.rmtree(onpath)
    onpath.mkdir(parents=True)
    shutil.copy2(kernel, onpath / kernel.name)
    result = run(exe, out, path_extra=onpath)
    lane.check("dependency: %PATH% does not satisfy it", numbers(result),
               refused)

    # 4. Reachable only through the working directory. Run from a directory
    # that is neither the executable's nor the pack's.
    elsewhere = OUT_ROOT / "dependency_cwd"
    if elsewhere.exists():
        shutil.rmtree(elsewhere)
    elsewhere.mkdir(parents=True)
    shutil.copy2(kernel, elsewhere / kernel.name)
    result = run(exe, elsewhere)
    lane.check("dependency: the working directory does not satisfy it",
               numbers(result), refused)

    # 5. Beside the EXECUTABLE rather than beside the provider. This one
    # RESOLVES, because LOAD_LIBRARY_SEARCH_DEFAULT_DIRS includes the
    # application directory - and that is correct rather than a hole: it is
    # where the program itself lives, so it is trusted by construction. It is
    # asserted so that a future change to the loader's flags is caught, and
    # recorded because a packager may legitimately place a shared vendor runtime
    # there instead of duplicating it under every provider subdirectory.
    shutil.copy2(kernel, out / kernel.name)
    result = run(exe, out)
    lane.check("dependency: the application directory does satisfy it",
               numbers(result), solved)


def lane_superlu_differential(lane: Lane, bucle, build_dir):
    """E4 - SuperLU as the independent oracle for the native sparse LU.

    Both solvers take the same 10000-unknown system and are compared on
    ||A x - b||, never on factors and never on bit-identical solutions. This is
    what retro-validates 7-2C at a size the dense reference cannot reach: a
    dense n-by-n of that order is 800 MB.

    The lane's own guard against the failure mode that matters most here is the
    first run: with NO provider the probe must report a refusal on its external
    lines while still solving natively. Without that, a lane where the provider
    silently failed to load would compare the native solver against itself and
    call it agreement.
    """
    adapter = superlu_adapter(build_dir)
    if not adapter.exists():
        lane.skip("superlu: differential oracle",
                  "no adapter at " + str(adapter) + "; " + SUPERLU_BUILD_HINT)
        return

    out = OUT_ROOT / "superlu_differential"
    exe = compile_probe(bucle, "differential", out)

    # 1. No provider. Native solves; the external half refuses and reports it.
    result = run(exe, out)
    lane.check("superlu: probe exit code without a provider",
               result.returncode, 0)
    base = values_of(result)
    lane.check("superlu: the system is the size it claims", base[0], 10000.0)
    lane.check("superlu: native solves with no provider present",
               base[1], float(OK))
    lane.below("superlu: native residual, no provider", base[2], RESIDUAL_LIMIT)
    lane.check("superlu: the external half really is unreachable",
               [base[4], base[5], base[6], base[7]],
               [float(UNAVAILABLE), -1.0, -1.0, -1.0])

    # 2. With the provider. Both solve, and the comparison happens.
    result = run(exe, out, {ENV_PROVIDER: adapter})
    lane.check("superlu: probe exit code with the provider",
               result.returncode, 0)
    got = values_of(result)
    lane.check("superlu: native analyze", got[1], float(OK))
    lane.check("superlu: external analyze", got[4], float(OK))
    lane.below("superlu: native residual", got[2], RESIDUAL_LIMIT)
    lane.below("superlu: SuperLU residual", got[5], RESIDUAL_LIMIT)
    # The refactorizations: a second factor from the SAME analysis over a
    # DIFFERENT value set. On the SuperLU side this is the SamePattern path, and
    # a backend reusing row pivots chosen for the first values would show here.
    lane.below("superlu: native residual after refactor", got[3],
               RESIDUAL_LIMIT)
    lane.below("superlu: SuperLU residual after refactor (SamePattern reuse)",
               got[6], RESIDUAL_LIMIT)
    lane.below("superlu: the two solutions agree to a tolerance", got[7],
               AGREEMENT_LIMIT)

    # And the native answer is unchanged by the provider being there at all -
    # dfp_native is the same on every machine, which is the property that makes
    # the built-in solver worth having.
    lane.check("superlu: dfp_native is unaffected by the pack",
               [got[2], got[3]], [base[2], base[3]])

    # 3. Heap hygiene over the provider path at scale. The fixture lanes prove
    # this on a 4-by-4; a real backend allocating tens of thousands of entries
    # is where a leak would actually be worth finding.
    heap = OUT_ROOT / "superlu_heaptrc"
    exe = compile_probe(bucle, "differential", heap, heaptrc=True)
    result = run(exe, heap, {ENV_PROVIDER: adapter})
    lane.check("superlu: heaptrc exit code", result.returncode, 0)
    report = result.stdout + result.stderr
    lane.check("superlu: no heaptrc finding",
               [line for line in report.splitlines()
                if line.startswith(HEAPTRC_PREFIX)], [])
    lane.below("superlu: still solved under heaptrc",
               values_of(result)[5], RESIDUAL_LIMIT)


def lane_superlu_pack(lane: Lane, bucle, build_dir):
    """E5 - the pack, its relocation, and what its manifest claims.

    The pack is the deployment unit: a providers/ directory beside the
    application executable, with the adapter in its own subdirectory. Relocating
    it must change nothing, which is what "application-local" means.
    """
    adapter = superlu_adapter(build_dir)
    if not adapter.exists():
        lane.skip("superlu: pack and relocation",
                  "no adapter at " + str(adapter) + "; " + SUPERLU_BUILD_HINT)
        return

    # -- the module's own surface --------------------------------------------
    # Exactly one exported symbol, which the ABI requires and which a MinGW
    # link does NOT give for free.
    exports = pe_exports(adapter)
    lane.check("superlu: the adapter exports exactly the query symbol",
               sorted(exports), ["buchar_direct_provider_v1_query"])

    # BUCHAR/7-2E2: the adapter imports the shared SuperLU, and the pack ships
    # it. The check is a set comparison rather than "imports nothing" because
    # that is the property a pack with a vendor runtime has too.
    vendor = superlu_vendor(build_dir)
    lane.check("superlu: the vendor runtime sits beside the adapter",
               vendor.exists(), True)
    lane.check("superlu: the import table matches the declared dependencies",
               third_party_imports(adapter), [SUPERLU_VENDOR])
    # And the vendor runtime itself pulls in nothing further, so the pack is
    # exactly two files rather than the head of a dependency chain.
    if vendor.exists():
        lane.check("superlu: the vendor runtime needs nothing further",
                   third_party_imports(vendor), [])

    # The MC64 licensing claim in licenses/NOTICE-buchar-superlu-pack.txt, read
    # off the binary. Upstream MC64 carries a notice restricting commercial use
    # and is reachable only from SuperLU's ILU driver, which this adapter does
    # not call.
    #
    # THIS READS THE VENDOR RUNTIME, NOT THE ADAPTER, and 7-2E2 is why. The
    # SuperLU implementations moved into libsuperlu.dll, so an adapter-targeted
    # check would no longer be asking about the code that ships.
    #
    # It would not have FAILED, which is the dangerous part. MinGW emits an
    # import thunk into the importing module, so `llvm-nm` on the adapter still
    # reports `T dgstrf` - a defined text symbol - and the positive control
    # would have passed happily. The MC64 assertion would then have narrowed,
    # silently and with nothing going red, from "MC64 is not in the pack" to
    # "the adapter does not import MC64", which is trivially true of an adapter
    # that never calls it. A licensing claim would have become a tautology.
    #
    # So the control proves the symbol table is readable, and the TARGET is what
    # makes it prove the right thing. Both matter.
    #
    # The exclusion is no longer free, either. A static link omitted MC64 by
    # never referencing it; the shared link uses --whole-archive, so the
    # packaging script removes the five objects by hand and this is what
    # confirms the removal took.
    nm = shutil.which("llvm-nm") or shutil.which("llvm-nm.exe")
    if not nm:
        lane.skip("superlu: MC64 is absent from the vendor runtime",
                  "llvm-nm is not on PATH; it reads the module symbol table")
    elif vendor.exists():
        listing = subprocess.run([nm, str(vendor)], capture_output=True,
                                 text=True, timeout=TIMEOUT).stdout.lower()
        lane.check("superlu: the symbol table is readable (dgstrf is in it)",
                   "dgstrf" in listing, True)
        lane.check("superlu: MC64 is not linked in",
                   [name for name in ("mc64ad", "dldperm") if name in listing],
                   [])

    # -- the pack, beside its executable, in both compilation modes ----------
    expected = [OK, OK, OK, 1.0, OK, 1.0, OK]
    for mode in ("hardcoded", "dynamic"):
        out = OUT_ROOT / ("superlu_pack_" + mode)
        exe = compile_probe(bucle, "policy", out, mode=mode)
        stage_superlu_pack(out, adapter, vendor)
        result = run(exe, out)
        lane.check("superlu: pack (" + mode + ")", numbers(result), expected)

    # The vendor runtime removed. A pack missing it must fail cleanly rather
    # than half-load, which is also what stops the runs above being vacuous -
    # without this, an adapter that had somehow stopped needing SuperLU would
    # pass every check here.
    orphaned = OUT_ROOT / "superlu_pack_orphaned"
    exe = compile_probe(bucle, "policy", orphaned)
    stage_superlu_pack(orphaned, adapter, vendor)
    (orphaned / PACK_DIR / "superlu" / SUPERLU_VENDOR).unlink()
    result = run(exe, orphaned)
    lane.check("superlu: a pack missing the vendor runtime is unavailable",
               numbers(result), [UNAVAILABLE, OK, OK, 0.0, OK, 1.0, OK])

    # Relocation: executable and pack moved together, then run from an
    # unrelated working directory.
    moved = OUT_ROOT / "superlu_relocated" / "deep" / "elsewhere"
    if moved.parent.parent.exists():
        shutil.rmtree(moved.parent.parent)
    shutil.copytree(OUT_ROOT / "superlu_pack_hardcoded", moved)
    result = run(moved / "main.exe", moved)
    lane.check("superlu: pack relocated", numbers(result), expected)

    other = OUT_ROOT / "superlu_relocated" / "cwd"
    other.mkdir(parents=True, exist_ok=True)
    result = run(moved / "main.exe", other)
    lane.check("superlu: pack found from an unrelated working directory",
               numbers(result), expected)

    # -- the staged pack's manifest ------------------------------------------
    # Only the build script generates one, so this checks the script's output
    # when it has run and skips when it has not.
    packs = staged_superlu_packs()
    if not packs:
        lane.skip("superlu: provider.json hashes match the staged pack",
                  "no pack staged under out/package/; " + SUPERLU_BUILD_HINT)
        return
    for pack in packs:
        label = pack.relative_to(PACKAGE_ROOT).as_posix()
        manifest_path = pack / "provider.json"
        if not manifest_path.exists():
            lane.check("superlu: " + label + " has a manifest", False, True)
            continue
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
        lane.check("superlu: " + label + " manifest schema",
                   manifest.get("schema"), "buchar.direct_provider.pack/1")
        # Every hash the packager recorded, verified against the bytes shipped
        # beside it. This is what makes the manifest checkable rather than
        # decorative - nothing at run time reads it.
        mismatched = []
        for name, expected_hash in manifest.get("hashes", {}).items():
            target = pack / name
            if not target.exists():
                mismatched.append(name + " (missing)")
                continue
            actual = hashlib.sha256(target.read_bytes()).hexdigest()
            if actual != expected_hash:
                mismatched.append(name)
        lane.check("superlu: " + label + " manifest hashes", mismatched, [])
        # And the notices the manifest promises are actually in the pack.
        missing = [name for name in manifest.get("licenses", [])
                   if not (pack / name).exists()]
        lane.check("superlu: " + label + " ships its notices", missing, [])
        # The declared set against what the shipped adapter actually imports,
        # rather than against a literal. That is what makes the manifest a
        # checkable claim for any pack, empty set or not.
        shipped = pack / SUPERLU_LIBRARY
        if shipped.exists():
            lane.check("superlu: " + label + " declares what it imports",
                       sorted(manifest.get("dependencies", [])),
                       third_party_imports(shipped))
        # The reuse mode, recorded so a reader of a shipped pack can see that
        # BUCHAR pattern reuse was not mapped onto a value-dependent backend
        # mode. E3 is a property of the adapter; this is its paper trail.
        reuse = manifest.get("pattern_reuse", {})
        lane.check("superlu: " + label + " records conservative reuse",
                   [reuse.get("mode"), reuse.get("value_dependent_row_perm")],
                   ["SamePattern", False])


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build", choices=("dev", "stable"), default=None,
                        help="which release tree to test; BUCLE_BUILD otherwise")
    args = parser.parse_args()
    if args.build:
        os.environ["BUCLE_BUILD"] = args.build

    bucle = pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))
    build_dir = bucle.parents[2]
    print("compiler:  " + str(bucle))
    print("fixtures:  " + str(fixture_dir(build_dir)))
    if not fixture(build_dir, "good").exists():
        print("\nThe fixture providers are not built. They are ordinary targets "
              "of the release presets:\n"
              "    cmake --build --preset build-llvm-mingw-release-<dev|stable>")
        return 2

    OUT_ROOT.mkdir(parents=True, exist_ok=True)
    lane = Lane()
    for check in (lane_no_pack, lane_configured_path, lane_executable_relative,
                  lane_refused_places, lane_negotiation, lane_phases,
                  lane_lifetime, lane_leaky, lane_hygiene,
                  lane_dependent_library,
                  lane_superlu_differential, lane_superlu_pack):
        print("\n-- " + check.__name__[5:].replace("_", " ") + " --")
        check(lane, bucle, build_dir)

    print()
    if lane.failures:
        print("FAILED: " + ", ".join(lane.failures))
        return 1
    # Skips are reported after the verdict and never change it. They are here
    # so "all lanes passed" cannot be read as "everything ran": the SuperLU
    # oracle is absent on any machine where nobody built it, and that has to be
    # visible rather than inferred from a lane nobody notices is missing.
    if lane.skips:
        print("SKIPPED (%d): %s" % (len(lane.skips), ", ".join(lane.skips)))
        print("All other provider lanes passed.")
        return 0
    print("All provider lanes passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
