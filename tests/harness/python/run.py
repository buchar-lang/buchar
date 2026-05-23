#!/usr/bin/env python3

import sys

from pascalli_frontend import run_main


if __name__ == "__main__":
    pattern = sys.argv[1] if len(sys.argv) > 1 else None
    sys.exit(run_main(pattern))
