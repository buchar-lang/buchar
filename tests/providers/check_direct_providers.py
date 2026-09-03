#!/usr/bin/env python3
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

Usage:
    python tests/providers/check_direct_providers.py --build <dev|stable>
    python tests/providers/check_direct_providers.py            # BUCLE_BUILD

Exit code 0 when every lane passes. Artifacts go under local/tmp/ per
repository policy; nothing is written into a build tree.
"""

import argparse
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

    def check(self, name, actual, expected):
        if actual == expected:
            print("[ok] " + name)
        else:
            print("[FAIL] " + name)
            print("       expected: " + repr(expected))
            print("       actual:   " + repr(actual))
            self.failures.append(name)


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


def fixture_dir(build_dir: pathlib.Path) -> pathlib.Path:
    return build_dir / "providers" / "fixtures"


def fixture(build_dir: pathlib.Path, name: str) -> pathlib.Path:
    return fixture_dir(build_dir) / ("buchar_direct_" + name + "_v1.dll")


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


def lines_of(result) -> list:
    return [line.strip() for line in result.stdout.strip().splitlines()
            if line.strip()]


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
                  lane_lifetime, lane_leaky, lane_hygiene):
        print("\n-- " + check.__name__[5:].replace("_", " ") + " --")
        check(lane, bucle, build_dir)

    print()
    if lane.failures:
        print("FAILED: " + ", ".join(lane.failures))
        return 1
    print("All provider lanes passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
