#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Verify a built tree carries every notice its own notices promise.

OTHER/LICENCE-5, DG-LICENCE-G. The notices are authored files, not generated
ones, and the reason is that a generator would only move the place where a
hand-written component list can disagree with what actually ships. It would
not remove it. So the list stays authored and this reads the artefacts.

That is the discipline `tests/providers/check_direct_providers.py` already
applies to the SuperLU pack, where MC64's absence is verified against the
DLL's own symbol table rather than trusted to the packaging script. The
subject here is the same shape: a statement about what a binary contains,
which is worth exactly as much as the check behind it.

Five questions, over a built tree:

1. Is every file NOTICE promises a distribution carries actually staged?
2. Is every staged sysroot component named by the compiled-program notice?
   A library that joins `defaultLibs` without a notice entry is the silent
   drift this exists to catch.
3. Does `toolchain.json`'s `defaultLibs` list resolve entirely into the
   component groups the notice names?
4. Are the two verbatim third-party texts really the texts they claim to be,
   rather than empty or truncated files that pass an existence test?
5. Does every SPDX licence identifier used in the repository have a text in
   `LICENSES/`, and does every text there correspond to a used identifier?

The list of staged paths is duplicated in `src/cli/cmd/licence_command.cpp`,
which reports the same set from a running compiler. Question 1 compares the
two, so the duplication cannot drift.

**The bulab image (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-5-A)** carries the same
notices less the compiled-program one, all in `licenses/`, because it has no
target sysroot to keep the LLVM Project and mingw-w64 runtime texts beside.
`bulab licence` names them in its own list. Every run checks that list against
the compilers' (`check_bulab_correspondence`); `--product bulab --image`
audits a bulab image against it in both directions, and a build-tree run audits
the set CMake stages for that image under `gen/bulab_licenses`.

Usage:

    python tests/runtime/check_license_notices.py --build dev
    python tests/runtime/check_license_notices.py             # BUCLE_BUILD
    python tests/runtime/check_license_notices.py --product bulab \
        --image out/install/bulab-<version>
