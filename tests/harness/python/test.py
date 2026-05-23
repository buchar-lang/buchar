#!/usr/bin/env python3

import argparse
import sys

from harness_dispatch import dispatch, validate_args


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Unified entry point for repository Python test harnesses."
    )
    parser.add_argument("language", choices=["pascalli", "bubas"], help="language test family")
    parser.add_argument("suite", choices=["frontend", "sem", "compile", "all"], help="test suite")
    parser.add_argument("--update", action="store_true", help="update golden files instead of checking them")
    parser.add_argument("--write-missing", action="store_true", help="write missing golden files during update")
    parser.add_argument("--force", action="store_true", help="overwrite golden files during update")
    parser.add_argument("--filter", help="case-name fragment for run mode")
    parser.add_argument("--path", help="case directory or parent for update mode")
    args = parser.parse_args()

    validate_args(parser, args)

    return dispatch(args)


if __name__ == "__main__":
    sys.exit(main())
