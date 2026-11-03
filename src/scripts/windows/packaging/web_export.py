# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Write the website export for one BUCHAR version (DOCS/WEB-1 E4).

The website is developed in its own repository (DG-WEB-1-I) and receives what
this one produces only through this folder (DG-WEB-1-J):

    out/web-export/<version>/
      docs/           BUCLE/HELP-1's corpus, rendered by this command
      examples/       examples/buchar/<the shipped bundles>, sources and results
      release/        <name>-release.json, <name>-SHA256SUMS.txt, the editor
                      downloads under editors/, and the winget manifest -
                      only when a release record is named
      identity/       graphics/web/*, and licenses/ as the build stages it
      tools/          buchar_lexer.py, the renderer's Pygments lexer in a
                      standalone form (DG-WEB-BUCHAR-LEXER-A)
      bglab/          the grammar lab, for the site's bucle/bglab section
                      (DG-BUCLE-LAB-5-B):
        docs/           the bglab documentation set, rendered here
        examples/bglab/ the starter grammars, beside docs/ as in the image
        release/        bglab's release record and checksums - only when
                        --bglab-release-record names one
      manifest.json   version, commit, dirty, trust, publishable, and the
                      SHA-256 and size of every other file

`docs/` and `examples/` sit side by side, as they do in the install image, so a
rendered page reaches an example's figures with the same relative steps there
and on the site.

**The corpus is rendered here, not copied.** `render_html_docs.py --check`
renders to memory and compares with nothing, so copying `out/docs/html/` could
export a corpus older than the pages beside it. Rendering into the export is the
one generator writing a second destination, which is what DG-HELP-1-K asks.

**The lexer is the renderer's, written for loading alone.** The site
highlights BUCHAR it publishes itself, the study page among it, with
`tools/buchar_lexer.py`: class `BucharLexer`, alias `buchar`. These three names
are export contract. The renderer's lexer reads the compiler's keyword table
from this tree, so the export freezes it into the file, and
`buchar_lexer.py --standalone` refuses a file that, loaded with only Pygments,
lexes any shipped BUCHAR differently from the renderer, or that leaves anything
beside it when loaded: a stray `__pycache__` would be hashed here and break the
site's verified import.

**One export describes one tree.** A release record names the commit it was cut
from; when it is not the commit being exported, the documentation and the
release would describe two different trees, and the export is refused.

**Publishable is carried, never decided here (DG-SIGN-1-F).** It is the release
record's own verdict. With no record there is nothing to download, so the
export says `publishable: false` and `trust: none`, and `release/` is absent.
An unpublishable winget manifest is never exported.

**bglab is a product of its own (DG-BUCLE-LAB-2-A as amended, DG-BUCLE-LAB-5-B)
and travels in `bglab/`.** Its pages are no longer in BUCHAR's set, so the
export renders them separately, with the starters beside them; the Download
page offers its installer from `bglab/release/`. Its record must be the
release of the same version and commit as everything else here. `trust` and
`publishable` in the manifest stay BUCHAR's record's; bglab's record carries
its own. The subtree's path is export contract, like `tools/buchar_lexer.py`.

**The editor downloads come from the record, not from `editors/` (DG-WEB-7-A
E1).** `release.py` makes them from the image it staged and lists them in the
record and its checksums, so the site's Development page links files whose
hashes the release already published. This copies what the record lists and
refuses a record that lists none, or a download that is missing or no longer
has its recorded hash: an export never carries a download its record does not
vouch for.

Run, after building the preset and rendering once with the documentation
environment (docs/references/development/documentation_toolchain_setup.md):

    python src/scripts/windows/packaging/web_export.py --build stable
    python src/scripts/windows/packaging/web_export.py --build stable \\
        --release-record <package-dir>/<name>-release.json \\
        --bglab-release-record <package-dir>/bglab-<version>-win-x64-release.json
"""

from __future__ import annotations

from pathlib import Path
import argparse
import json
import shutil
import subprocess
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parent))
import editor_packages  # noqa: E402
import release  # noqa: E402

ROOT = release.ROOT
sys.path.insert(0, str(ROOT / "tests" / "docs"))
import shipped_docs  # noqa: E402

FORMAT = 1
DEFAULT_OUT = ROOT / "out" / "web-export"
DEFAULT_DOCS_PYTHON = ROOT / "out" / "venv-docs" / "Scripts" / "python.exe"
RENDERER = ROOT / "tests" / "docs" / "render_html_docs.py"
LEXER = ROOT / "tests" / "docs" / "buchar_lexer.py"
IDENTITY_SOURCE = ROOT / "graphics" / "web"


def fail(message: str) -> int:
    print(f"error: {message}", file=sys.stderr)
    return 2


def release_files(record_path: Path, record: dict) -> list[tuple[Path, str]]:
    """The release record, its checksums, its editor downloads, and its
    publishable winget manifest."""
    stem = record_path.name.removesuffix("-release.json")
    files = [(record_path, record_path.name)]
    sums = record_path.with_name(f"{stem}-SHA256SUMS.txt")
    if not sums.is_file():
        raise FileNotFoundError(f"{release.shown(sums)} is missing beside the record")
    files.append((sums, sums.name))
    editors = [artefact for artefact in record["artefacts"]
               if artefact["kind"] == editor_packages.KIND]
    if not editors:
        raise ValueError("the record lists no editor downloads; cut the "
                         "release again with release.py")
    for artefact in editors:
        path = record_path.parent / artefact["file"]
        if not path.is_file():
            raise FileNotFoundError(f"{release.shown(path)} is missing beside "
                                    f"the record")
        if release.sha256(path) != artefact["sha256"]:
            raise ValueError(f"{release.shown(path)} no longer has the hash "
                             f"the record lists")
        files.append((path, artefact["file"]))
    winget = record_path.parent / "winget"
    if record["publishable"] and winget.is_dir():
        for path in sorted(winget.rglob("*.yaml")):
            if record["version"] in path.parts:
                files.append((path, path.relative_to(record_path.parent).as_posix()))
    return files


def bglab_release_files(record_path: Path) -> list[tuple[Path, str]]:
    """bglab's release record and its checksums; bglab has no editor download
    and no winget manifest."""
    stem = record_path.name.removesuffix("-release.json")
    sums = record_path.with_name(f"{stem}-SHA256SUMS.txt")
    if not sums.is_file():
        raise FileNotFoundError(f"{release.shown(sums)} is missing beside the "
                                f"bglab record")
    return [(record_path, record_path.name), (sums, sums.name)]


def check_record_matches(record: dict, label: str, version: str,
                         commit: str) -> str | None:
    """Why a record cannot be exported with this tree, or None."""
    if record["version"] != version:
        return f"the {label} is version {record['version']}, the tree is {version}"
    if record["commit"] != commit:
        return (f"the {label} was cut from {record['commit']}, not {commit}; "
                f"an export describes one tree")
    return None


def file_entries(root: Path) -> dict[str, dict[str, object]]:
    return {
        path.relative_to(root).as_posix(): {
            "sha256": release.sha256(path),
            "size": path.stat().st_size,
        }
        for path in sorted(root.rglob("*"))
        if path.is_file() and path.relative_to(root).as_posix() != "manifest.json"
    }


def swap_into_place(partial: Path, target: Path) -> None:
    """Rename the finished export over the old one, waiting out brief locks.

    On Windows a folder just written or just removed is routinely held open for
    a moment - by an indexer, a scanner, an editor - and the rename is refused
    with access denied. The export is complete in `partial` by then, so waiting
    and retrying is correct; a lock that outlasts the wait is reported.
    """
    for attempt in range(20):
        try:
            if target.exists():
                shutil.rmtree(target)
            partial.rename(target)
            return
        except PermissionError:
            if attempt == 19:
                raise
            time.sleep(0.5)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--build", choices=sorted(release.PRESETS), required=True,
                        help="the release tree whose version and licence set "
                             "are exported")
    parser.add_argument("--release-record", type=Path,
                        help="a <name>-release.json written by release.py")
    parser.add_argument("--bglab-release-record", type=Path,
                        help="bglab's <name>-release.json from the same "
                             "release.py run (DG-BUCLE-LAB-5-B)")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT,
                        help="where <version>/ is written "
                             "(default out/web-export)")
    parser.add_argument("--label",
                        help="write a kept snapshot, <version>-<yyyy>-<mm>-"
                             "<dd>-<label>/, instead of <version>/")
    parser.add_argument("--replace", action="store_true",
                        help="replace an existing export of this version; "
                             "refused outside out/ and local/")
    parser.add_argument("--docs-python", type=Path, default=DEFAULT_DOCS_PYTHON,
                        help="the documentation environment's interpreter")
    args = parser.parse_args()

    preset = release.PRESETS[args.build]
    build = ROOT / "out" / "build" / f"{preset}-win"
    if not (build / "CPackConfig.cmake").is_file():
        return fail(f"{release.shown(build)} has no CPackConfig.cmake; configure "
                    f"and build the {preset} preset first")
    config = release.cpack_config(build)
    version = config["CPACK_PACKAGE_VERSION"]
    licences = build / "bin" / "Release" / "licenses"
    if not licences.is_dir():
        return fail(f"{release.shown(licences)} does not exist; build the "
                    f"{preset} preset first")
    if not args.docs_python.is_file():
        return fail(f"{release.shown(args.docs_python)} does not exist; set up "
                    f"the documentation environment first")

    commit = release.git("rev-parse", "HEAD")
    dirty = bool(release.git("status", "--porcelain"))
    trust, publishable = "none", False
    files_from_release: list[tuple[Path, str]] = []
    if args.release_record:
        record_path = args.release_record.resolve()
        record = json.loads(record_path.read_text(encoding="utf-8"))
        if record["version"] != version:
            return fail(f"the record is version {record['version']}, the "
                        f"{preset} tree is {version}")
        if record["commit"] != commit:
            return fail(f"the record was cut from {record['commit']}, not "
                        f"{commit}; an export describes one tree")
        dirty, trust, publishable = (record["worktree_dirty"], record["trust"],
                                     record["publishable"])
        try:
            files_from_release = release_files(record_path, record)
        except (FileNotFoundError, ValueError) as error:
            return fail(str(error))
    files_from_bglab: list[tuple[Path, str]] = []
    if args.bglab_release_record:
        bglab_path = args.bglab_release_record.resolve()
        bglab_record = json.loads(bglab_path.read_text(encoding="utf-8"))
        if bglab_record.get("product") != "bglab":
            return fail(f"{release.shown(bglab_path)} is the "
                        f"{bglab_record.get('product')!r} record, not bglab's")
        problem = check_record_matches(bglab_record, "bglab record", version,
                                       commit)
        if problem:
            return fail(problem)
        try:
            files_from_bglab = bglab_release_files(bglab_path)
        except FileNotFoundError as error:
            return fail(str(error))

    folder = version
    if args.label:
        try:
            folder = release.snapshot_name(version, args.label)
        except ValueError as error:
            return fail(str(error))
    out = args.out.resolve()
    target = out / folder
    partial = out / f"{folder}.partial"
    if target.exists():
        if not args.replace:
            return fail(f"{release.shown(target)} exists; pass --replace")
        if not any(root in target.parents
                   for root in (ROOT / "out", ROOT / "local")):
            return fail(f"--replace removes directories under out/ or local/ "
                        f"only, not {target}")
    if partial.exists():
        shutil.rmtree(partial)
    partial.mkdir(parents=True)

    rendered = subprocess.run(
        [str(args.docs_python), str(RENDERER), "--out", str(partial / "docs")],
        cwd=ROOT)
    if rendered.returncode != 0:
        return fail("the documentation render failed; nothing was exported")
    rendered = subprocess.run(
        [str(args.docs_python), str(RENDERER), "--product", "bglab",
         "--out", str(partial / "bglab" / "docs")],
        cwd=ROOT)
    if rendered.returncode != 0:
        return fail("the bglab documentation render failed; nothing was "
                    "exported")
    lexer = subprocess.run(
        [str(args.docs_python), str(LEXER), "--standalone",
         str(partial / "tools" / "buchar_lexer.py")],
        cwd=ROOT)
    if lexer.returncode != 0:
        return fail("the standalone BUCHAR lexer failed its check; nothing "
                    "was exported")

    for bundle in shipped_docs.EXAMPLE_BUNDLES:
        shutil.copytree(ROOT / shipped_docs.EXAMPLE_ROOT / bundle,
                        partial / shipped_docs.EXAMPLE_ROOT / bundle)
    for bundle in shipped_docs.BGLAB_STARTERS:
        shutil.copytree(ROOT / shipped_docs.BGLAB_STARTER_ROOT / bundle,
                        partial / "bglab" / shipped_docs.BGLAB_STARTER_ROOT
                        / bundle)
    for source, name in files_from_release:
        destination = partial / "release" / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, destination)
    for source, name in files_from_bglab:
        destination = partial / "bglab" / "release" / name
        destination.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, destination)
    for source in sorted(IDENTITY_SOURCE.iterdir()):
        if source.is_file():
            (partial / "identity").mkdir(exist_ok=True)
            shutil.copyfile(source, partial / "identity" / source.name)
    shutil.copytree(licences, partial / "identity" / "licenses")

    manifest = {
        "format": FORMAT,
        "product": config.get("CPACK_PACKAGE_NAME", "buchar"),
        "version": version,
        "commit": commit,
        "dirty": dirty,
        "trust": trust,
        "publishable": publishable,
        "files": file_entries(partial),
    }
    (partial / "manifest.json").write_text(
        json.dumps(manifest, indent=2) + "\n", encoding="utf-8", newline="\n")

    try:
        swap_into_place(partial, target)
    except PermissionError as error:
        return fail(f"the export is complete in {release.shown(partial)} but "
                    f"could not replace {release.shown(target)}: {error}")

    print(f"export:      {release.shown(target)}")
    print(f"version:     {version}")
    print(f"commit:      {commit}{' (worktree dirty)' if dirty else ''}")
    print(f"trust:       {trust}")
    print(f"publishable: {str(publishable).lower()}")
    print(f"files:       {len(manifest['files'])}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
