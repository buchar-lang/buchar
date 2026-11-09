<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/knucleotide.md","benchmark":"benchmarks/cross_language/knucleotide"} -->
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

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each sequence length, on a logarithmic axis, with Counter, the reference row, drawn apart."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against sequence length, both axes logarithmic."} -->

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

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned k-nucleotide.** No lane packs k-mers into integers, uses a custom
  hash, or runs the seven tables in parallel, as the fastest published entries
  do.
- **Reading the input.** It is outside the timed bracket.
- **Memory.** Time only.
