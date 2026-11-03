# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The editor downloads of one BUCHAR release (DOCS/WEB-7, DG-WEB-7-A E1).

`buchar-lang.org`'s Development page links one download per editor. Until this
module the adapters under `editors/` reached a reader only through the
installer, so a reader who wanted Vim support had to install a compiler to get
it. A release now carries them beside the archive and the installer:

    editors/buchar-<version>-editor-<adapter>.zip   one per adapter
    editors/buchar-language-bu-<version>.vsix       the VS Code package, as is

**They are made from the staged image, not from the tree.** The image's
`editors/` is what the installer ships, already audited against
`tests/packaging/install_set.py`'s `EDITORS` inventory - including Pulsar's
assembled grammar, which the tree alone does not hold. A download built from
the same files cannot say anything the installer does not. The Emacs package is
therefore `buchar-mode.el` as source, as the installer ships it, and not
`build_package.ps1`'s byte-compiled output: a `.elc` is tied to the Emacs that
produced it.

**Each zip holds an `editors/` folder laid out as an installation's is**, with
`editors/LICENSE` and an `INSTALL.txt` beside it. `installed_editor_support.md`
writes every command relative to an installation directory, so a reader who
extracts the zip and points `$buchar` at the folder holding `editors` follows
that page unchanged, and no second set of instructions exists to drift.

**The same inputs zip to the same bytes.** Entries are sorted and carry one
fixed timestamp, so a rebuild of an unchanged tree reproduces the published
hash rather than a new one.

**The comparison with `editors/` is here too**, because two of the inputs are
release-step products that nothing rebuilds on its own: the `.vsix` from
`build_vsix.ps1` and the Pulsar package from its `build_package.ps1`. A stale
one installs and highlights - just not the language HEAD accepts.
`release.py` fails its `editors` step on a difference, so the record says it is
not publishable, and `tests/packaging/check_release_current.py` repeats the
comparison over the packages the record names.

**bglab has one download, its `.vsix` (DOCS/BGLAB-1, DG-BGLAB-1-C)**, copied
from its image's `editors/` into `editors-bglab/` beside its record. A folder
of its own, because BUCHAR's step replaces `editors/` whole, so a release cut
one product at a time would otherwise lose the other's download.
"""

from __future__ import annotations

from pathlib import Path
from typing import Callable
import io
import json
import shutil
import sys
import zipfile


ROOT = Path(__file__).resolve().parents[4]
sys.path.insert(0, str(ROOT / "tests" / "packaging"))
import install_set  # noqa: E402

KIND = "editor"
FOLDER = "editors"
LICENSE = "LICENSE"
NOTE = "INSTALL.txt"
VSCODE = "vscode"
EDITORS = ROOT / "editors"
GUIDE = ROOT / "docs" / "editors" / "installed_editor_support.md"

# The earliest time a zip entry can carry. Any fixed value makes the archive
# reproducible; this one cannot be mistaken for when the files were written.
ZIP_TIME = (1980, 1, 1, 0, 0, 0)

# The section of `installed_editor_support.md` each adapter's install note
# names, keyed by the adapter's directory under `editors/`. An adapter the
# inventory gains without a row here is refused rather than shipped with a
# note that points nowhere.
SECTIONS = {
    "emacs": "GNU Emacs",
    "ksyntaxhighlighting": "Kate, KWrite and Qt Creator",
    "notepadpp": "Notepad++",
    "pulsar": "Pulsar",
    "vim": "Vim and Neovim",
}

# The VS Code package's own source, and the two files vsce renames on the way
# in. Everything else under the package's `extension/` keeps its name.
VSIX_SOURCE = EDITORS / "vscode" / "buchar-language-bu" / "extension"
VSIX_RENAMED = {"LICENSE.txt": "LICENSE", "readme.md": "README.md"}

# Each product's download folder beside its record, and the extension source
# its `.vsix` is compared with.
FOLDERS = {"buchar": FOLDER, "bglab": "editors-bglab"}
VSIX_SOURCES = {"buchar": VSIX_SOURCE,
                "bglab": EDITORS / "vscode" / "bucle-grammar-bg" / "extension"}
VSIX_COMPONENTS = {"buchar": "vscode", "bglab": "bglab_vscode"}


class PackageError(Exception):
    """An input is missing, or the inventory names an adapter with no note."""


def adapters() -> dict[str, list[str]]:
    """Each adapter's members, relative to `editors/`, from the inventory."""
    groups: dict[str, list[str]] = {}
    for member in install_set.component("editors").members:
        if member.path == LICENSE:
            continue
        groups.setdefault(member.path.split("/", 1)[0], []).append(member.path)
    unnamed = sorted(set(groups) - set(SECTIONS))
    if unnamed:
        raise PackageError(f"the editors inventory names {', '.join(unnamed)} "
                           f"with no section in {GUIDE.name}; add one to "
                           f"SECTIONS")
    return {name: sorted(paths) for name, paths in sorted(groups.items())}


