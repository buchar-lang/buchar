#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Refuse a binary that states where it was built.

BUCLE/REPRO-1. Two defects share one cause, and a release is the first thing
that exposes either. A binary carrying its build root is not reproducible -
two worktrees produce different bytes from one commit - and it publishes the
maintainer's directory layout to everyone who receives it. A signed release
makes the second a disclosure rather than an inconvenience.

Measured before the remedy, by this checker, on a stable tree built from the
`integration` baseline: 69 occurrences of the build root inside `buchar.exe`,
84 in `bucle.exe`, 39 in `pascalli.exe`, 36 in `bubas.exe`, and three in every
fragment's bitcode. Those three are the whole cause, and clang records them by
two mechanisms: the module's `source_filename`, and a `!DIFile(filename:,
directory:)` it emits even at `emissionKind: NoDebug`, carrying the source path
and the compilation working directory. The remedy is in
`bucle_add_runtime_fragment`: `-ffile-prefix-map` plus a source passed relative
to a `WORKING_DIRECTORY` at the repository root, because neither closes both
records alone. This file is what keeps it closed.

WHAT COUNTS AS A FAILURE

An occurrence of the repository root or of the build tree root, in any
spelling. That rule is narrower than "an absolute path" and the difference is
deliberate, because the wider rule cannot pass and never could:

  * Every binary here also carries the path where llvm-mingw itself was built,
    out of the prebuilt mingw-w64 CRT and libc++abi archives it links: 87
    occurrences in `buchar.exe` after this phase, and 69 in
    `example_lexer_text.exe`, which embeds no fragment at all - so they are
    demonstrably the toolchain's and not this build's. Nothing in this
    repository can remove them short of rebuilding the toolchain.

  * A scan of `strings`-style output for anything drive-rooted also matches
    compressed and relocation bytes - three such matches were in one
    executable - so the wider rule would need a noise filter before it could
    state anything at all.

This checker therefore answers exactly the question this build controls: did
*we* put a path in. A leak of some other shape - a hardcoded install prefix,
say - is outside it, and would need the vendor baseline that DG-REPRO-A
declined.

WHAT IS SCANNED

Every file in the resolved tree's `bin/Release`, which is the set a release
image is cut from, plus the fragment bitcode under `gen/runtime_fragments`.
The bitcode is not shipped and cannot fail a release on its own; it is scanned
because it is where the defect lives, so a regression names the fragment that
reintroduced it instead of only the executable that embedded it.

The staged sysroot under `bin/Release/lib/targets` is scanned with everything
else rather than excused. It is copied verbatim from outside this repository,
so it should contain no path of ours - and if it ever does, that is worth
hearing about rather than filtering out.

USAGE

    python tests/runtime/check_reproducible_paths.py --build dev
    python tests/runtime/check_reproducible_paths.py --image out/install/0.1.0

`--build` picks the tree, as every harness command does. Without it the
standard resolution applies: BUCLE=<path>, then BUCLE_BUILD=dev|stable, then
the only tree that is built.

`--image` scans a staged install image instead (BUCHAR/INSTALL-2 S3), as one
group. That is the tree the claim is really about - a user receives the image,
not the build - and it is the stronger form of the scan, because by then the
fragment bitcode is inside the executable rather than beside it.
"""

import argparse
import os
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / "harness"))

import bucle_locator  # noqa: E402


# A needle is listed at most this many times per file. The count is always
# exact; the listing is capped because 62 identical answers say nothing the
# first three did not.
MAX_REPORTED = 3

# How much of the surrounding bytes to print beside a hit. Enough to show which
# fragment's `source_filename` it is, and no more.
CONTEXT = 72


def spellings(root):
    """Every way this path can be written into a binary.

    CMake hands clang forward slashes, Windows hands back backslashes, and a C
    string literal that reached an executable through a source file would carry
    them doubled. Case is handled by lowercasing both sides, not here.
    """
    forward = root.as_posix()
    variants = {forward,
                forward.replace("/", "\\"),
                forward.replace("/", "\\\\")}
    return sorted(variants)


def encodings(text):
    """The byte forms a path takes inside a Windows binary.

    UTF-16 is not hypothetical here: the CLI reads its own module path as wide
    characters, so a wide literal is a shape this could arrive in.
    """
    return [
        ("utf-8", text.encode("utf-8")),
        ("utf-16le", text.encode("utf-16-le")),
    ]


def scan_file(path, needles):
    """Every hit in one file, already formatted. Empty means clean."""
    try:
        blob = path.read_bytes()
    except OSError as exc:
        return ["    could not be read: %s" % exc]

    # Lowercased once per file rather than once per needle. ASCII bytes lower
    # in place and the interleaved zeros of UTF-16LE are left alone, so one
    # copy serves both encodings.
    lowered = blob.lower()

    found = []
    for label, encoding, needle in needles:
        offsets = []
        at = lowered.find(needle)
        while at != -1:
            offsets.append(at)
            at = lowered.find(needle, at + 1)
        if not offsets:
            continue
        found.append("    %dx %s (%s)" % (len(offsets), label, encoding))
        for offset in offsets[:MAX_REPORTED]:
            window = blob[offset:offset + CONTEXT]
            if encoding == "utf-16le":
                text = window.decode("utf-16-le", errors="replace")
            else:
                text = window.decode("utf-8", errors="replace")
            text = "".join(c if c.isprintable() else "." for c in text)
            found.append("        0x%08x  %s" % (offset, text))
        if len(offsets) > MAX_REPORTED:
            found.append("        ... and %d more" % (len(offsets) - MAX_REPORTED))
    return found


def scanned_files(build_dir, image=False):
    """The groups, in the order they are reported.

    An image is one group: everything in it is shipped by definition, and it
    carries no `gen/runtime_fragments` - the bitcode is inside the executable
    by then, which is exactly why scanning the image is the stronger form of
    this check rather than a convenience.
    """
    groups = ([("image", build_dir)] if image else [
        ("shipped", build_dir / "bin" / "Release"),
        ("fragment bitcode", build_dir / "gen" / "runtime_fragments"),
    ])
    files = []
    for group, root in groups:
        if not root.is_dir():
            continue
        for path in sorted(root.rglob("*")):
            if path.is_file():
                files.append((group, path))
    return files


def main():
    parser = argparse.ArgumentParser(
        description="refuse a binary that states where it was built")
    parser.add_argument("--build", choices=bucle_locator.PRESETS,
                        help="which preset tree to audit")
    # BUCHAR/INSTALL-2 S3. The image is what a user receives, so it is the
    # tree this claim is actually about; the build tree is where the claim is
    # cheap to check during development. Both are scanned the same way - every
    # file, for the repository root spelled four ways - and only the grouping
    # differs, because an image has no gen/runtime_fragments beside it.
    parser.add_argument("--image", type=pathlib.Path,
                        help="audit an installed image instead of a build tree")
    args = parser.parse_args()

    if args.build and args.image:
        print("error: --build and --image name two different trees; pass one",
              file=sys.stderr)
        return 2

    repo_root = bucle_locator.repo_root()
    if args.image:
        build_dir = args.image.resolve()
        executable = build_dir / "buchar.exe"
    else:
        executable = pathlib.Path(bucle_locator.resolve_or_exit(args.build))
        # bin/Release/bucle.exe -> the build tree that produced it.
        build_dir = executable.parent.parent.parent

    # The build tree normally sits inside the repository, so the second needle
    # is usually redundant - but a tree configured elsewhere would otherwise go
    # unchecked, and the redundancy costs one substring search.
    roots = {"the repository root": repo_root}
    if repo_root not in build_dir.parents:
        roots["the build tree root"] = build_dir

    needles = []
    for label, root in roots.items():
        for text in spellings(root):
            for encoding, raw in encodings(text.lower()):
                needles.append(("%s, as %s" % (label, text), encoding, raw))

    print("%-11s %s" % ("image:" if args.image else "bucle:",
                        executable))
    if not args.image:
        print("build tree: %s" % build_dir)
    for label, root in roots.items():
        print("refusing:   %s  (%s)" % (root, label))
    print()

    files = scanned_files(build_dir, image=bool(args.image))
    if not files:
        print("error: the resolved tree holds nothing to scan", file=sys.stderr)
        return 2

    failures = 0
    for group, path in files:
        hits = scan_file(path, needles)
        if not hits:
            continue
        failures += 1
        print("FAIL  [%s] %s" % (group, os.path.relpath(path, build_dir)))
        for line in hits:
            print(line)
        print()

    print("%d files scanned, %d carrying a build path." % (len(files), failures))
    if failures:
        print()
        print("A build path inside a binary means two worktrees do not produce")
        print("the same bytes, and that a distributed copy states the layout of")
        print("the machine that built it. If the file is fragment bitcode or an")
        print("executable that embeds it, the remedy lives in")
        print("bucle_add_runtime_fragment: -ffile-prefix-map, and a source path")
        print("passed relative to the WORKING_DIRECTORY. Neither closes both of")
        print("clang's two records on its own.")
        return 1

    print("No binary states where it was built.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
