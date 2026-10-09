<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-2 - a shared driver, a heat stencil with units, and k-nucleotide

**Commit:** `dda68ee0` (2026-10-09)

The second phase of `benchmarks/cross_language/`. `BENCHMARK-1` measured
integer arithmetic over `dynarray[int, 1]`; this one adds a floating-point
stencil over `dynarray[float, 2]`, the same stencil with typed quantities, and
string-keyed counting over `assoc[string, int]`, on a driver the three
benchmarks now share. No compiler source, no canonical language input, no
generated product.

## The gates

Both resolved by the maintainer before implementation; the reasoning is in
`docs/languages/buchar/design_visions_and_plans.md`, *Cross-language
benchmarks*, and the specification sits beside this log as
`buchar-benchmark-2.spec.md`.

- `DG-BENCHMARK-2-A` - NumPy may supply a reference row because the standard
  library has no tuned array kernel, and `heat2d` requires it.
- `DG-BENCHMARK-2-B` - the cost of units is a second BUCHAR lane of `heat2d`,
  not a benchmark of its own.

The maintainer also agreed that floating-point results are compared to a
tolerance and that C++ is built with `-ffp-contract=off`: BUCLE sets no
fast-math flag, so BUCHAR never fuses a multiply and an add, and clang does by
default.

## The shared driver

`benchmarks/cross_language/driver.py` holds the options, the toolchain lookup,
both builds, the program protocol, the sweep, the table and the JSON.
`chudnovsky/run.py` went from 205 lines to 82 on it. Its options are unchanged,
its JSON gains one key, `cxx_flags`, and its table's lane column widened from
22 to 26 characters to fit `BUCHAR (units)`. A run before and after, at 1 000
and 10 000 digits, gave every lane's digits equal to the reference's both times
and the same JSON keys apart from `cxx_flags`.

The driver was checked against lanes built to fail: a value 3e-10 off passes
the tolerance and 1e-7 off is `WRONG`, any difference is `WRONG` under the
exact check, a crash is `FAILED`, a capped size is `SKIPPED`, and only `WRONG`
and `FAILED` count as failures.

## `heat2d`

The 2-D explicit heat equation, 100 steps over `n x n` nodes, in `heat.bu`,
`heat_units.bu`, `heat.cpp`, `heat.py`, with NumPy slices as the reference.
BUCHAR prints a float with `%g`, so every value is printed as
`int(kelvin * 10^9)` and checked to a relative 1e-9. Two of the first check
nodes - the centre and `(n/4, n/2)` - turned out never to change, because heat
travels one node a step; the nodes are now at fixed depths from the hot edge.

BUCHAR runs 5x slower than C++ while the grids fit in cache and 2x at
`n = 1000`. The loop is scalar with a bounds-check branch per access, where C++
runs four doubles wide. C++ with libc++ hardening keeps C++'s speed; C++ checking
each axis against extents the compiler cannot relate to the loop bound runs at
BUCHAR's speed with no vector instruction. Recorded as `6-8`.

**Units cost nothing.** `step`, `simulate` and `initialise` compile to the same
optimised IR in both BUCHAR lanes. The units lane is nevertheless 15-30% faster
in every run, and that is code placement: the same machine code sits 0x70 bytes
lower, and its inner loop starts on a 64-byte boundary. The README says to read
the difference as an alignment effect.

No whole-array lane: `view` has no `+`, `-` or scalar `*`.

## `knucleotide`

The Benchmarks Game program counting k-mers for k = 1 to 18, on the fasta
generator's sequence, which `run.py` writes once per length and every lane
reads on stdin. Reported as integers and checked exactly against
`collections.Counter`.

BUCHAR runs 2.7x slower than C++. A profile of a self-generating copy puts about
60% of the time in the heap: every k-mer slice is a new heap string, which an
18-byte `std::string` in libc++ never is, and every table frees its keys. About
23% more is hashing and comparing through the string witnesses.

Reading the input exposed three defects. `seq += c` with a `char` fails IR
verification (`1-55`); `input()` truncates a line at 4095 bytes without a word
(`1-56`); and every string append copies the whole string (`6-9`), so 16 667
appends of a 60-byte line take 4.2 s against 14 ms to read them. The lanes read
60-byte lines, which `1-56` never reaches, and `6-9` is left in the process
column rather than routed around. Profiling `knucleotide` directly was
impossible because the profiler gives its program no stdin (`OTHER/PROF-2`).

The first BUCHAR and Python lanes looped forever on a short input, because
`input()` and `readline()` return an empty line at the end of input; every lane
now stops at an empty line, and a short input fails the check.

## Files changed

- `benchmarks/cross_language/driver.py`, `README.md` - new.
- `benchmarks/cross_language/chudnovsky/run.py` - rewritten onto the driver;
  `README.md` - the C++ flags and the driver.
- `benchmarks/cross_language/heat2d/` - `heat.bu`, `heat_units.bu`,
  `heat.cpp`, `heat.py`, `heat_reference.py`, `run.py`, `README.md`, new.
- `benchmarks/cross_language/knucleotide/` - `knucleotide.bu`,
  `knucleotide.cpp`, `knucleotide.py`, `knucleotide_reference.py`, `run.py`,
  `README.md`, new.
- `docs/todo.md` - defect entries `1-55`, `1-56`, `6-8`, `6-9` and
  `OTHER/PROF-2`, class L's active members, the BUCHAR-6 preamble pointing at
  this log; the phase's own entry added and removed.
- `docs/languages/buchar/design_visions_and_plans.md` - `DG-BENCHMARK-2-A` and
  `DG-BENCHMARK-2-B`.
- `docs/references/development/python_tooling_reference.md` - rows for the two
  new drivers and the shared module.
- `docs/references/development/logs/buchar-benchmark-2.md` and
  `buchar-benchmark-2.spec.md` - this log and its specification.

## Generated files regenerated

`out/docs/phase_index.md` only. No language product: nothing under
`languages/`, `src/` or `include/` changed.

## Validated

- `heat2d/run.py --build dev` at 100, 300 and 1000; `knucleotide/run.py
  --build dev` at 100 000 and 1 000 000; `chudnovsky/run.py --build dev` at
  1 000, 10 000 and 100 000: every lane agreeing with its reference, exit 0.
- The same three on `--build stable` at 100 and 300, 100 000, and 1 000 and
  10 000: every lane agreeing, exit 0.
- `chudnovsky/run.py` before and after the rewrite, as above.
- The driver's failure reporting, as above.
- The three C++ lanes under `-Wall -Wextra`: no warning.
- `1-55`, `1-56` and `6-9` reproduced on Dev and Stable at `-O 0` and `-O 2`.
- `python tests/docs/validate_agent_docs.py` and `git diff --check`: clean.

No harness run is owed: no compiler, generator or language input changed.

## Remaining risk

- The figures are one machine's and noisy: the C++ `heat2d` figure at
  `n = 300` moved from 4.4 ms to 7.5 ms between two runs.
- The tolerance absorbs the mean's summation order; it would also absorb a lane
  that differed from the reference in the tenth significant digit for another
  reason. The four checked nodes agree exactly today.
- The `knucleotide` profile is of a copy that generates its sequence, not of
  the lane itself, and names DLL frames by their nearest export.
- NumPy is now a requirement of one optional benchmark.
- The reproductions under `local/playground/buchar/benchmark2/` and
  `local/playground/cpp/benchmark2/` are untracked and will not survive a clean
  worktree; each entry states its reproduction in words as well.
