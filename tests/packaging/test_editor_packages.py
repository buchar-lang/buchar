#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Unit tests for the editor downloads of a release (DOCS/WEB-7).

Each test stages a fake image's `editors/` from the tree under `out/test/`,
so nothing here needs a build, Node or a release run:

    python tests/packaging/test_editor_packages.py
"""

from __future__ import annotations

from pathlib import Path
import dataclasses
import shutil
import sys
import tempfile
import unittest
from unittest import mock
import zipfile

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "src" / "scripts" / "windows" / "packaging"))
import editor_packages  # noqa: E402
import install_set  # noqa: E402

SCRATCH = ROOT / "local" / "tmp" / "editor_packages"
VERSION = "0.0.0-test"
ADAPTERS = {"emacs", "ksyntaxhighlighting", "notepadpp", "pulsar", "vim"}
VSIX_IGNORED = (".vscodeignore",)


def stage_image(root: Path) -> Path:
    """An image's `editors/` as the installer would stage it from this tree."""
    editors = root / "editors"
    paths = [editor_packages.LICENSE]
    for members in editor_packages.adapters().values():
        paths += members
    for path in paths:
        target = editors / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(editor_packages.tree_source(path), target)
    write_vsix(editors / install_set.vsix_name())
    return editors


def write_vsix(target: Path, replace: dict[str, bytes] | None = None) -> None:
    """A .vsix laid out as vsce lays one out, from the extension source."""
    renamed = {source: packaged
               for packaged, source in editor_packages.VSIX_RENAMED.items()}
    with zipfile.ZipFile(target, "w") as bundle:
        bundle.writestr("extension.vsixmanifest", "<PackageManifest/>")
        for path in sorted(editor_packages.VSIX_SOURCE.rglob("*")):
            rel = path.relative_to(editor_packages.VSIX_SOURCE).as_posix()
            if (not path.is_file() or rel in VSIX_IGNORED
                    or rel.startswith("examples/")):
                continue
            name = f"extension/{renamed.get(rel, rel)}"
            data = (replace or {}).get(name, path.read_bytes())
            bundle.writestr(name, data)


class EditorPackagesTests(unittest.TestCase):
    def setUp(self) -> None:
        SCRATCH.mkdir(parents=True, exist_ok=True)
        self.scratch = Path(tempfile.mkdtemp(dir=SCRATCH))
        self.addCleanup(shutil.rmtree, self.scratch)

    def build(self, editors: Path, name: str = "out") -> dict[str, Path]:
        return dict(editor_packages.build(editors, self.scratch / name,
                                          VERSION))

    def test_the_inventory_is_five_adapters_and_every_member_ships_once(self) -> None:
        adapters = editor_packages.adapters()
        self.assertEqual(ADAPTERS, set(adapters))
        packaged = sorted(path for paths in adapters.values() for path in paths)
        inventory = sorted(member.path for member
                           in install_set.component("editors").members
                           if member.path != editor_packages.LICENSE)
        self.assertEqual(inventory, packaged)

    def test_every_install_note_names_a_section_of_the_guide(self) -> None:
        headings = {line[3:].strip() for line in
                    editor_packages.GUIDE.read_text(encoding="utf-8").splitlines()
                    if line.startswith("## ")}
        for adapter, section in editor_packages.SECTIONS.items():
            self.assertIn(section, headings, adapter)

    def test_a_release_carries_one_zip_per_adapter_and_the_vsix(self) -> None:
        built = self.build(stage_image(self.scratch))
        self.assertEqual(sorted(editor_packages.expected_editors()),
                         sorted(built))
        self.assertEqual(install_set.vsix_name(),
                         built[editor_packages.VSCODE].name)
        licence = (ROOT / "editors" / "LICENSE").read_bytes()
        for adapter in ADAPTERS:
            path = built[adapter]
            self.assertEqual(editor_packages.package_name(VERSION, adapter),
                             path.name)
            with zipfile.ZipFile(path) as bundle:
                names = bundle.namelist()
                self.assertEqual(licence, bundle.read("editors/LICENSE"))
                self.assertIn(editor_packages.SECTIONS[adapter],
                              bundle.read("INSTALL.txt").decode("utf-8"))
            self.assertEqual(
                sorted(["INSTALL.txt", "editors/LICENSE",
                        *(f"editors/{member}" for member
                          in editor_packages.adapters()[adapter])]),
                sorted(names))
        for editor, path in built.items():
            self.assertEqual([], editor_packages.differences(path, VERSION,
                                                             editor))

    def test_the_vsix_ships_as_it_is(self) -> None:
        editors = stage_image(self.scratch)
        built = self.build(editors)
        self.assertEqual((editors / install_set.vsix_name()).read_bytes(),
                         built[editor_packages.VSCODE].read_bytes())

    def test_the_same_inputs_zip_to_the_same_bytes(self) -> None:
        editors = stage_image(self.scratch)
        first, second = self.build(editors, "a"), self.build(editors, "b")
        for adapter in ADAPTERS:
            self.assertEqual(first[adapter].read_bytes(),
                             second[adapter].read_bytes(), adapter)

    def test_a_stale_adapter_file_is_reported(self) -> None:
        editors = stage_image(self.scratch)
        stale = editors / "vim" / "buchar" / "syntax" / "buchar.vim"
        stale.write_bytes(stale.read_bytes() + b"\n\" stale\n")
        built = self.build(editors)
        self.assertEqual(
            [f"{built['vim'].name}: changed editors/vim/buchar/syntax/buchar.vim"],
            editor_packages.differences(built["vim"], VERSION, "vim"))

    def test_a_stale_pulsar_grammar_is_reported_against_its_pointer(self) -> None:
        editors = stage_image(self.scratch)
        grammar = editors / "pulsar" / "language-buchar" / "grammars" / "buchar.json"
        grammar.write_bytes(b"{}")
        built = self.build(editors)
        self.assertEqual(
            [f"{built['pulsar'].name}: changed "
             f"editors/pulsar/language-buchar/grammars/buchar.json; "
             f"rebuild it with build_package.ps1"],
            editor_packages.differences(built["pulsar"], VERSION, "pulsar"))

    def test_a_stale_vsix_is_reported(self) -> None:
        editors = stage_image(self.scratch)
        write_vsix(editors / install_set.vsix_name(),
                   {"extension/syntaxes/buchar.tmLanguage.json": b"{}"})
        vsix = self.build(editors)[editor_packages.VSCODE]
        self.assertEqual(
            [f"{vsix.name}: changed extension/syntaxes/buchar.tmLanguage.json; "
             f"rebuild it with build_vsix.ps1"],
            editor_packages.differences(vsix, VERSION, editor_packages.VSCODE))

    def test_a_missing_input_writes_nothing(self) -> None:
        editors = stage_image(self.scratch)
        (editors / "emacs" / "buchar-mode.el").unlink()
        with self.assertRaisesRegex(editor_packages.PackageError,
                                    "buchar-mode.el is missing"):
            self.build(editors)
        self.assertFalse((self.scratch / "out").exists())

    def test_an_adapter_without_a_note_is_refused(self) -> None:
        entry = install_set.component("editors")
        grown = dataclasses.replace(entry, members=(
            *entry.members,
            install_set.Member("sublime/buchar.sublime-syntax",
                               "a future adapter")))
        with mock.patch.object(install_set, "component", return_value=grown):
            with self.assertRaisesRegex(editor_packages.PackageError, "sublime"):
                editor_packages.adapters()


if __name__ == "__main__":
    unittest.main()
