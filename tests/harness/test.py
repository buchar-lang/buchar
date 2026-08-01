#!/usr/bin/env python3
"""Canonical control panel for BUCLE language test harnesses."""

import pathlib
import sys


HARNESS_ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HARNESS_ROOT))

from bucle_harness.cli import main


if __name__ == "__main__":
    sys.exit(main())
