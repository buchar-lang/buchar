#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Refuse a binary - or a tracked file - that states where it was built.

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

BUCLE/REPRO-2 closed three holes in the scan rather than in the remedy. The
scan reached only a staged image, so a library built for a benchmark lane and
never staged was unscanned; a zip hid its payload from a byte search, so the
shipped `.vsix` reported clean whatever it held; and the whole scan was over
binaries, while the same disclosure arrives by a second route - a path typed
into a tracked file, which DG-IP-D found in four phase logs.

WHAT COUNTS AS A FAILURE

An occurrence of a refused root, in any spelling. That rule is narrower than
"an absolute path" and the difference is deliberate, because the wider rule
cannot pass and never could:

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

  * Over tracked files the wider rule is no better: fifty of them name a
    drive-rooted path, and almost all of them mean it. `C:\\Windows\\System32`
    is what a child-process test spawns, `C:/Program Files/...` is where a
    how-to tells a reader to install a toolchain, and the sandbox lane names
    `C:\\Users\\WDAGUtilityAccount` because that is the fixed account Windows
    Sandbox runs as. None of those is anybody's private layout.

This checker therefore answers exactly the question this repository controls:
did *we* put one of our own roots in. A leak of some other shape - a hardcoded
install prefix, say - is outside it, and would need the vendor baseline that
DG-REPRO-A declined.

WHICH ROOTS ARE REFUSED

Derived from the live environment, never written down here. Writing a host
path into a tracked checker would be the very disclosure the checker exists to
prevent, so the roots come from `git worktree list`, from the build tree, and
from the user profile directory:

  * every worktree of this repository, because a phase log written in one
    worktree can name another - `docs-update-17.md` names the codex worktree;
  * their common ancestor, when it is at least one component below a drive
    root, so a sibling worktree that has since been removed is still refused;
  * the build tree, when it was configured outside the repository;
  * the user profile directory, which a binary of ours never states but an
    author quoting a command sometimes does.

The cost of deriving them is that the answer is machine-specific: a checkout
on another machine refuses that machine's roots and cannot see a path left
behind by this one. The scan is the author's guard at the moment of writing,
which is where it has to work.

WHAT IS SCANNED

`--build` scans every file in the resolved tree's `bin/Release`, which is the
set a release image is cut from, plus the fragment bitcode under
`gen/runtime_fragments`, plus `out/package/` - the provider packs
`build_superlu_provider.ps1` stages and the archives CPack writes. That third
group is BUCLE/REPRO-2's: `--image` proves the property for a binary that
reached an image, and a library built for a benchmark lane never reaches one.

The bitcode is not shipped and cannot fail a release on its own; it is scanned
because it is where the defect lives, so a regression names the fragment that
reintroduced it instead of only the executable that embedded it.

The staged sysroot under `bin/Release/lib/targets` is scanned with everything
else rather than excused. It is copied verbatim from outside this repository,
so it should contain no path of ours - and if it ever does, that is worth
hearing about rather than filtering out.

`--image` scans a staged install image as one group, unchanged: everything in
it is shipped by definition, and the image gate in `check_install_image.py`
answers for that image and for nothing beside it.

`--tracked` scans every tracked file instead. Not only text: a path inside a
tracked icon or fixture is worth hearing about too, and reading them costs
nothing next to the archives.

CONTAINERS

A zip is opened and its members scanned, recursively, because a byte search
over the container reports clean whatever the container holds. That is the
shipped `.vsix`, which `BUCHAR/INSTALL-2B` had to decompress by hand, and the
release archive CPack writes under `out/package/`.

Every other compressed form is *reported* rather than trusted. The Inno Setup
installer is the one that matters: its payload is LZMA, nothing here can open
it, and a silent pass over it would be a false negative on the single file a
user downloads. Its payload is the image, which `--image` scans before
packaging, so the report is advisory and not a failure - but it is printed, so
nobody reads a clean line as an answer about bytes nobody looked at.

USAGE

    python tests/runtime/check_reproducible_paths.py --build dev
    python tests/runtime/check_reproducible_paths.py --image out/install/0.1.0-buchar
    python tests/runtime/check_reproducible_paths.py --tracked

