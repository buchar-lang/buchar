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

    def test_coded_diagnostic_owns_its_region(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            source = root / "tests/buchar/cases/compile/guide/coded/main.bu"
            source.parent.mkdir(parents=True)
            source.write_text(
                "# snippet-doc:begin shown\n"
                "let second: int = 2.;\n"
                "# snippet-doc:end shown\n",
                encoding="utf-8",
            )
            (source.parent / "expect_error").touch()
            (source.parent / "expected.error.txt").write_text(
                "<repo>/main.bu:2:19: error[B0001]: coded failure\n",
                encoding="utf-8",
            )
            with mock.patch.object(renderer, "ROOT", root):
                renderer._validate_region_diagnostic(source, "shown")

    def _book_page(self, root: pathlib.Path, golden: bool) -> pathlib.Path:
        source = root / "tests/buchar/cases/compile/rbe_01_hello/main.bu"
        source.parent.mkdir(parents=True)
        source.write_text('print("hi");\n', encoding="utf-8")
        if golden:
            (source.parent / "expected.stdout.txt").write_text(
                "hi\n", encoding="utf-8")
        master = (root / "docs/languages/buchar/authoring/by_example/"
                  "01_start/01_hello_master.md")
        master.parent.mkdir(parents=True)
        case = "tests/buchar/cases/compile/rbe_01_hello/main.bu"
        master.write_text(
            "<!-- snippet-doc {\"output\":\"../../../by_example/01_start/"
            "01_hello.md\"} -->\n"
            "# Hello\n\n"
            f"<!-- case-source {{\"source\":\"{case}\"}} -->\n\n"
            f"<!-- case-output {{\"source\":\"{case}\"}} -->\n",
            encoding="utf-8",
        )
        return master

    def test_book_page_shows_a_case_and_the_output_it_compared(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._book_page(root, golden=True)
            with mock.patch.object(renderer, "ROOT", root):
                output, text = renderer.render_master(master)
            self.assertEqual(
                root / "docs/languages/buchar/by_example/01_start/01_hello.md",
                output)
            self.assertIn('```buchar\nprint("hi");\n```', text)
            self.assertIn("```text\nhi\n```", text)

    def test_book_output_needs_a_run_golden(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._book_page(root, golden=False)
            with mock.patch.object(renderer, "ROOT", root):
                with self.assertRaisesRegex(renderer.RenderError,
                                            "no expected.stdout.txt"):
                    renderer.render_master(master)

    def _activity_page(self, root: pathlib.Path, bind: bool) -> pathlib.Path:
        """A book page whose Activity is solved by rbe_01_hello_activity."""
        master = self._book_page(root, golden=True)
        solution = root / "tests/buchar/cases/compile/rbe_01_hello_activity"
        solution.mkdir(parents=True)
        (solution / "main.bu").write_text('print("hi", 2);\n', encoding="utf-8")
        (solution / "expected.stdout.txt").write_text("hi 2\n",
                                                       encoding="utf-8")
        case = "tests/buchar/cases/compile/rbe_01_hello_activity/main.bu"
        master.write_text(
            master.read_text(encoding="utf-8")
            + "\n## Activity\n\nPrint a second value.\n\n"
            + (f"<!-- activity {{\"source\":\"{case}\"}} -->\n\n" if bind else "")
            + "## See also\n", encoding="utf-8")
        return master

    def test_activity_is_bound_and_not_shown(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._activity_page(root, bind=True)
            with mock.patch.object(renderer, "ROOT", root):
                renderer._BOUND_ACTIVITIES.clear()
                _, text = renderer.render_master(master)
                renderer._BOUND_ACTIVITIES.clear()
            self.assertIn("Print a second value.\n\n## See also", text)
            self.assertNotIn("hi 2", text)

    def test_unbound_activity_is_refused(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._activity_page(root, bind=False)
            with mock.patch.object(renderer, "ROOT", root):
                with self.assertRaisesRegex(renderer.RenderError,
                                            "bound to no case"):
                    renderer.render_master(master)

    def _error_tree(self, root: pathlib.Path, repair: bool = True,
                    name: str = "B0001") -> pathlib.Path:
        """An error page for B0001: its cases, its master and a registry."""
        bad = root / "tests/buchar/cases/compile/err_bad/main.bu"
        bad.parent.mkdir(parents=True)
        bad.write_text("let x: int = 1;\nx = 2;\n", encoding="utf-8")
        (bad.parent / "expect_error").touch()
        (bad.parent / "expected.error.txt").write_text(
            "<repo>\\err_bad\\main.bu:2:1: error[B0001]: assignment\n"
            "x = 2;\n^\n", encoding="utf-8")
        good = root / "tests/buchar/cases/compile/err_good/main.bu"
        good.parent.mkdir(parents=True)
        good.write_text("var x: int = 1;\nx = 2;\n", encoding="utf-8")
        registry = root / "languages/buchar/diagnostics/buchar_diagnostics.json"
        registry.parent.mkdir(parents=True)
        registry.write_text(
            '{"codes": [{"code": "B0001", "title": "a write", '
            '"documented": true}, {"code": "B0002", "title": "other", '
            '"documented": false}]}', encoding="utf-8")
        master = root / f"docs/languages/buchar/authoring/errors/{name}_master.md"
        master.parent.mkdir(parents=True)
        cases = "tests/buchar/cases/compile"
        master.write_text(
            f"<!-- snippet-doc {{\"output\":\"../../errors/{name}.md\"}} -->\n"
            f"# {name}: a write\n\n"
            f"<!-- snippet {{\"source\":\"{cases}/err_bad/main.bu\","
            f"\"outcome\":\"compile-error\",\"code\":\"B0001\"}} -->\n\n"
            f"<!-- case-diagnostic {{\"source\":\"{cases}/err_bad/main.bu\"}} -->\n"
            + (f"\n<!-- snippet {{\"source\":\"{cases}/err_good/main.bu\","
               f"\"outcome\":\"compile-pass\"}} -->\n" if repair else ""),
            encoding="utf-8")
        return master

    def test_error_page_quotes_the_golden_diagnostic(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._error_tree(root)
            with mock.patch.object(renderer, "ROOT", root):
                output, text = renderer.render_master(master)
            self.assertEqual(root / "docs/languages/buchar/errors/B0001.md",
                             output)
            self.assertIn("```text\nmain.bu:2:1: error[B0001]: assignment\n"
                          "x = 2;\n^\n```", text)

    def test_error_page_needs_its_repair(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._error_tree(root, repair=False)
            with mock.patch.object(renderer, "ROOT", root):
                with self.assertRaisesRegex(renderer.RenderError,
                                            "compile-pass repair"):
                    renderer.render_master(master)

    def test_error_page_is_named_for_the_code_it_shows(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            master = self._error_tree(root, name="B0002")
            with mock.patch.object(renderer, "ROOT", root):
                with self.assertRaisesRegex(renderer.RenderError,
                                            "reporting B0002"):
                    renderer.render_master(master)

    def test_error_index_lists_the_documented_codes(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = pathlib.Path(directory)
            self._error_tree(root)
            index = root / "docs/languages/buchar/authoring/index_master.md"
            index.write_text(
                "<!-- snippet-doc {\"output\":\"../user/index.md\"} -->\n"
                "# Errors\n\n<!-- error-index {} -->\n", encoding="utf-8")
            with mock.patch.object(renderer, "ROOT", root):
                _, text = renderer.render_master(index)
            self.assertIn("| [B0001](../errors/B0001.md) | a write |", text)
            self.assertNotIn("B0002", text)


if __name__ == "__main__":
    unittest.main()
