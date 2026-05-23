#!/usr/bin/env python3

import argparse
import sys

from bubas_frontend import CASES_ROOT, run_main, update_main


def main() -> int:
    parser = argparse.ArgumentParser(description="Run or update BUBAS frontend snapshots.")
    parser.add_argument("path_or_filter", nargs="?", default=None)
    parser.add_argument("--update", action="store_true", help="update snapshots")
    parser.add_argument("--write-missing", action="store_true", help="write missing snapshots")
    parser.add_argument("--force", action="store_true", help="overwrite existing snapshots")
    args = parser.parse_args()

    if args.update or args.write_missing or args.force:
        return update_main(args.path_or_filter or str(CASES_ROOT), args.write_missing, args.force)
    return run_main(args.path_or_filter)


if __name__ == "__main__":
    sys.exit(main())
