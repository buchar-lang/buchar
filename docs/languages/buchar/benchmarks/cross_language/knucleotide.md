<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# k-nucleotide - a hash table keyed by strings

Frequency tables of every k-mer in a DNA sequence, for k = 1, 2, 3, 4, 6, 12
and 18, written as the same program in BUCHAR, C++ and Python. The question is
how fast BUCHAR runs a hash table keyed by short strings, cut one by one from a
longer string, when C++ and Python run the same.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

The Computer Language Benchmarks Game's k-nucleotide, reporting counts rather
than percentages.

- **The input** is the Benchmarks Game fasta generator's sequence, generated
  once per length, written as 60-base lines and read by every program on
  standard input. Reading it is outside the timed bracket.
- **A trial** builds, for each k, a table of every overlapping substring of
  length k with its count. Every k-mer is a new string cut from the sequence.
- **The report**, one integer a line: for each k, the number of distinct
  k-mers; for k = 1 and 2, the count of every k-mer in a fixed order; and the
  count of one query of each longer length.

| Lane | Table | k-mer | Insert or increment |
| --- | --- | --- | --- |
| BUCHAR | `assoc[string, int]` | `string[i..i + k - 1](seq)` | `contains`, then `+= 1` or `insert` |
| C++ | `std::unordered_map<std::string, std::int64_t>` | `seq.substr(i, k)` | `++counts[key]` |
| Python | `dict` | `seq[i:i + k]` | `counts[key] = counts.get(key, 0) + 1` |
| `Counter` (reference) | `collections.Counter` | `seq[i:i + k]` | Counter's own C tally |

Each lane increments the way its language ordinarily does. BUCHAR has no
insert-or-increment in one call, so a present key costs it a `contains` and a
lookup to increment where C++ makes one; that is part of what is measured. No
lane packs a k-mer into an integer or supplies its own hash, which is what fast
published k-nucleotide programs do: the figures are about each language's own
strings and hash table.

## How it is checked

The report is integers, so every lane's must equal the reference's exactly.

## Results

| length | BUCHAR | C++ | Python | Counter (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 000 | 34.4 ms (1.0x) | 33.9 ms | 64.8 ms (1.9x) | 60.8 ms |
| 1 000 000 | 146 ms (0.53x) | 279 ms | 563 ms (2.0x) | 548 ms |

Smallest of 10 trials. The ratio in brackets is to C++. Counter is the reference row: a tuned library, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each sequence length, on a logarithmic axis, with Counter, the reference row, drawn apart.](../../../../../benchmarks/cross_language/knucleotide/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each sequence length, on a logarithmic axis, with Counter, the reference row, drawn apart.

![Seconds against sequence length, both axes logarithmic.](../../../../../benchmarks/cross_language/knucleotide/content/seconds.svg)

*Figure 2.* Seconds against sequence length, both axes logarithmic.

Python is unusually close to the compiled lanes here because its `dict` and its
string slicing are C, and the loop around them is all the interpreter runs.

BUCHAR's strings are reference-counted objects on the heap, one block each,
served by the program's own small-object allocator rather than by the C
runtime's heap. A k-mer bound by `let` and used only as a table key is not one:
it borrows the bytes of the sequence it was cut from, and only `insert` copies
it into a string of its own, so a k-mer already counted costs no allocation and
a new one costs one. Before BUCHAR worked this way, every k-mer it cut was two
allocations and two frees from the C runtime's heap, and the lane ran about
2.5 times as long as C++'s. C++'s standard library keeps a string of up to 22
bytes inside the `std::string` itself, so cutting an 18-mer allocates nothing
and only a newly inserted key costs a node.

## The BUCHAR lane

```buchar
# knucleotide.bu - k-mer frequency tables over a DNA sequence, the BUCHAR lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. knucleotide.cpp, knucleotide.py and this file
# are the same algorithm, loop for loop; knucleotide.py's docstring describes
# it. Each lane counts with its own language's ordinary insert-or-increment:
# BUCHAR has none in one call, so a key already present is looked up by
# `contains` and then incremented, and a new one is inserted.
#
# Usage: knucleotide.exe <length> <trials> < sequence.txt
# Reads <length> bases as lines on stdin, then prints `seconds <smallest
# trial>` and the report, one integer a line.

let BASES: string = "ACGT";

def count(seq: string, k: int) -> assoc[string, int]:
    var counts: assoc[string, int];
    for i in range(seq.len - k + 1):
        let key: string = string[i..i + k - 1](seq);
        if counts.contains(key):
            counts[key] += 1;
        else:
            counts.insert(key, 1);
        ::
    ::
    return counts;
::

def lookup(counts: assoc[string, int], key: string) -> int:
    if counts.contains(key):
        return counts[key];
    ::
    return 0;
::

def tally(seq: string) -> list[int]:
    let lengths: list[int] = [1, 2, 3, 4, 6, 12, 18];
    let queries: list[string] =
        ["GGT", "GGTA", "GGTATT", "GGTATTTTAATT", "GGTATTTTAATTTATAGT"];
    var report: list[int];
    for k in lengths:
        let counts: assoc[string, int] = count(seq, k);
        report.append(counts.len);
        if k == 1:
            for a in range(4):
                report.append(lookup(counts, string[a..a](BASES)));
            ::
        ::
        if k == 2:
            for a in range(4):
                for b in range(4):
                    report.append(lookup(counts,
                        string[a..a](BASES) + string[b..b](BASES)));
                ::
            ::
        ::
        for q in queries:
            if q.len == k:
                report.append(lookup(counts, q));
            ::
        ::
    ::
    return report;
::

let length: int = int(argv(1));
let trials: int = int(argv(2));
var seq: string = "";
while seq.len < length:
    let line: string = input();
    if line.len == 0:
        break;
    ::
    seq += line;
::
var best: float = 1.0e300;
var report: list[int];
for trial in range(trials):
    let started: float = now();
    report = tally(seq);
    best = min(best, now() - started);
::
print("seconds", best);
for x in report:
    print(x);
::
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | ultra5-238v: Intel(R) Core(TM) Ultra 5 238V |
| Operating system | Windows-11-10.0.26300-SP0 |
| Recorded | 2026-11-09, at commit `ba945123`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-stable-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.15.0 |
| Trials | the smallest of 10, each timed inside the program |
| Sizes | length = 100 000, 1 000 000 |

## What this does not measure

- **A tuned k-nucleotide.** No lane packs k-mers into integers, uses a custom
  hash, or runs the seven tables in parallel, as the fastest published entries
  do.
- **Reading the input.** It is outside the timed bracket.
- **Memory.** Time only.