"""

import argparse
import json
import os
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

SYSROOT_REL = "lib/targets/x86_64-windows-ucrt"
LICENCE_DIR_REL = "licenses"

# Question 4. A marker that a truncated or placeholder file would not carry,
# taken from deep enough inside each text to prove the whole file arrived.
VERBATIM_MARKERS = {
    f"{SYSROOT_REL}/LICENSE.TXT": (
        "LLVM Exceptions to the Apache 2.0 License",
        "University of Illinois",
    ),
    f"{SYSROOT_REL}/COPYING.MinGW-w64-runtime.txt": (
        "MinGW-w64 runtime licensing",
        "gdtoa",
    ),
    f"{LICENCE_DIR_REL}/nlohmann-json.licence.mit": ("Niels Lohmann",),
    f"{LICENCE_DIR_REL}/cxxopts.licence.mit": ("Jarryd Beck",),
    # Creative Commons' own legal code, which governs the example results.
    f"{LICENCE_DIR_REL}/CC-BY-4.0.txt": (
        "Attribution 4.0 International",
        "Section 8 -- Interpretation.",
    ),
}

# Question 2/3. Every member of the staged sysroot, mapped to the component
# group NOTICE-COMPILED-PROGRAM.txt states it under. An allowlist rather than
# a pattern: a file nobody anticipated fails, and gets classified by whoever
# added it.
SYSROOT_COMPONENTS = {
    "crt/crt2.o": "mingw-w64",
    "crt/crtbegin.o": "mingw-w64",
    "crt/crtend.o": "mingw-w64",
    "lib/libmingw32.a": "mingw-w64",
    "lib/libmingwex.a": "mingw-w64",
    "lib/libmoldname.a": "mingw-w64",
    "lib/libmsvcrt.a": "mingw-w64",
    "lib/libkernel32.a": "mingw-w64",
    "lib/libadvapi32.a": "mingw-w64",
    "lib/libshell32.a": "mingw-w64",
    "lib/libuser32.a": "mingw-w64",
    # BUCLE/NETWORKING. Staged so a program that selected the socket fragment
    # can link, and absent from `defaultLibs` on purpose (DG-NET-C), so it is
    # the first sysroot member that is present without every program naming it.
    # The component group is unchanged: it is a mingw-w64 import library like
    # the four beside it, and the notice already states that component.
    "lib/libws2_32.a": "mingw-w64",
    "lib/libunwind.a": "llvm",
    "builtins/libclang_rt.builtins-x86_64.a": "llvm",
    "LICENSE.TXT": "notice",
    "COPYING.MinGW-w64-runtime.txt": "notice",
    "toolchain.json": "manifest",
}

# The spelling each component group must appear under in the program notice.
COMPONENT_EVIDENCE = {
    "mingw-w64": "mingw-w64",
    "llvm": "compiler-rt builtins",
}

# `defaultLibs` names a library either as a bare name resolved against
# `libraryDirs`, or as a path relative to the sysroot root.
DEFAULT_LIB_PATHS = {
    "mingw32": "lib/libmingw32.a",
    "mingwex": "lib/libmingwex.a",
    "moldname": "lib/libmoldname.a",
    "msvcrt": "lib/libmsvcrt.a",
    "kernel32": "lib/libkernel32.a",
    "advapi32": "lib/libadvapi32.a",
    # BUCLE/NETWORKING. Not in `defaultLibs` (DG-NET-C) and so never looked up
    # through this table today; it is here so the two tables stay symmetric, and
    # so a later phase that did put Winsock in defaultLibs would resolve to a
    # path this audit already accounts for rather than to a bare name it cannot.
    "ws2_32": "lib/libws2_32.a",
    "shell32": "lib/libshell32.a",
    "user32": "lib/libuser32.a",
    "unwind": "lib/libunwind.a",
}


class Report:
    """Collects failures so one run names every defect, not just the first."""

    def __init__(self) -> None:
        self.failures: list[str] = []
        self.checks = 0

    def check(self, ok: bool, message: str) -> bool:
        self.checks += 1
        if not ok:
            self.failures.append(message)
        return ok

    def fail(self, message: str) -> None:
        self.checks += 1
        self.failures.append(message)


COMPILER_LICENCE_SOURCE = "src/cli/cmd/licence_command.cpp"
# `bulab licence` (DG-BUCLE-LAB-1-D) reports the same files at the bulab
# image's paths (DG-BUCLE-LAB-5-A).
BULAB_LICENCE_SOURCE = "src/tools/bulab/commands/licence_command.cpp"
# The compilers' notices bulab does not carry: it builds no program.
BULAB_OMITS = {f"{LICENCE_DIR_REL}/NOTICE-COMPILED-PROGRAM.txt"}
# The two texts the BUCHAR image keeps with its sysroot, and the names the
# bulab image gives them in licenses/. NOTICE states both names.
BULAB_RENAMED = {
    f"{SYSROOT_REL}/LICENSE.TXT": f"{LICENCE_DIR_REL}/LLVM-LICENSE.TXT",
    f"{SYSROOT_REL}/COPYING.MinGW-w64-runtime.txt":
        f"{LICENCE_DIR_REL}/COPYING.MinGW-w64-runtime.txt",
}
# Where a build tree stages the bulab image's licences, relative to the build
# tree's root (CMakeLists.txt, `_BULAB_LICENCE_STAGE`).
BULAB_STAGE_REL = "gen/bulab_licenses"


def staged_paths_from_cli_source(rel: str = COMPILER_LICENCE_SOURCE) -> list[str]:
    """The paths a `licence` command reports on, read from its own source.

    Parsed rather than restated, so the two lists are one list.
    """
    source = (ROOT / rel).read_text(encoding="utf-8")
    match = re.search(
        r"kStagedNotices\[\]\s*=\s*\{(.*?)\};", source, re.DOTALL
    )
    if match is None:
        raise SystemExit(
            "check_license_notices: kStagedNotices is no longer a brace-"
            f"initialised array in {rel}, so this check can no longer read "
            "what the command reports. Repair the parse rather than deleting "
            "the check."
        )
    return re.findall(r'"([^"]+)"', match.group(1))


def bulab_expected() -> list[str]:
    """The bulab image's notices, derived from the compilers' list."""
    return [BULAB_RENAMED.get(rel, rel)
            for rel in staged_paths_from_cli_source()
            if rel not in BULAB_OMITS]


def check_bulab_correspondence(report: Report) -> None:
    """`bulab licence` names exactly the compilers' notices, as bulab ships them.

    A file only bulab names would be one no build stages; a file it leaves out
    would ship unreported, or not ship with the tool it covers.
    """
    expected = set(bulab_expected())
    named = set(staged_paths_from_cli_source(BULAB_LICENCE_SOURCE))
    for rel in sorted(named - expected):
        report.fail(
            f"bulab licence reports on {rel}, which is not one of the "
            f"compilers' notices as the bulab image places them")
    for rel in sorted(expected - named):
        report.fail(
            f"bulab licence does not report on {rel}, which covers bulab and "
            f"the bulab image carries")
    report.check(not (named - expected) and not (expected - named),
                 "bulab licence and the compilers' list disagree")


def check_bulab_licences(report: Report, licences: pathlib.Path,
                         label: str) -> None:
    """A bulab licences directory holds exactly what `bulab licence` names."""
    names = [pathlib.PurePosixPath(rel).name
             for rel in staged_paths_from_cli_source(BULAB_LICENCE_SOURCE)]
    if not licences.is_dir():
        report.fail(f"{label}: no bulab licence directory at {licences}")
        return
    present = sorted(p.name for p in licences.iterdir() if p.is_file())
    for name in names:
        path = licences / name
        report.check(path.is_file() and path.stat().st_size > 0,
                     f"{label}: {name} is missing or empty")
    for name in present:
        report.check(name in names,
                     f"{label}: {name} ships, but bulab licence does not "
                     f"report on it")


def check_staged_files(report: Report, binroot: pathlib.Path,
                       expected: list[str]) -> None:
    """Question 1: the tree carries what NOTICE says it carries."""
    notice = (ROOT / "NOTICE").read_text(encoding="utf-8")
    for rel in expected:
        path = binroot / rel
        report.check(
            path.is_file() and path.stat().st_size > 0,
            f"staged notice missing or empty: {rel}",
        )
        # NOTICE lists them by base name inside two directory headings.
        report.check(
            pathlib.PurePosixPath(rel).name in notice,
            f"NOTICE does not name the file the compiler reports on: {rel}",
        )


def bulab_layout(directory: str) -> dict[str, str]:
    """Where a bulab licences directory keeps each verbatim text."""
    return {rel: f"{directory}/"
                 f"{pathlib.PurePosixPath(BULAB_RENAMED.get(rel, rel)).name}"
            for rel in VERBATIM_MARKERS}


def check_verbatim_texts(report: Report, binroot: pathlib.Path,
                         layout: dict[str, str] | None = None) -> None:
    """Question 4: a staged third-party text is the whole text.

    `layout` maps each text to where another layout keeps it: the bulab image
    and its build-tree stage keep all of them in one directory.
    """
    for original, markers in VERBATIM_MARKERS.items():
        rel = (layout or {}).get(original, original)
        path = binroot / rel
        if not path.is_file():
            report.fail(f"verbatim licence text missing: {rel}")
            continue
        text = path.read_text(encoding="utf-8", errors="replace")
        for marker in markers:
            report.check(
                marker in text,
                f"{rel} does not contain '{marker}'; the staged file is not "
                f"the text it is presented as",
            )


def check_sysroot_components(report: Report, binroot: pathlib.Path) -> None:
    """Questions 2 and 3: nothing ships that no notice accounts for."""
    sysroot = binroot / SYSROOT_REL
    if not sysroot.is_dir():
        report.fail(
            f"no target sysroot at {SYSROOT_REL}; either the build did not "
            f"stage one, or BUCLE_TARGET_SYSROOT_SOURCE was unset"
        )
        return

    program_notice = (ROOT / "NOTICE-COMPILED-PROGRAM.txt").read_text(
        encoding="utf-8"
    )

    staged = sorted(
        p.relative_to(sysroot).as_posix()
        for p in sysroot.rglob("*")
        if p.is_file()
    )
    for rel in staged:
        group = SYSROOT_COMPONENTS.get(rel)
        if group is None:
            report.fail(
                f"{SYSROOT_REL}/{rel} is staged into every compiled program "
                f"but is classified by no component group here; add it to "
                f"SYSROOT_COMPONENTS and to NOTICE-COMPILED-PROGRAM.txt"
            )
            continue
        # BUCLE/NETWORKING made "linked into every program" no longer true of
        # every member: libws2_32.a is staged so that a program which selected
        # the socket fragment can link, and reaches no other program's link line
        # (DG-NET-C). The obligation is unchanged - it ships in the sysroot and
        # may end up inside a program, so the notice must account for it - so
        # the check is the same and only its wording had to stop overstating.
        report.check(
            pathlib.PurePosixPath(rel).name in program_notice
            or group in ("manifest",),
            f"NOTICE-COMPILED-PROGRAM.txt does not name {rel}, which this "
            f"compiler ships and can link into a program",
        )
    for rel in SYSROOT_COMPONENTS:
        report.check(
            rel in staged,
            f"SYSROOT_COMPONENTS names {rel}, which the build does not stage",
        )

    for group, evidence in COMPONENT_EVIDENCE.items():
        report.check(
            evidence in program_notice,
            f"NOTICE-COMPILED-PROGRAM.txt carries no statement for the "
            f"{group} component group (looked for '{evidence}')",
        )

    manifest = sysroot / "toolchain.json"
    if not manifest.is_file():
        report.fail(f"{SYSROOT_REL}/toolchain.json is missing")
        return
    spec = json.loads(manifest.read_text(encoding="utf-8"))
    linked = set(spec.get("startupObjects", []))
    if spec.get("crtEndObject"):
        linked.add(spec["crtEndObject"])
    for entry in spec.get("defaultLibs", []):
        linked.add(DEFAULT_LIB_PATHS.get(entry, entry))
    for rel in sorted(linked):
        report.check(
            rel in SYSROOT_COMPONENTS,
            f"toolchain.json links '{rel}', which no component group here "
            f"accounts for; a library can not enter a program unnoticed",
        )


def check_spdx_texts(report: Report) -> None:
    """Question 5: every identifier in use has a text, and the reverse."""
    available = {
        p.stem for p in (ROOT / "LICENSES").glob("*.txt")
    }
    # The tags are stamped across the tree; the directory statements and the
    # map are what a directory is actually covered *by*, so they are the set
    # that has to be complete.
    sources = [ROOT / "COPYRIGHT", ROOT / "LICENSE"]
    sources += [
        candidate
        for candidate in (ROOT / "editors" / "LICENSE",
                          ROOT / "graphics" / "LICENSE",
                          ROOT / "tests" / "LICENSE",
                          ROOT / "examples" / "LICENSE",
                          ROOT / "src" / "gen" / "templates" / "LICENSE")
        if candidate.is_file()
    ]
    statements = "\n".join(
        path.read_text(encoding="utf-8") for path in sources
    )

    tagged: set[str] = set()
    for identifier in re.findall(
        r"SPDX-License-Identifier:\s*([A-Za-z0-9.\- ]+)", statements
    ):
        for part in identifier.split(" WITH "):
            tagged.add(part.strip())

    for identifier in sorted(tagged):
        report.check(
            identifier in available,
            f"licence identifier '{identifier}' is used but LICENSES/ holds "
            f"no text for it",
        )
    # The reverse, against the prose rather than the tags: COPYRIGHT names
    # each identifier in its directory map, so a text nobody refers to is a
    # text that ships without a statement saying what it governs.
    for identifier in sorted(available):
        report.check(
            identifier in statements,
            f"LICENSES/{identifier}.txt is present but no licence statement "
            f"refers to that identifier",
        )


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Verify a built tree carries the notices it promises.",
    )
    parser.add_argument(
        "--build",
        choices=bucle_locator.PRESETS,
        help="which release tree to check; BUCLE_BUILD otherwise",
    )
    # BUCHAR/INSTALL-2 S3. The five questions are about a directory holding
    # staged notices and a sysroot, and an install image is one - the layout
    # is the same, which is DG-INSTALL-1-B working as intended. Pointing this
    # gate at the image is therefore an option rather than a second checker.
    parser.add_argument(
        "--image",
        type=pathlib.Path,
        help="audit an installed image instead of a build tree",
    )
    parser.add_argument(
        "--product",
        choices=("buchar", "bulab"),
        default="buchar",
        help="which product's image --image is (default buchar)",
    )
    args = parser.parse_args()
    if args.product == "bulab" and not args.image:
        print("error: --product bulab audits a bulab image; name it with "
              "--image", file=sys.stderr)
        return 2
    if args.build and args.image:
        print("error: --build and --image name two different trees; pass one",
              file=sys.stderr)
        return 2
    if args.build:
        os.environ["BUCLE_BUILD"] = args.build

    if args.image:
        binroot = args.image.resolve()
        print("image:     " + str(binroot))
    else:
        binroot = bucle_locator.resolve_dir(root=ROOT)
        print("tree:      " + str(binroot))

    report = Report()
    check_bulab_correspondence(report)
    if args.product == "bulab":
        # DG-BUCLE-LAB-5-A: one licenses/ directory and no sysroot, so the
        # verbatim texts are read at the names the bulab image gives them.
        check_staged_files(report, binroot,
                           staged_paths_from_cli_source(BULAB_LICENCE_SOURCE))
        check_bulab_licences(report, binroot / LICENCE_DIR_REL, "bulab image")
        check_verbatim_texts(report, binroot, bulab_layout(LICENCE_DIR_REL))
    else:
        check_staged_files(report, binroot, staged_paths_from_cli_source())
        check_verbatim_texts(report, binroot)
        check_sysroot_components(report, binroot)
        if not args.image:
            # A build tree also stages the bulab image's set, at the build
            # tree's root rather than beside the executables in bin/<config>.
            build_root = binroot.parents[1]
            check_bulab_licences(report, build_root / BULAB_STAGE_REL,
                                 "bulab stage")
            check_verbatim_texts(report, build_root,
                                 bulab_layout(BULAB_STAGE_REL))
    check_spdx_texts(report)

    if report.failures:
        print(f"\nFAIL: {len(report.failures)} of {report.checks} checks")
        for failure in report.failures:
            print("  - " + failure)
        return 1
    print(f"OK: {report.checks} checks; the staged notices account for every "
          f"component that ships")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
