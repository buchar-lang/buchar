<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# k-nucleotide - one program, three languages

Frequency tables of every k-mer in a DNA sequence, for k = 1, 2, 3, 4, 6, 12
and 18, written as the same program in BUCHAR, C++ and Python. The question is
how fast BUCHAR runs a hash table keyed by short strings, cut one by one from a
longer string, when C++ and Python run the same.

```powershell
python benchmarks/cross_language/knucleotide/run.py --build dev
python benchmarks/cross_language/knucleotide/run.py --build dev --lengths 100000
python benchmarks/cross_language/knucleotide/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md).

## The program

The Computer Language Benchmarks Game's k-nucleotide, reporting counts rather
than percentages. `knucleotide.py` is the readable statement of it; the other
lanes follow it line for line.

- **The input** is the Benchmarks Game fasta generator's sequence - its linear
  congruential step choosing A, C, G and T with the homo sapiens frequencies -
  generated once per length by `run.py`, written as 60-base lines, and read by
  every program on stdin. Reading it is outside the timed bracket.
- **A trial** builds, for each k, a table of every overlapping substring of
  length k with its count. Every k-mer is a new string cut from the sequence.
- **The report**, one integer a line: for each k, the number of distinct
  k-mers; for k = 1 and 2, the count of every k-mer in a fixed order; and the
  count of the one query of that length among `GGT`, `GGTA`, `GGTATT`,
  `GGTATTTTAATT` and `GGTATTTTAATTTATAGT`.

| Lane | Table | k-mer | Insert or increment |
| --- | --- | --- | --- |
| `knucleotide.bu` | `assoc[string, int]` | `string[i..i + k - 1](seq)` | `contains`, then `+= 1` or `insert` |
| `knucleotide.cpp` | `std::unordered_map<std::string, std::int64_t>` | `seq.substr(i, k)` | `++counts[key]` |
| `knucleotide.py` | `dict` | `seq[i:i + k]` | `counts[key] = counts.get(key, 0) + 1` |
| `knucleotide_reference.py` | `collections.Counter` | `seq[i:i + k]` | Counter's own C tally - the reference row |

Each lane increments the way its language ordinarily does. BUCHAR has no
insert-or-increment in one call, so a present key costs it a `contains` and a
lookup to increment where C++ makes one; that is part of what is measured.
No lane packs a k-mer into an integer or supplies its own hash, which is what
fast published k-nucleotide programs do: the figure is about each language's
own strings and hash table.

## How it is checked

The report is integers, so every lane's must equal the reference's exactly.
The programs stop reading at an empty line, which is what BUCHAR's `input()`
returns at the end of input, so a short input gives a wrong report rather than a
program that never ends. The pure-Python lane stops at `--python-max-length`
(1 000 000), which the default lengths do not exceed.

## First results

Dev tree at `6cbca80d`, one Windows 10 machine, smallest of three trials,
every report identical to the reference:

| bases | BUCHAR | C++ | Python lane | `Counter` (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 000 | 258 ms (2.7x) | 97 ms | 214 ms (2.2x) | 233 ms |
| 1 000 000 | 1.76 s (2.7x) | 0.64 s | 1.97 s (3.1x) | 2.24 s |

The ratio is to C++. Python is unusually close here because its `dict` and its
string slicing are C, and the loop around them is all the interpreter runs.
`Counter` is no faster than the plain `dict` loop: its C tally saves the loop,
and the slicing it is fed still runs in Python.

**The process column tells a second story.** At 1 000 000 bases the BUCHAR
process takes 10.4 s for 5.3 s of timed work, and most of the difference is
reading the input: 16 667 appends of a 60-byte line to a growing string take
4.2 s, because every append copies the whole string, against 14 ms to read
those lines. That is `BUCHAR/6-9` in `docs/todo.md`; it is outside the bracket
and is left in, as a programmer would write it.

## What the gap is made of

The sampling profiler cannot feed a program its stdin (`OTHER/PROF-2`), so the
BUCHAR lane was profiled through a copy that generates the same sequence itself
and then runs the same `tally`, 25 trials at 100 000 bases:

| Share | Where |
| ---: | --- |
| ~60% | the heap: `RtlAllocateHeap`, `RtlFreeHeap` and the `memset` under them |
| 25% | `buchar_string_alloc`, inclusive - every k-mer slice is a new heap string |
| 22% | `buchar_assoc_insert`, inclusive |
| 20% | `buchar_assoc_arc_destructor`, inclusive - freeing a table and its keys |
| 23% | hashing and comparing through `buchar_elem_witness_string` and `__set_key_witness_string` |

The shares overlap, because inclusive time counts a callee in each caller.
What they say together: BUCHAR pays a heap allocation and a free for every
k-mer it looks up, and C++ does not - libc++ keeps a string of up to 22 bytes
inside the `std::string` itself, so `substr` of an 18-mer allocates nothing,
and only an inserted key costs a node. The rest is hashing and comparing
through a per-type witness rather than inline.

## Layout

| File | What it is |
| --- | --- |
| `knucleotide.py` | the program, and the pure-Python lane |
| `knucleotide.bu` | the BUCHAR lane |
| `knucleotide.cpp` | the C++ lane |
| `knucleotide_reference.py` | the reference row, `collections.Counter` |
| `run.py` | generates the input; builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned k-nucleotide.** No lane packs k-mers into integers, uses a custom
  hash, or runs the seven tables in parallel, as the fastest published entries
  do.
- **Reading the input.** It is outside the bracket; only the process column
  shows it.
- **Memory.** Time only.