`--build` picks the tree, as every harness command does. Without it the
standard resolution applies: BUCLE=<path>, then BUCLE_BUILD=dev|stable, then
the only tree that is built.
"""

import argparse
import io
import os
import pathlib
import subprocess
import sys
import zipfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / "harness"))

import bucle_locator  # noqa: E402


# A needle is listed at most this many times per file. The count is always
# exact; the listing is capped because 62 identical answers say nothing the
# first three did not.
MAX_REPORTED = 3

# How much of the surrounding bytes to print beside a hit. Enough to show which
# fragment's `source_filename` it is, and no more.
CONTEXT = 72

# A zip inside a zip is ordinary - the release archive carries the `.vsix` -
# so descending is not optional. Two levels is what the shipped set needs; the
# limit exists so that a crafted archive cannot make this run forever.
MAX_CONTAINER_DEPTH = 3

# A member larger than this is reported rather than decompressed. Nothing the
# release ships comes close, so the cap never fires in practice; it is here so
# that an archive claiming a 40 GiB member cannot exhaust memory.
MAX_MEMBER_BYTES = 64 * 1024 * 1024

# Compressed forms this scan cannot open, by their leading bytes. A byte search
# over one of these answers about the compressed stream and not about its
# contents, so it is named rather than counted as clean.
COMPRESSED_SIGNATURES = (
    (b"7z\xbc\xaf\x27\x1c", "7-Zip archive"),
    (b"\xd0\xcf\x11\xe0\xa1\xb1\x1a\xe1", "compound file (.msi)"),
    (b"MSCF", "cabinet"),
    (b"\x1f\x8b", "gzip stream"),
    (b"\xfd7zXZ\x00", "xz stream"),
    (b"BZh", "bzip2 stream"),
    (b"\x28\xb5\x2f\xfd", "zstd stream"),
    (b"Rar!\x1a\x07", "RAR archive"),
)

# An Inno Setup installer is a PE, so it has no magic of its own; this marker
# is in every one CPack produces and is what distinguishes it from an ordinary
# executable the scan can answer for. It is looked for only in a PE, because
# the marker is a plain string and this file itself contains it.
INNO_MARKER = b"inno setup setup data"
PE_MAGIC = b"MZ"

# Tracked files that carry a refused root today and cannot be edited from here.
# Each is excused by name and for a stated reason, never by pattern: the point
# of the scan is that the NEXT file to acquire one fails, and a pattern would
# excuse that one too.
#
# None of these is a residue this phase declined to clean. Four are phase logs,
# which DT5 makes immutable - "the file is never rewritten... its value is that
# an old one says what was believed at the time" - so redacting them is not
# available to any phase, and DG-IP-D's resolution is a content replacement
# applied by `OTHER/IP-1`'s filter pass to every version of every file, which
# removes these entries along with their history. The fifth is agent safety
# configuration the repository policy forbids editing unless asked.
TRACKED_EXCEPTIONS = (
    (".claude/settings.json",
     "agent permission rules, whose subject IS a path on this machine. "
     "AGENTS.md forbids editing .claude/ safety configuration unless asked, "
     "and whether the directory is published at all is DG-IP-B's."),
    ("docs/references/development/logs/buchar-install-2b.md",
     "DT5 log. The path is the prefix-map negative control's own output - "
     "the string the flag removes - so quoting it is the evidence."),
    ("docs/references/development/logs/buchar-install-2b.spec.md",
     "DT5 log. Three measured `__FILE__` stems from the unfixed SuperLU "
     "build, quoted as the defect they record."),
    ("docs/references/development/logs/bucle-harn-6.md",
     "DT5 log. A verbatim `!DIFile` line, which is the record REPRO-1 "
     "exists to remove and cannot be paraphrased without losing it."),
    ("docs/references/development/logs/docs-update-17.md",
     "DT5 log. A link written as an absolute path into a sibling worktree. "
     "Not named by DG-IP-D, which counted three logs; this is a fourth."),
)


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


def build_needles(roots):
    """The lowered byte needles, one per root, spelling and encoding."""
    needles = []
    for label, root in roots.items():
        for text in spellings(root):
            for encoding, raw in encodings(text.lower()):
                needles.append(("%s, as %s" % (label, text), encoding, raw))
    return needles


def worktree_roots(repo_root):
    """Every worktree of this repository, this one included.

    A phase log written in one worktree can name another, which is how
    `docs-update-17.md` came to carry a path this worktree does not own. Read
    rather than assumed, because AGENTS.md says to identify worktrees with
    this command and never from a filesystem path.
    """
    try:
        out = subprocess.run(["git", "worktree", "list", "--porcelain"],
                             cwd=str(repo_root), capture_output=True,
                             text=True, check=True).stdout
    except (OSError, subprocess.CalledProcessError):
        return [repo_root]
    found = [pathlib.Path(line[len("worktree "):].strip()).resolve()
             for line in out.splitlines() if line.startswith("worktree ")]
    return found or [repo_root]


def common_ancestor(paths):
    """The deepest directory holding all of them, or None.

    None when they span drives, and None for a bare drive root: refusing a
    whole drive would match every absolute path on it, which is the wide rule
    this checker exists not to be.
    """
    try:
        shared = pathlib.Path(os.path.commonpath([str(p) for p in paths]))
    except ValueError:
        return None
    return shared if len(shared.parts) >= 2 else None


def refused_roots(repo_root, build_dir, tracked):
    """What this run refuses, labelled for the report.

    The build tree normally sits inside the repository, so naming it is usually
    redundant - but a tree configured elsewhere would otherwise go unchecked,
    and the redundancy costs one substring search.

    A tracked file is a wider surface than a binary this build produced: it can
    name a sibling worktree, or a path under the author's profile directory
    that no compiler ever wrote. Those two roots are therefore added for
    `--tracked` and not for a binary scan, where the profile directory would
    only report the toolchain's own archives.
    """
    roots = {"the repository root": repo_root}
    if build_dir is not None and repo_root not in build_dir.parents:
        roots["the build tree root"] = build_dir
    if not tracked:
        return roots

    trees = worktree_roots(repo_root)
    siblings = [tree for tree in sorted(trees) if tree != repo_root]
    for index, tree in enumerate(siblings):
        roots["a sibling worktree (%d of %d)" % (index + 1, len(siblings))] = tree
    shared = common_ancestor(trees)
    if shared is not None and shared not in trees:
        roots["the directory holding the worktrees"] = shared
    try:
        home = pathlib.Path.home().resolve()
    except (OSError, RuntimeError):
        home = None
    if home is not None and len(home.parts) >= 2:
        roots["the user profile directory"] = home
    return roots


def indent(lines, by=4):
    return [" " * by + line for line in lines]


def scan_blob(blob, needles):
    """Every hit in these bytes, already formatted, plus the lowered copy.

    Lowered once per blob rather than once per needle. ASCII bytes lower in
    place and the interleaved zeros of UTF-16LE are left alone, so one copy
    serves both encodings.
    """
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
        found.append("%dx %s (%s)" % (len(offsets), label, encoding))
        for offset in offsets[:MAX_REPORTED]:
            window = blob[offset:offset + CONTEXT]
            text = window.decode("utf-16-le" if encoding == "utf-16le"
                                 else "utf-8", errors="replace")
            text = "".join(c if c.isprintable() else "." for c in text)
            found.append("    0x%08x  %s" % (offset, text))
        if len(offsets) > MAX_REPORTED:
            found.append("    ... and %d more" % (len(offsets) - MAX_REPORTED))
    return found, lowered


def opaque_kind(blob, lowered):
    """What this blob is compressed as, when the scan cannot open it."""
    for magic, name in COMPRESSED_SIGNATURES:
        if blob.startswith(magic):
            return name
    if blob.startswith(PE_MAGIC) and INNO_MARKER in lowered:
        return "Inno Setup installer"
    return None


def is_zip(blob):
    return blob[:4] in (b"PK\x03\x04", b"PK\x05\x06", b"PK\x07\x08")


def scan_bytes(blob, needles, where, depth=0):
    """Hits and opaque-container notes for one blob, descending into zips.

    `where` names the blob for a note. Hits inside a member are reported under
    the member's name, so a failure reads as the file plus the path inside it.
    """
    found, lowered = scan_blob(blob, needles)
    notes = []

    if is_zip(blob) and depth < MAX_CONTAINER_DEPTH:
        try:
            archive = zipfile.ZipFile(io.BytesIO(blob))
        except (zipfile.BadZipFile, OSError) as exc:
            notes.append("%s: zip could not be opened: %s" % (where, exc))
            return found, notes
        with archive:
            for info in archive.infolist():
                if info.is_dir():
                    continue
                if info.file_size > MAX_MEMBER_BYTES:
                    notes.append("%s: member %s is %d bytes and was not read"
                                 % (where, info.filename, info.file_size))
                    continue
                try:
                    member = archive.read(info)
                except (zipfile.BadZipFile, RuntimeError, OSError) as exc:
                    notes.append("%s: member %s could not be read: %s"
                                 % (where, info.filename, exc))
                    continue
                inner, inner_notes = scan_bytes(
                    member, needles,
                    "%s -> %s" % (where, info.filename), depth + 1)
                notes += inner_notes
                if inner:
                    found.append("in member %s" % info.filename)
                    found += indent(inner)
        return found, notes

    kind = opaque_kind(blob, lowered)
    if kind is not None:
        notes.append("%s: %s - a byte scan cannot answer for its payload"
                     % (where, kind))
    return found, notes


def scan_file(path, needles, where):
    """Every hit in one file, already formatted. Empty means clean."""
    try:
        blob = path.read_bytes()
    except OSError as exc:
        return ["    could not be read: %s" % exc], []
    found, notes = scan_bytes(blob, needles, where)
    return indent(found), notes


def scanned_groups(build_dir, repo_root, image=False):
    """The groups, in the order they are reported, with their roots.

    An image is one group: everything in it is shipped by definition, and it
    carries no `gen/runtime_fragments` - the bitcode is inside the executable
    by then, which is exactly why scanning the image is the stronger form of
    this check rather than a convenience.

    `out/package/` is BUCLE/REPRO-2's group and is repository-relative rather
    than preset-relative, because that is where it sits: the provider packs the
    build script stages, and the archives CPack writes. Its point is that
    neither has to reach an image to be scanned.

    A group carries its own root because it is what a member is named against.
    `out/package/` is not under the build tree, so naming it against one would
    print a member as two levels of `..` and tell the reader where it is not.
    """
    if image:
        return [("image", build_dir)]
    return [
        ("shipped", build_dir / "bin" / "Release"),
        ("fragment bitcode", build_dir / "gen" / "runtime_fragments"),
        ("staged packages", repo_root / "out" / "package"),
    ]


def scanned_files(groups):
    """Every file in those groups, named relative to its own group root."""
    files = []
    for group, root in groups:
        if not root.is_dir():
            continue
        for path in sorted(root.rglob("*")):
            if path.is_file():
                files.append((group, path, os.path.relpath(path, root)))
    return files


def tracked_files(repo_root):
    """Every file Git tracks, as repository-relative posix paths."""
    out = subprocess.run(["git", "ls-files", "-z"], cwd=str(repo_root),
                         capture_output=True, text=True, check=True).stdout
    return sorted(name for name in out.split("\0") if name)


def report_notes(notes):
    if not notes:
        return
    print("Containers a byte scan cannot open:")
    for note in notes:
        print("  %s" % note)
    print()


def report_exceptions(matched):
    """Print the excused set, marking any entry that no longer matches."""
    print("Excused by name, %d of %d matching today:"
          % (len(matched), len(TRACKED_EXCEPTIONS)))
    for name, reason in TRACKED_EXCEPTIONS:
        print("  %s %s" % (" " if name in matched else "*", name))
        print("      %s" % reason)
    if len(matched) != len(TRACKED_EXCEPTIONS):
        print()
        print("  * no longer matches. That is advisory, not a failure: the")
        print("    refused roots come from the live worktree list, so a")
        print("    checkout with fewer worktrees legitimately sees fewer of")
        print("    these. Remove the entry only after confirming the file")
        print("    itself no longer carries the path.")
    print()


def run_tracked(repo_root, needles):
    """The scan over tracked files. BUCLE/REPRO-2, for DG-IP-G."""
    excused = {name for name, _ in TRACKED_EXCEPTIONS}
    names = tracked_files(repo_root)

    failures = 0
    matched = set()
    notes = []
    for name in names:
        hits, file_notes = scan_file(repo_root / name, needles, name)
        notes += file_notes
        if not hits:
            continue
        if name in excused:
            matched.add(name)
            continue
        failures += 1
        print("FAIL  %s" % name)
        for line in hits:
            print(line)
        print()

    report_notes(notes)
    report_exceptions(matched)

    print("%d tracked files scanned, %d carrying a refused root."
          % (len(names), failures))
    if failures:
        print()
        print("A refused root in a tracked file publishes the maintainer's")
        print("directory layout to everyone who clones the repository - the")
        print("same disclosure BUCLE/REPRO-1 and BUCHAR/INSTALL-2B removed")
        print("from binaries, arriving by a route neither scanned. Rewrite the")
        print("path as a repository-relative one, or elide the private part.")
        print("If the file genuinely cannot be edited, add it to")
        print("TRACKED_EXCEPTIONS with the reason, never a pattern.")
        return 1

    print("No tracked file states a refused root.")
    return 0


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
    # BUCLE/REPRO-2, for DG-IP-G: the same scan over what the repository
    # publishes as text, which is the second route the same disclosure takes.
    parser.add_argument("--tracked", action="store_true",
                        help="audit every tracked file instead of a build tree")
    args = parser.parse_args()

    chosen = [name for name, value in (("--build", args.build),
                                       ("--image", args.image),
                                       ("--tracked", args.tracked)) if value]
    if len(chosen) > 1:
        print("error: %s name different trees; pass one" % " and ".join(chosen),
              file=sys.stderr)
        return 2

    repo_root = bucle_locator.repo_root()

    if args.tracked:
        roots = refused_roots(repo_root, None, tracked=True)
        print("tracked:    %s" % repo_root)
        for label, root in roots.items():
            print("refusing:   %s  (%s)" % (root, label))
        print()
        return run_tracked(repo_root, build_needles(roots))

    if args.image:
        # Any product's image: the scan is the same, so name the image itself
        # rather than one product's executable in it.
        build_dir = args.image.resolve()
        executable = build_dir
    else:
        executable = pathlib.Path(bucle_locator.resolve_or_exit(args.build))
        # bin/Release/bucle.exe -> the build tree that produced it.
        build_dir = executable.parent.parent.parent

    roots = refused_roots(repo_root, build_dir, tracked=False)
    needles = build_needles(roots)

    print("%-11s %s" % ("image:" if args.image else "bucle:", executable))
    if not args.image:
        print("build tree: %s" % build_dir)
    for label, root in roots.items():
        print("refusing:   %s  (%s)" % (root, label))
    print()

    groups = scanned_groups(build_dir, repo_root, image=bool(args.image))
    for group, root in groups:
        print("group:      %-16s %s%s"
              % (group, root, "" if root.is_dir() else "   (absent)"))
    print()

    files = scanned_files(groups)
    if not files:
        print("error: the resolved tree holds nothing to scan", file=sys.stderr)
        return 2

    failures = 0
    notes = []
    for group, path, shown in files:
        hits, file_notes = scan_file(path, needles, "[%s] %s" % (group, shown))
        notes += file_notes
        if not hits:
            continue
        failures += 1
        print("FAIL  [%s] %s" % (group, shown))
        for line in hits:
            print(line)
        print()

    report_notes(notes)

    print("%d files scanned, %d carrying a build path." % (len(files), failures))
    if failures:
        print()
        print("A build path inside a binary means two worktrees do not produce")
        print("the same bytes, and that a distributed copy states the layout of")
        print("the machine that built it. If the file is fragment bitcode or an")
        print("executable that embeds it, the remedy lives in")
        print("bucle_add_runtime_fragment: -ffile-prefix-map, and a source path")
        print("passed relative to the WORKING_DIRECTORY. Neither closes both of")
        print("clang's two records on its own. A compile that does not go")
        print("through that function states the flag itself.")
        return 1

    print("No binary states where it was built.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
