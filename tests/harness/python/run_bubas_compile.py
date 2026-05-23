#!/usr/bin/env python3

import argparse
import sys

from bubas_compile import run_main, update_main


def main() -> int:
    parser = argparse.ArgumentParser(description="Run or update BUBAS compile parity checks.")
    parser.add_argument("pattern", nargs="?", help="case-name fragment")
    parser.add_argument("--write-golden", action="store_true", help="capture/update stdout goldens")
    args = parser.parse_args()

    if args.write_golden:
        return update_main(args.pattern)
    return run_main(args.pattern)


if __name__ == "__main__":
    sys.exit(main())
