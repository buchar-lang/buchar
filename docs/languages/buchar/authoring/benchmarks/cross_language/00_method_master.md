<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/method.md"} -->
# How the cross-language benchmarks are measured

Each cross-language benchmark is one algorithm written as the same program in
BUCHAR, C++ and Python and timed on one machine. The question is how fast
BUCHAR executes a program that another language also executes, not how fast
the problem can be solved. This page states the rules every benchmark keeps;
each benchmark's own page says what it measures and how its answer is checked.

| Benchmark | What it exercises in BUCHAR | Reference row |
| --- | --- | --- |
| [Chudnovsky pi](chudnovsky.md) | 64-bit integer arithmetic over `dynarray[int, ..]`, recursion, `ref` results - pi to 100 000 digits on a hand-written bignum | Python `int`, and BUCHAR's `bigint` |
| [Dijkstra](dijkstra.md) | a binary heap in `dynarray[int, ..]`, and a `list[int]` grown by `append` as a queue, on a grid larger than the cache | `heapq` |
| [Heat stencil](heat2d.md) | floating-point loops over `dynarray[float, 2]`, and the run-time cost of units | NumPy |
| [Interpreter](interpreter.md) | a `match` over an `enum` of opcodes, executed over a thousand million times | none - C++ is the oracle |
| [k-nucleotide](knucleotide.md) | `assoc[string, int]`, string slicing, reference-counted strings | `collections.Counter` |
| [LU factorisation](lu.md) | a triangular loop nest over `matrix[float, n, n]`, and an array assigned once per trial | NumPy |
| [Mandelbrot](mandelbrot.md) | `complex` arithmetic in a hot loop, against C++ with and without the guards its complex type carries | NumPy |
| [Matrix product](matmul.md) | a triple loop over `matrix[float, n, n]`, against BUCHAR's own `a * b` | NumPy |
| [N-body](nbody.md) | `record` fields through an `array` of records, `sqrt`, a loop that allocates nothing | none - C++ is the oracle |
| [Spectral norm](spectralnorm.md) | floating-point arithmetic over `dynarray[float, ..]` behind a call per element | NumPy |
| [Symbolic Jacobian](symbolic_jacobian.md) | Newton's method with a Jacobian that `@d` derives while compiling, against the same Jacobian written by hand | none - C++ is the oracle |

## One program, not one answer

Every lane runs the same algorithm over the same data structure, loop for
loop, so a figure measures how the language executes it. A lane is written the
way a programmer would write it. It departs from that only where the natural
form would not compile or would compute the wrong answer, and its source says
so. A known weakness that only costs time stays in, because a benchmark exists
to make it visible.

## A reference row is a tuned library, never ranked

Beside the lanes runs a reference: a tuned library doing the same job. It
shows where tuned code stands, and it is the source of truth for every lane's
answer, but it is drawn apart from the lanes and never ranked with them. It
comes from Python's standard library unless that has nothing tuned for the
job, in which case it is NumPy.

Where no library has anything tuned at all, the C++ lane is the **oracle**
instead: it runs first at every size, it must reproduce the published answers
wherever a size has them, and it stays a ranked lane.

## The clock is inside each program

Each program reads its own clock - `now()` in BUCHAR,
`std::chrono::steady_clock` in C++, `time.perf_counter` in Python - around its
computation, repeats the computation several times, and reports the smallest
time. The smallest, because every error on a clock adds to a measurement and
none subtracts. Starting the process, reading input and printing the answer
are outside the timed bracket.

## The two compiled lanes share one LLVM

C++ is built by the same LLVM-based toolchain that built the BUCHAR compiler,
with these flags:

```text
-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static
```

BUCHAR is built at `-O 2`, whose default CPU baseline is also `x86-64-v3`.
BUCHAR never fuses a multiply and an add into one instruction, and clang would
by default, so contraction is off for C++. Both optimisers tune for the same
CPU and run the loop and SLP vectorizers. Neither reassociates floating-point
arithmetic, so neither vectorizes a sum that must be taken in order.

Where standard C++ keeps a guarantee that BUCHAR does not give, a benchmark may
add a second C++ lane held to BUCHAR's rule - built with one more flag, or
written without the guarded library call - beside the C++ lane as written. Its
page says what it changes and why, its record names the flag, and its figures
draw it in C++'s colour, dashed. The C++ lane as written remains the baseline.

## Nothing is accepted unchecked

Every lane's answer is compared with the reference's: exactly for integers,
and to a stated tolerance for floating point. A lane that disagrees is
reported as wrong, and one that crashes as failed; either fails the run, and a
failed run is never recorded. A size a slow lane is not run at is shown as
*skipped*, never left out.

## One machine, recorded with the release

The figures on these pages are one machine's. Each benchmark's results are
kept as a record together with everything needed to judge them - the CPU, the
operating system, the commit, the compilers, their versions and flags,
Python's version and the libraries a reference needs, the number of trials
and the sizes - and every page shows that record beside its figures. The
records are made again for each release on the same reference machine, so the
pages of one release describe one machine and one compiler.

No figure here is a portable claim. Another machine will give other times, and
the ratios between the lanes are steadier than the times themselves.
