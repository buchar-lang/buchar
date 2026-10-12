<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/buchar/method.md"} -->
# How BUCHAR's own benchmarks are measured

The benchmarks in this set measure BUCHAR against itself. One BUCHAR program
reaches several implementations of the same job - the solvers of its standard
library, the direct solver compiled into its runtime, and external libraries it
loads at run time - and they are timed side by side on one machine. The
question is which of BUCHAR's own routes to an answer is fastest and most
accurate, and how that changes with the size of the problem. How BUCHAR
compares with other languages is the
[cross-language set](../cross_language/method.md)'s question.

| Benchmark | What it compares |
| --- | --- |
| [Linear solve](linear_solve.md) | iterative methods, BUCHAR's native direct solver, and the SuperLU and Intel oneMKL backends, solving one sparse system |

## One program, several implementations

Each benchmark is one BUCHAR program that can run any of its lanes. The program
never names an external library: which one answers is chosen when the program
runs, so comparing two backends is the same executable run twice. A lane a
backend does not offer is shown as *unavailable*, and a lane a problem does not
admit - a method that needs a symmetric operator, on one that is not - is not
run at all. Neither is ever replaced by another implementation that would
answer in its place.

## The clock is inside each program

Each program reads `now()` around the work of the lane it runs, repeats it
several times, and reports the smallest time. The smallest, because every
error on a clock adds to a measurement and none subtracts. Starting the
process, assembling the matrix and loading an external library are outside the
timed bracket. A lane whose work is too short to time reliably repeats it
inside one bracket, and the time is divided by the repeats.

## Every answer is checked

Each run reports the status its solver returned and the relative residual
`||A x - b|| / ||b||` of the solution it produced. A run whose program fails,
or whose solver reports an error where it should succeed, fails the whole
benchmark, and a failed benchmark is never recorded. A method that does not
reach a requested accuracy in time is not a failure: it is reported, with the
residual it did reach.

## One thread, one compiler

Every backend runs on one thread, because that is what BUCHAR asks of an
external library. The programs are compiled once, to an executable, at
`-O 2`, whose default CPU baseline is `x86-64-v3`, and are not run in the JIT,
so no compilation happens in a process being timed.

## Optional backends are marked

A backend built on a library BUCHAR does not ship is marked *optional* on every
page, with its version and licence. Its rows show what the provider interface
makes possible; reproducing them needs that library.

## One machine, recorded with the release

The figures on these pages are one machine's. Each benchmark's results are
kept as a record together with everything needed to judge them - the CPU, the
operating system, the commit, the compiler and its flags, every external
library's name, version and licence, the number of trials, the iteration
budgets and the sizes - and every page shows that record beside its figures.
The records are made again for each release on the same reference machine.

No figure here is a portable claim. Another machine will give other times, and
the comparisons between the implementations are steadier than the times
themselves.
