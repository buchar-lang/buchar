#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Unit tests for deterministic snippet-document rendering."""

from __future__ import annotations

import pathlib
import tempfile
import unittest
from unittest import mock

import render_snippet_docs as renderer


class RenderSnippetDocsTests(unittest.TestCase):
    def test_render_imports_an_active_frontend_case(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            source = root / "tests/buchar/cases/frontend/guide/example/main.bu"
            source.parent.mkdir(parents=True)
            source.write_text("print(1);\n", encoding="utf-8")
            master = root / "docs/languages/buchar/authoring/example_master.md"
            master.parent.mkdir(parents=True)
            master.write_text(
                "<!-- snippet-doc {\"output\":\"../user/example.md\"} -->\n"
                "# Example\n\n"
                "<!-- snippet {\"source\":\"tests/buchar/cases/frontend/guide/example/main.bu\",\"outcome\":\"frontend-pass\"} -->\n",
                encoding="utf-8",
            )
            with mock.patch.object(renderer, "ROOT", root):
                output, text = renderer.render_master(master)
            self.assertEqual(
                root / "docs/languages/buchar/user/example.md", output
            )
            self.assertIn("```buchar\nprint(1);\n```", text)
            self.assertIn("Generated file. Do not edit directly.", text)

    def test_declared_outcome_must_match_case_markers(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            source = root / "tests/buchar/cases/compile/guide/error/main.bu"
            source.parent.mkdir(parents=True)
            source.write_text("let bad: int = 1.;\n", encoding="utf-8")
            (source.parent / "expect_error").touch()
            (source.parent / "expected.error.txt").write_text(
                "error: cannot initialize int from float\n", encoding="utf-8"
            )
            master = root / "docs/languages/buchar/authoring/example_master.md"
            master.parent.mkdir(parents=True)
            master.write_text(
                "<!-- snippet-doc {\"output\":\"../user/example.md\"} -->\n"
                "<!-- snippet {\"source\":\"tests/buchar/cases/compile/guide/error/main.bu\",\"outcome\":\"compile-pass\"} -->\n",
                encoding="utf-8",
            )
            with mock.patch.object(renderer, "ROOT", root):
                with self.assertRaisesRegex(renderer.RenderError,
                                             "compile-error, not compile-pass"):
                    renderer.render_master(master)

    def test_region_markers_are_not_rendered(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            source = root / "tests/buchar/cases/compile/guide/region/main.bu"
            source.parent.mkdir(parents=True)
            source.write_text(
                "let context := 1;\n"
                "# snippet-doc:begin shown\n"
                "print(context);\n"
                "# snippet-doc:end shown\n",
                encoding="utf-8",
            )
            master = root / "docs/languages/buchar/authoring/example_master.md"
            master.parent.mkdir(parents=True)
            master.write_text(
                "<!-- snippet-doc {\"output\":\"../user/example.md\"} -->\n"
                "<!-- snippet {\"source\":\"tests/buchar/cases/compile/guide/region/main.bu\",\"outcome\":\"compile-pass\",\"region\":\"shown\"} -->\n",
                encoding="utf-8",
            )
            with mock.patch.object(renderer, "ROOT", root):
                _, text = renderer.render_master(master)
            self.assertIn("```buchar\nprint(context);\n```", text)
            self.assertNotIn("snippet-doc:begin", text)

    def test_compile_error_region_must_own_a_diagnostic(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            source = root / "tests/buchar/cases/compile/guide/error/main.bu"
            source.parent.mkdir(parents=True)
            source.write_text(
                "let first: int = 1.;\n"
                "# snippet-doc:begin shown\n"
                "let second: int = 2.;\n"
                "# snippet-doc:end shown\n",
                encoding="utf-8",
            )
            (source.parent / "expect_error").touch()
            (source.parent / "expected.error.txt").write_text(
                "<repo>/main.bu:1:18: error: first line failed\n",
                encoding="utf-8",
            )
            master = root / "docs/languages/buchar/authoring/example_master.md"
            master.parent.mkdir(parents=True)
            master.write_text("", encoding="utf-8")
            data = {
                "source": "tests/buchar/cases/compile/guide/error/main.bu",
                "outcome": "compile-error",
                "region": "shown",
            }
            with mock.patch.object(renderer, "ROOT", root):
                with self.assertRaisesRegex(renderer.RenderError,
                                             "has no source-located diagnostic"):
                    renderer._render_snippet(data, master, 1)


if __name__ == "__main__":
    unittest.main()
