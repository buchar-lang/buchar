<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-2 - a shared driver, a heat stencil with units, and k-nucleotide

Specification of a closed phase. Log: `buchar-benchmark-2.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

## Objective

`BUCHAR/BENCHMARK-1` measured one corner of BUCHAR: 64-bit integer arithmetic
over `dynarray[int, 1]`, recursion and `ref` results. This phase measures three
more, under the rules `DG-BENCHMARK-1-A` set - one program per language, the
clock inside it, the smallest of several trials, every result checked:

- **`heat2d`** - floating-point arithmetic over `dynarray[float, 2]`, the access
  pattern no benchmark yet exercises.
- **The cost of units** - the same stencil with temperatures, lengths and times
  as quantities, as a second BUCHAR lane of `heat2d`.
- **`knucleotide`** - `assoc[string, int]`, string slicing and ARC strings.

The two Python-run drivers would otherwise repeat `chudnovsky/run.py`, so the
build, run, check and tabulate steps move into one shared module and
`chudnovsky/run.py` is rewritten onto it without changing its options, its
table, or its JSON beyond one added field.

## Resolved gates

**`DG-BENCHMARK-2-A` - a third-party reference row. Resolved 2026-10-09: NumPy,
required by `heat2d` only.** `DG-BENCHMARK-1-A` added no third-party library to
supply a reference row, because Python's `int` was the tuned library for pi.
The standard library has no tuned array kernel, so a stencil has no reference
without one. `heat2d` requires NumPy and refuses to run without it; NumPy is the
labelled reference row and the correctness oracle at every size. The rule
becomes: a third-party library may supply a reference row when the standard
library has no tuned equivalent, and only as a reference row. `chudnovsky` and
`knucleotide` stay standard-library only. Rejected: no reference row (two
compiled lanes could agree on a wrong answer above the pure-Python cap), and
NumPy optional with C++ as fallback oracle (a fallback path the policy
discourages).

**`DG-BENCHMARK-2-B` - where the units benchmark lives. Resolved 2026-10-09: a
lane of `heat2d`.** `heat2d` gains a `BUCHAR (units)` lane beside `BUCHAR`,
sharing the driver, oracle and sizes. Rejected: its own directory, which would
duplicate the C++ and Python lanes or import them across directories.

**Floating-point contraction. Resolved 2026-10-09 with the maintainer.** BUCLE
sets no fast-math flag, so BUCHAR never fuses a multiply and an add; clang
contracts by default (`-ffp-contract=on`) and at `x86-64-v3` would emit FMA.
The C++ lane is built with `-ffp-contract=off` so neither compiled lane has an
optimisation the other lacks, the flags are recorded in the JSON, and
floating-point results are compared with a tolerance rather than exactly.

## The shared driver

`benchmarks/cross_language/driver.py`, imported by each benchmark's `run.py`.
It owns: the common options (`--build`, `--trials`, `-O`, `--cxx`,
`--timeout`, `--json`), locating `bucle` and the tree's C++ compiler, building a
BUCHAR and a C++ lane into `local/tmp/benchmarks/<name>/`, running a program
with an optional stdin file, the sweep over sizes with per-lane size caps, the
table, and the JSON. A benchmark supplies its sizes, its lanes, its reference
command, its check, and optionally an input generator and a reference
validation.

The program protocol stays `BENCHMARK-1`'s: arguments `<size> <trials>`, first
line `seconds <smallest trial>`, then whitespace-separated result tokens the
check compares with the reference's.

## `heat2d`

Explicit (FTCS) heat equation on the unit square, `n x n` nodes,
`dx = 1 / (n - 1)` m, diffusivity `1e-4` m^2/s, `dt = 0.2 dx^2 / alpha`, 100
steps. All nodes start at 300 K; the edge `i = 0` is held at 400 K. A step
writes every interior node of the second grid from the first, as
`u + alpha * dt / (dx * dx) * (N + S + W + E - 4 u)` in that operand order in
every lane, then the grids swap. A trial is initialisation plus the 100 steps.

Result tokens: the mean of all nodes and four nodes - `(n/2, n/2)`, `(1, n/2)`,
`(n/4, n/2)`, `(1, 1)` - each printed as `int(x * 1e9)`, because BUCHAR prints a
`float` with `%g` and has no format with more digits. The check accepts a
relative difference up to 1e-9.

Lanes: `heat.bu` (`dynarray[float, 2]`), `heat_units.bu` (the same program with
`dynarray[temperature, 2]` and the dimensioned expression in the loop),
`heat.cpp` (one `std::vector<double>`, `i * n + j`), `heat.py` (lists of
lists, capped by size). Reference: `heat_reference.py`, the same step as NumPy
slices.

A whole-array BUCHAR lane over `view`s is not written: `view` has no `+`, `-` or
scalar `*`, so the only whole-array form would copy shifted arrays, which no
programmer would write.

## `knucleotide`

The Computer Language Benchmarks Game program, counting rather than reading.
The driver generates the sequence once, by the fasta generator's linear
congruential step with the homo sapiens base frequencies, and writes it as
60-character lines; every lane reads it on stdin. A trial builds a full
frequency table of the k-mers for k in 1, 2, 3, 4, 6, 12, 18.

Result tokens: every 1-mer and 2-mer with its count in a fixed order, the number
of distinct keys for each k, and the counts of `GGT`, `GGTA`, `GGTATT`,
`GGTATTTTAATT`, `GGTATTTTAATTTATAGT`. All integers, compared exactly.

Lanes: `knucleotide.bu` (`assoc[string, int]` over `string[i..i + k - 1]`),
`knucleotide.cpp` (`std::unordered_map<std::string, std::int64_t>` over
`substr`), `knucleotide.py` (`dict` over slices). Reference:
`knucleotide_reference.py`, `collections.Counter`. Each lane counts with its
language's ordinary insert-or-increment; the README states the difference.

Reading the input is outside the bracket. In BUCHAR it is a line-by-line `+=`,
which copies the whole string each time (`6-9`); that cost shows in the
process-time column and is not routed around. `input()` truncates a line at
4095 bytes (`1-56`), which 60-byte lines never reach. Every lane stops reading
at an empty line, which is what BUCHAR's `input()` returns at the end of input,
so a short input fails the check rather than hanging a lane.

## Defects this phase records, not fixes

- `1-55` - `s += c` with a `char` `c` reaches LLVM and fails IR verification.
- `1-56` - `input()` silently truncates a line at 4095 bytes.
- `6-9` - string `+` and `+=` copy the whole string, so building one by appends
  is quadratic.
- `6-8` - a 2-D stencil's per-access bounds checks keep its loop scalar.
  Added while implementing, from `heat2d`'s first figures.
- `OTHER/PROF-2` - the sampling profiler gives its program no stdin. Added
  while implementing, when profiling `knucleotide`.

## Layout

```text
benchmarks/cross_language/
  README.md            conventions shared by every benchmark; the driver
  driver.py            the shared driver
  chudnovsky/          unchanged programs; run.py rewritten onto driver.py
  heat2d/              heat.bu heat_units.bu heat.cpp heat.py heat_reference.py run.py README.md
  knucleotide/         knucleotide.{bu,cpp,py} knucleotide_reference.py run.py README.md
```

## Validation

- Each `run.py --build dev` at its default sizes: no lane wrong or failed.
- `chudnovsky/run.py --build dev` before and after the rewrite: identical
  digits and the same table shape and JSON keys.
- `heat2d` and `knucleotide` at small sizes on `--build stable`.
- The driver reports a lane outside tolerance or unequal as `WRONG`, a crash
  as `FAILED`, and a capped size as `SKIPPED`, and counts the first two as
  failures.
- The C++ lanes build without a warning under `-Wall -Wextra`.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`.

No compiler, generator or language input changes, so no harness run is owed.
