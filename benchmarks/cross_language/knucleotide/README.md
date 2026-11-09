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

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/knucleotide.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

Python is unusually close here because its `dict` and its string slicing are C,
and the loop around them is all the interpreter runs.

## What the gap is made of

A profile says where the time goes; it cannot say what removing a cost would
save. The analysis behind `BUCHAR/5-41` therefore edited the BUCHAR lane's own
`-O 2` IR one cost at a time, relinked it with the same toolchain, and timed
each k. Summed over the seven k, on the record machine:

| What the edit removed | 1 000 000 | 100 000 |
| --- | ---: | ---: |
| nothing | 629 ms | 86 ms |
| the heap string built for every lookup key | 207 ms | 62 ms |
| the CRT heap's cost per call | 407 ms | 49 ms |
| the string's second heap block | 448 ms | 66 ms |
| the staging copies in `buchar_assoc_insert` | 606 ms | 76 ms |
| the second probe after `contains` | 590 ms | 84 ms |
| the indirect key-witness call | 604 ms | 86 ms |
| C++ | 287-304 ms | 31.5 ms |

Every cost is an allocation or a repeated probe; the table itself is not one.
With the lookup allocation gone, BUCHAR's open-addressing table ran the same
work 1.5x faster than libc++'s chained one, and the C++ lane with BUCHAR's
FNV-1a hash ran as fast as with its own. The C++ lane allocates only for a new
key because libc++ keeps a string of up to 22 bytes inside the `std::string`.

`BUCHAR/5-41` removed the four costs between an `assoc` operation and its
table. A `let` bound to a slice and used only as an assoc key now borrows the
bytes it slices, and only `insert` copies it into a string. `[key]` after
`contains` reuses the slot found; `insert` stages its arguments only when they
alias the table's storage; and the probes call the key witness directly. On the
record machine that took this lane from 2.1x C++ to 0.66x at 1 000 000 bases,
and from 2.7x to 1.6x at 100 000, where most long k-mers are new keys.

`BUCLE/ARC-UPGRADE-1` removed the other two, for every program rather than for
this one: a string is one heap block, its bytes inside its own ARC object, and
every small block comes from BUCLE's own size-class allocator rather than from
the CRT heap. That took the lane to 0.52x C++ at 1 000 000 and 0.90x at
100 000, and its per-k sums to 138 and 32 ms, against 115 and 29 ms for all six
edits measured beside them. The allocator is 2% of the profile now.

What still separated the lane from those edits was the lookup itself: the
k = 1 to 6 tables, which allocate nothing at all, ran 30 to 45% slower than the
hand-edited lookup. Editing the IR again found one cost. `[key]` after
`contains` checked the slot found with a comparison of the key, a C runtime
`memcmp` call, which the hand edit had skipped. `BUCHAR/5-42` skips it when the
key is one unchanging binding, so the slot cannot hold another key, and compares
short keys inline everywhere else. The per-k sums at 1 000 000 bases fell to
within 2% of the edits'.

The sequence repeats every 139 968 bases, which is why the longer input is
mostly lookups and the shorter mostly insertions - and why the allocator hands
out 64 KiB pages and lays a page out afresh once its last block is freed. Its
first version kept one free list per size class, which gave k = 18's keys the
blocks of k = 12's dead table in that table's hash order; k = 18's lookups walk
its keys in insertion order, so every one of them missed the cache, and that k
took 95 ms instead of 49.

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
