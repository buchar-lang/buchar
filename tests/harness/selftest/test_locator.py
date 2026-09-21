#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The executable under test is selected, never guessed.

A stale Dev binary once answered for a freshly built Stable one because every
caller carried its own candidate list and tried the Dev tree first. These tests
hold the replacement contract: one built tree is used, two are refused, and an
explicit choice always wins.
"""

import os
import pathlib
import sys
import tempfile
import unittest
from unittest import mock


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

import bucle_locator
from bucle_locator import BuildSelectionError


class LocatorTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = pathlib.Path(temporary.name)

        # A real BUCLE or BUCLE_BUILD in the developer's shell must not decide
        # the outcome of a test about how selection works.
        cleared = {name: "" for name in bucle_locator.PATH_ENV}
        cleared[bucle_locator.BUILD_ENV] = ""
        patcher = mock.patch.dict(os.environ, cleared)
        patcher.start()
        self.addCleanup(patcher.stop)
        for name in cleared:
            os.environ.pop(name, None)

    def build(self, preset: str) -> pathlib.Path:
        directory = bucle_locator.preset_dir(preset, self.root)
        directory.mkdir(parents=True, exist_ok=True)
        executable = directory / ("bucle.exe" if sys.platform.startswith("win")
                                  else "bucle")
        executable.write_text("", encoding="utf-8")
        return executable

    def test_one_built_tree_is_used_without_asking(self):
        expected = self.build("stable")
        self.assertEqual(bucle_locator.resolve(root=self.root), str(expected))

    def test_two_built_trees_are_refused_rather_than_guessed(self):
        self.build("dev")
        self.build("stable")
        with self.assertRaises(BuildSelectionError) as caught:
            bucle_locator.resolve(root=self.root)
        message = str(caught.exception)
        self.assertIn("--build dev", message)
        self.assertIn("--build stable", message)

    def test_explicit_build_resolves_when_both_are_present(self):
        dev = self.build("dev")
        stable = self.build("stable")
        self.assertEqual(bucle_locator.resolve("dev", self.root), str(dev))
        self.assertEqual(bucle_locator.resolve("stable", self.root), str(stable))

    def test_explicit_build_outranks_a_path_in_the_environment(self):
        stable = self.build("stable")
        self.build("dev")
        with mock.patch.dict(os.environ, {"BUCLE": "/somewhere/else/bucle.exe"}):
            self.assertEqual(bucle_locator.resolve("stable", self.root),
                             str(stable))

    def test_environment_path_is_used_verbatim_when_nothing_is_selected(self):
        self.build("dev")
        self.build("stable")
        with mock.patch.dict(os.environ, {"BUCLE": "/pinned/bucle.exe"}):
            self.assertEqual(bucle_locator.resolve(root=self.root),
                             "/pinned/bucle.exe")

    def test_build_env_selects_for_tools_without_a_flag(self):
        self.build("dev")
        stable = self.build("stable")
        with mock.patch.dict(os.environ,
                             {bucle_locator.BUILD_ENV: "stable"}):
            self.assertEqual(bucle_locator.resolve(root=self.root), str(stable))

    def test_selecting_an_unbuilt_tree_names_the_build_command(self):
        self.build("dev")
        with self.assertRaises(BuildSelectionError) as caught:
            bucle_locator.resolve("stable", self.root)
        self.assertIn("build-llvm-mingw-release-stable", str(caught.exception))

    def test_an_unknown_build_name_is_rejected(self):
        self.build("dev")
        with self.assertRaises(BuildSelectionError):
            bucle_locator.resolve("debug", self.root)

    def test_no_tree_at_all_is_an_error_not_a_fallback(self):
        with self.assertRaises(BuildSelectionError):
            bucle_locator.resolve(root=self.root)


if __name__ == "__main__":
    unittest.main()
