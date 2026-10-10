<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Cross-language benchmarks

`benchmarks/buchar/` asks how fast BUCHAR does something. This directory asks
how fast BUCHAR runs a program that another language also runs: one algorithm,
written as the same program in BUCHAR, C++ and Python, timed on one machine.

| Benchmark | What it exercises in BUCHAR | Reference row |
| --- | --- | --- |
| [`chudnovsky/`](chudnovsky/README.md) | 64-bit integer arithmetic over `dynarray[int, 1]`, recursion, `ref` results - pi to 100 000 digits on a hand-written bignum | Python `int` |
| [`heat2d/`](heat2d/README.md) | floating-point loops over `dynarray[float, 2]`, and the run-time cost of units | NumPy |
| [`knucleotide/`](knucleotide/README.md) | `assoc[string, int]`, string slicing, ARC strings | `collections.Counter` |
| [`spectralnorm/`](spectralnorm/README.md) | floating-point arithmetic over `dynarray[float, 1]` behind a call per element | NumPy |
| [`nbody/`](nbody/README.md) | `record` fields through an `array` of records, `sqrt`, a loop that allocates nothing | none - C++ is the oracle |

```powershell
python benchmarks/cross_language/chudnovsky/run.py --build dev
python benchmarks/cross_language/heat2d/run.py --build dev
python benchmarks/cross_language/knucleotide/run.py --build dev
python benchmarks/cross_language/spectralnorm/run.py --build dev
python benchmarks/cross_language/nbody/run.py --build dev
```

## The rules every benchmark keeps

- **One program, not one answer.** Every lane runs the same algorithm over the
  same data structure, loop for loop, so a figure measures how the language
  executes it. A lane is written the way a programmer would write it, and
  routes around a BUCHAR defect only when the natural form would not compile or
  would compute the wrong answer, saying so in its source. A defect that only
  costs time stays in, and is recorded in `docs/todo.md`.
- **A reference row is a tuned library**, run beside the lanes and never ranked
  with them. It says where a tuned implementation stands, and it is the source
  of truth for every lane's answer. It comes from Python's standard library
  unless the standard library has nothing tuned for the job; `heat2d`'s is
  NumPy for that reason, and it is required there. Where no library has
  anything tuned at all, as for `nbody`, the C++ lane is the oracle instead:
  it runs first, must reproduce the published answers wherever a size has
  them, and stays a ranked lane.
- **The clock is inside each program**: `now()`,
  `std::chrono::steady_clock`, `time.perf_counter`. Each program repeats its
  computation `--trials` times and prints the smallest bracket - the smallest,
  because every error on a clock adds. Process wall time is recorded beside it
  as `seconds_process`; it is not the measurement, it shows what start-up,
  input and output add.
- **The two compiled lanes share one LLVM.** C++ is built by the compiler that
  built the selected BUCHAR tree, read from its `CMakeCache.txt`, with
  `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static`. BUCHAR is built
  at `-O 2`, whose default CPU baseline is also `x86-64-v3`. BUCLE never fuses a
  multiply and an add, and clang would by default, so contraction is off for
  C++. The flags match; the optimisers do not quite. BUCLE's middle end runs
  without a target and without the SLP vectorizer (`BUCLE/OPT-2`), so no
  BUCHAR loop is vectorized at `-O 2`, while clang vectorizes wherever it may.
  Each benchmark's README says where that shows.
- **Nothing is accepted unchecked.** Every lane's answer is compared with the
  reference's - exactly for integers, to a stated tolerance for floating point.
  A lane that disagrees is reported `WRONG`, one that crashes `FAILED`, and
  either fails the run. A size a slow lane is capped below is `SKIPPED`, never
  left out.

No figure in any README here is a portable claim; each is one machine's, at
the commit its README names.

## The shared driver

`driver.py` holds what every `run.py` would otherwise repeat: the common
options, locating `bucle` and the tree's C++ compiler, building the BUCHAR and
C++ lanes, running a program with an optional stdin file, the sweep over sizes,
the table and the JSON. A benchmark's `run.py` supplies its sizes, its lanes,
its reference - or the lane that is its oracle - its check, and where it
needs one, its input.

Every program follows one protocol: arguments `<size> <trials>`, a first line
`seconds <smallest trial>`, then whitespace-separated result tokens that the
benchmark's check compares with the reference's.

Options every `run.py` accepts:

| Option | Meaning |
| --- | --- |
| `--build dev\|stable` | the BUCHAR tree; required when both exist |
| `--trials N` | in-process repetitions, default 3; the smallest is reported |
| `-O N` | BUCHAR optimisation level, default 2 |
| `--cxx PATH` | the C++ compiler, when the tree's `CMakeCache.txt` cannot name it |
| `--timeout S` | seconds allowed to one program run, default 1800 |
| `--json PATH` | also write every result, with the C++ flags, to this file |

Everything built or written goes under `local/tmp/benchmarks/<benchmark>/`.

## Adding a benchmark

A new directory holds the programs - one per lane, plus a reference - a
`run.py` built on `driver.py`, and a README in the shape of the existing ones:
what is measured, why the comparison is fair, how it is checked, the first
results and what the gap is made of. The Python lane is the readable statement
of the algorithm; the other lanes follow it line for line.
