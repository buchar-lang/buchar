#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""K-mer frequency tables by collections.Counter - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. Counter's constructor tallies an
iterable through a C helper rather than a Python loop, so its time says where a
tuned counting path stands. It is not the program the lanes run, and the driver
never ranks it with them. Its other job is correctness: every lane's report is
compared with this one, exactly.

Usage: knucleotide_reference.py <length> <trials> < sequence.txt
Prints what knucleotide.py prints.
"""

import collections
import math
import sys
import time

BASES = "ACGT"


def tally(seq):
    queries = ["GGT", "GGTA", "GGTATT", "GGTATTTTAATT", "GGTATTTTAATTTATAGT"]
    report = []
    for k in (1, 2, 3, 4, 6, 12, 18):
        counts = collections.Counter(seq[i:i + k]
                                     for i in range(len(seq) - k + 1))
        report.append(len(counts))
        if k == 1:
            report.extend(counts[a] for a in BASES)
        if k == 2:
            report.extend(counts[a + b] for a in BASES for b in BASES)
        report.extend(counts[q] for q in queries if len(q) == k)
    return report


def main():
    length = int(sys.argv[1])
    trials = int(sys.argv[2])
    seq = "".join(line.strip() for line in sys.stdin)[:length]
    best = math.inf
    report = []
    for _ in range(trials):
        started = time.perf_counter()
        report = tally(seq)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print("\n".join(str(x) for x in report))


if __name__ == "__main__":
    main()