def expected_editors(product: str = "buchar") -> list[str]:
    """What a product's release carries one download each for."""
    if product == "bglab":
        return [VSCODE]
    return [*adapters(), VSCODE]


def folder(product: str = "buchar") -> str:
    """A product's editor download folder, relative to its record."""
    return FOLDERS[product]


def package_name(version: str, adapter: str) -> str:
    return f"buchar-{version}-editor-{adapter}.zip"


def install_note(version: str, adapter: str) -> bytes:
    section = SECTIONS[adapter]
    return (
        f"BUCHAR {version} - {section} support\n"
        f"\n"
        f"Extract this archive anywhere. It holds an editors\\ folder laid out\n"
        f"exactly as in a BUCHAR installation, so the steps under\n"
        f"\"{section}\" on the page \"Editor support in your BUCHAR\n"
        f"installation\" apply as written: set $buchar to the folder you\n"
        f"extracted into - the one that holds editors\\ - and follow them.\n"
        f"\n"
        f"That page is part of the BUCHAR documentation; an installation\n"
        f"carries it as docs\\editors\\installed_editor_support.html.\n"
        f"\n"
        f"The files under editors\\ are licensed under the MIT licence in\n"
        f"editors\\LICENSE.\n"
    ).encode("utf-8")


def contents(version: str, adapter: str,
             read: Callable[[str], bytes]) -> dict[str, bytes]:
    """One adapter's zip, as entry name to bytes; `read` takes an editors/ path."""
    files = {NOTE: install_note(version, adapter),
             f"{FOLDER}/{LICENSE}": read(LICENSE)}
    for path in adapters()[adapter]:
        files[f"{FOLDER}/{path}"] = read(path)
    return files


def zip_bytes(files: dict[str, bytes]) -> bytes:
    buffer = io.BytesIO()
    with zipfile.ZipFile(buffer, "w") as bundle:
        for name in sorted(files):
            entry = zipfile.ZipInfo(name, ZIP_TIME)
            entry.compress_type = zipfile.ZIP_DEFLATED
            entry.external_attr = 0o644 << 16
            bundle.writestr(entry, files[name], compresslevel=9)
    return buffer.getvalue()


def build(editors_dir: Path, out_dir: Path, version: str) -> list[tuple[str, Path]]:
    """Write every download from a staged image's `editors/` into `out_dir`.

    Returns (editor, path) pairs, adapters first and the `.vsix` last. Nothing
    is written when an input is missing.
    """
    def read(path: str) -> bytes:
        source = editors_dir / path
        if not source.is_file():
            raise PackageError(f"{source} is missing; the image was staged "
                               f"without the editors component")
        return source.read_bytes()

    archives = {adapter: zip_bytes(contents(version, adapter, read))
                for adapter in adapters()}
    vsix = editors_dir / install_set.vsix_name()
    if not vsix.is_file():
        raise PackageError(f"{vsix} is missing; the image was staged without "
                           f"the vscode component")

    out_dir.mkdir(parents=True, exist_ok=True)
    written = []
    for adapter, data in archives.items():
        target = out_dir / package_name(version, adapter)
        target.write_bytes(data)
        written.append((adapter, target))
    target = out_dir / vsix.name
    shutil.copyfile(vsix, target)
    written.append((VSCODE, target))
    return written


