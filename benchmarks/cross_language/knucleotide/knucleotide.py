#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""K-mer frequency tables over a DNA sequence - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. knucleotide.bu, knucleotide.cpp and this file
are the same algorithm, loop for loop, so the figure measures how each language
executes a hash table keyed by short strings. knucleotide_reference.py counts
with collections.Counter, a labelled reference row.

THE PROGRAM. The Computer Language Benchmarks Game's k-nucleotide, reporting
counts rather than percentages. For each k in 1, 2, 3, 4, 6, 12 and 18 it
builds a table of every k-mer of the sequence - every substring of length k,
overlapping - with its count. Every k-mer is a new string cut from the
sequence, which is what each language does when it is not asked to be clever.

THE REPORT, one integer a line, in this order, for each k: the number of
distinct k-mers; for k = 1 the counts of A, C, G and T; for k = 2 the counts of
AA, AC, ... TT in that order; and the count of the one query of length k among
GGT, GGTA, GGTATT, GGTATTTTAATT and GGTATTTTAATTTATAGT. All are exact.

THE INPUT is <length> bases on stdin as lines, written by run.py from the fasta
generator. Reading it is outside the timed bracket, and stops early at an empty
line - which is what BUCHAR's input() returns at the end of input - so a short
input yields a wrong report rather than a program that never ends.

Usage: knucleotide.py <length> <trials> < sequence.txt
Prints `seconds <smallest trial>` and then the report.
"""

import math
import sys
import time

BASES = "ACGT"


def count(seq, k):
    counts = {}
    for i in range(len(seq) - k + 1):
        key = seq[i:i + k]
        counts[key] = counts.get(key, 0) + 1
    return counts


def lookup(counts, key):
    return counts.get(key, 0)


def tally(seq):
    lengths = [1, 2, 3, 4, 6, 12, 18]
    queries = ["GGT", "GGTA", "GGTATT", "GGTATTTTAATT", "GGTATTTTAATTTATAGT"]
    report = []
    for k in lengths:
        counts = count(seq, k)
        report.append(len(counts))
        if k == 1:
            for a in range(4):
                report.append(lookup(counts, BASES[a]))
        if k == 2:
            for a in range(4):
                for b in range(4):
                    report.append(lookup(counts, BASES[a] + BASES[b]))
        for q in queries:
            if len(q) == k:
                report.append(lookup(counts, q))
    return report


def main():
    length = int(sys.argv[1])
    trials = int(sys.argv[2])
    seq = ""
    while len(seq) < length:
        line = sys.stdin.readline().rstrip("\n")
        if not line:
            break
        seq += line
    best = math.inf
    report = []
    for _ in range(trials):
        started = time.perf_counter()
        report = tally(seq)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    for x in report:
        print(x)


if __name__ == "__main__":
    main()
