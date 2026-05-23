#!/usr/bin/env python3

import argparse
import sys

from pascalli_frontend import CASES_ROOT, update_main


def main() -> int:
    parser = argparse.ArgumentParser(description="Update or bootstrap Pascalli golden snapshots.")
    parser.add_argument(
        "path",
        nargs="?",
        default=str(CASES_ROOT),
        help="case dir or parent (default: tests/pascalli/cases)",
    )
    parser.add_argument("--write-missing", action="store_true", help="write snapshots only if missing")
    parser.add_argument("--force", action="store_true", help="overwrite existing snapshots")
    args = parser.parse_args()
    return update_main(args.path, write_missing=args.write_missing, force=args.force)


if __name__ == "__main__":
    sys.exit(main())
