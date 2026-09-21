#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import contextlib
import io
import pathlib
import sys
import unittest


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness.model import CaseResult, CaseSpec, RunSummary
from bucle_harness.reporting import print_summary


class ReportingTests(unittest.TestCase):
    def test_skipped_case_is_not_counted_as_passed(self):
        case = CaseSpec("buchar", "compile", "sample", pathlib.Path("sample"))
        summary = RunSummary(
            [CaseResult(case, False, " (jit; exe-only)", skipped=True)],
            elapsed=0.0,
        )
        output = io.StringIO()

        with contextlib.redirect_stdout(output):
            print_summary(summary, show_timings=False)

        self.assertTrue(summary.passed)
        self.assertIn("[SKIP] sample", output.getvalue())
        self.assertIn("OK (0 passed, 0 failed, 1 skipped)", output.getvalue())


if __name__ == "__main__":
    unittest.main()
