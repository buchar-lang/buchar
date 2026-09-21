#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

import contextlib
import io
import pathlib
import subprocess
import sys
import unittest
from unittest import mock


HARNESS_ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness.commands.diagnose import run as run_diagnostics
from bucle_harness.legacy import run_idempotence
from bucle_harness.progress import ProgressDisplay


class ProgressTests(unittest.TestCase):
    def test_line_reports_current_work_elapsed_time_and_eta(self):
        output = io.StringIO()
        now = [0.0]
        with mock.patch("bucle_harness.progress.time.perf_counter",
                        side_effect=lambda: now[0]):
            with ProgressDisplay(2, stream=output, refresh_interval=0,
                                 terminal_width=120) as progress:
                progress.start("alpha", "alpha")
                now[0] = 10.0
                progress.finish("alpha")
                progress.start("beta", "beta")
                now[0] = 15.0
                progress.refresh()

        self.assertIn("[############------------] 1/2  50%", output.getvalue())
        self.assertIn("elapsed 00:00:15", output.getvalue())
        self.assertIn("remaining 00:00:15", output.getvalue())
        self.assertIn("active 1 | beta", output.getvalue())

    def test_fixed_fields_precede_the_variable_length_case_name(self):
        progress = ProgressDisplay(100, refresh_interval=0,
                                   terminal_width=200)
        progress._started = 0.0
        progress.completed = 7
        progress._active["case"] = "short"
        short_line = progress._line(15.0)
        progress._active["case"] = "a-much-longer-case-name"
        long_line = progress._line(15.0)

        short_fixed, short_name = short_line.rsplit(" | ", 1)
        long_fixed, long_name = long_line.rsplit(" | ", 1)
        self.assertEqual(short_fixed, long_fixed)
        self.assertEqual("short", short_name)
        self.assertEqual("a-much-longer-case-name", long_name)
        self.assertIn("  7/100", short_fixed)

    def test_diagnose_forwards_progress_to_nested_control_panel(self):
        completed = subprocess.CompletedProcess([], 0)
        with mock.patch("bucle_harness.commands.diagnose.subprocess.run",
                        return_value=completed) as run:
            with contextlib.redirect_stdout(io.StringIO()):
                result = run_diagnostics(["buchar-compile"], True)

        self.assertEqual(0, result)
        self.assertIn("--show-progress", run.call_args.args[0])

    def test_idempotence_shows_progress_while_capturing_child_output(self):
        completed = subprocess.CompletedProcess([], 0, "child output\n", "")
        output = io.StringIO()
        with mock.patch("bucle_harness.legacy.subprocess.run",
                        return_value=completed) as run:
            with contextlib.redirect_stdout(output):
                result = run_idempotence(["buchar"], True)

        self.assertEqual(0, result)
        self.assertTrue(run.call_args.kwargs["capture_output"])
        self.assertIn("active 1 | regeneration idempotence", output.getvalue())
        self.assertIn("child output", output.getvalue())


if __name__ == "__main__":
    unittest.main()