def build_bglab(editors_dir: Path, out_dir: Path) -> list[tuple[str, Path]]:
    """bglab's one download, its `.vsix`, copied from a staged image."""
    vsix = editors_dir / install_set.vsix_name(VSIX_COMPONENTS["bglab"])
    if not vsix.is_file():
        raise PackageError(f"{vsix} is missing; the image was staged without "
                           f"the bglab_vscode component")
    out_dir.mkdir(parents=True, exist_ok=True)
    target = out_dir / vsix.name
    shutil.copyfile(vsix, target)
    return [(VSCODE, target)]


# --- The comparison with editors/ -------------------------------------------


def tree_source(path: str) -> Path | None:
    """The file under `editors/` that a packaged `editors/<path>` must equal.

    Most members are copied as they stand. Pulsar's grammar is the exception:
    its `package.json` names the VS Code grammar `build_package.ps1` copies
    into `grammars/`, and that pointer is the authority here as well.
    """
    direct = EDITORS / path
    if direct.is_file():
        return direct
    parts = path.split("/")
    if len(parts) >= 3 and parts[-2] == "grammars":
        manifest = EDITORS.joinpath(*parts[:-2], "package.json")
        if manifest.is_file():
            pointer = json.loads(manifest.read_text(encoding="utf-8")).get(
                "bucharGrammarSource")
            if pointer:
                return (manifest.parent / pointer).resolve()
    return None


def archive_differences(package: Path, version: str, adapter: str) -> list[str]:
    """Where one adapter's zip departs from `editors/` as the tree holds it."""
    absent: list[str] = []

    def read(path: str) -> bytes:
        source = tree_source(path)
        if source is None or not source.is_file():
            absent.append(path)
            return b""
        return source.read_bytes()

    expected = contents(version, adapter, read)
    with zipfile.ZipFile(package) as bundle:
        actual = {info.filename: bundle.read(info)
                  for info in bundle.infolist() if not info.is_dir()}
    differences = [f"{package.name}: editors/{path} has no source in editors/"
                   for path in absent]
    differences += [f"{package.name}: missing {name}"
                    for name in sorted(set(expected) - set(actual))]
    differences += [f"{package.name}: unlisted {name}"
                    for name in sorted(set(actual) - set(expected))]
    # A member the inventory roots in out/ is a release-step product, and
    # rebuilding it is the remedy; a tree file's remedy is a new release.
    assembled = {f"{FOLDER}/{member.path}"
                 for member in install_set.component("editors").members
                 if member.root == "out"}
    differences += [f"{package.name}: changed {name}"
                    + ("; rebuild it with build_package.ps1"
                       if name in assembled else "")
                    for name in sorted(set(expected) & set(actual))
                    if expected[name] != actual[name]]
    return differences


def vsix_differences(package: Path, source_root: Path = VSIX_SOURCE) -> list[str]:
    """Where a `.vsix` departs from its extension source under `editors/`.

    vsce adds its own manifest and content-types file outside `extension/`;
    those have no source and are not compared.
    """
    differences = []
    with zipfile.ZipFile(package) as bundle:
        for info in bundle.infolist():
            if info.is_dir() or not info.filename.startswith("extension/"):
                continue
            path = info.filename[len("extension/"):]
            source = source_root / VSIX_RENAMED.get(path, path)
            if not source.is_file():
                differences.append(f"{package.name}: {info.filename} has no "
                                   f"source in editors/")
            elif source.read_bytes() != bundle.read(info):
                differences.append(f"{package.name}: changed {info.filename}; "
                                   f"rebuild it with build_vsix.ps1")
    return differences


def differences(package: Path, version: str, editor: str,
                product: str = "buchar") -> list[str]:
    if editor == VSCODE:
        return vsix_differences(package, VSIX_SOURCES[product])
    return archive_differences(package, version, editor)
