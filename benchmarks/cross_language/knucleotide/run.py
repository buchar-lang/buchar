#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Drive the cross-language k-nucleotide benchmark: build, run, check, tabulate.

THE LANES ARE ONE PROGRAM. knucleotide.bu, knucleotide.cpp and knucleotide.py
build the same k-mer tables over the same sequence with each language's own
hash table and strings, so the figures compare how each language executes
string-keyed counting. knucleotide_reference.py counts with
collections.Counter and is printed as a labelled reference row, never ranked
with the lanes.

THE INPUT IS GENERATED HERE, ONCE PER LENGTH, by the Benchmarks Game fasta
generator: its linear congruential step (seed 42, IM 139968, IA 3877,
IC 29573) choosing among A, C, G and T with the homo sapiens frequencies. It is
written as 60-base lines, as fasta writes it, and every program reads it on
stdin, so every lane counts the identical sequence.

THE CHECK IS EXACT. The report is integers, and every lane's must equal the
reference's.

The build, the run, the timing protocol and the table are the shared driver's,
../driver.py, which states them.

Usage:
    python benchmarks/cross_language/knucleotide/run.py --build dev
    python benchmarks/cross_language/knucleotide/run.py --build dev --lengths 100000
    python benchmarks/cross_language/knucleotide/run.py --build dev --json r.json
"""

import argparse
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import driver  # noqa: E402  (needs the path above)

WORK = driver.work_dir("knucleotide")

IM = 139968
IA = 3877
IC = 29573
HOMO_SAPIENS = (("A", 0.3029549426680), ("C", 0.1979883004921),
                ("G", 0.1975473066391), ("T", 0.3015094502008))
LINE = 60


def write_sequence(length: int) -> pathlib.Path:
    """The fasta generator's first `length` bases, 60 to a line."""
    cumulative = []
    total = 0.
    for base, probability in HOMO_SAPIENS:
        total += probability
        cumulative.append((total, base))
    seed = 42
    bases = []
    for _ in range(length):
        seed = (seed * IA + IC) % IM
        r = seed / IM
        bases.append(next(base for bound, base in cumulative if r < bound))
    text = "".join(bases)
    path = WORK / "input" / f"{length}.txt"
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="ascii", newline="\n") as out:
        for start in range(0, length, LINE):
            out.write(text[start:start + LINE] + "\n")
    return path


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    driver.add_common_arguments(parser)
    parser.add_argument("--lengths", default="100000,1000000",
                        help="comma-separated sequence lengths in bases")
    parser.add_argument("--python-max-length", type=int, default=1000000,
                        help="longest sequence the pure-Python lane runs")
    args = parser.parse_args()

    toolchain = driver.resolve_toolchain(args)
    lanes = [
        driver.Lane("BUCHAR", [str(driver.build_buchar(
            toolchain, HERE / "knucleotide.bu", WORK / "buchar"))],
            source=HERE / "knucleotide.bu"),
        driver.Lane("C++", [str(driver.build_cpp(
            toolchain, HERE / "knucleotide.cpp", WORK / "cpp"))],
            source=HERE / "knucleotide.cpp"),
        driver.Lane("Python", [sys.executable, str(HERE / "knucleotide.py")],
                    max_size=args.python_max_length,
                    source=HERE / "knucleotide.py"),
    ]
    run = driver.sweep(
        sizes=driver.parse_sizes(args.lengths), size_key="length",
        size_label=lambda size: f"{size} bases",
        lanes=lanes,
        reference=[sys.executable, str(HERE / "knucleotide_reference.py")],
        reference_label="Counter",
        check=driver.exact, trials=args.trials, timeout=args.timeout,
        stdin_for=write_sequence)
    return driver.finish(args, toolchain, run, HERE)


if __name__ == "__main__":
    sys.exit(main())
