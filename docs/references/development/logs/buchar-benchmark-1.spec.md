<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-1 - cross-language Chudnovsky pi benchmark

Specification of a closed phase. Log: `buchar-benchmark-1.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

## Objective

Open a second kind of benchmark beside `benchmarks/buchar/`: one program,
written identically in several languages, timed on one machine. The first is pi
to 100 000 decimal digits by the Chudnovsky series with binary splitting.

## Resolved gate `DG-BENCHMARK-1-A` - what is compared

Published Chudnovsky benchmarks for C, Rust and Go call GMP, so they time GMP.
BUCHAR has no arbitrary-precision integer, so that comparison would set
hand-written BUCHAR against hand-tuned assembly and say nothing about the
language. Decided 2026-10-07:

- **Every lane runs the same algorithm over the same hand-written bignum**:
  BUCHAR, C++, and Python on lists. The figure measures code generation.
- **Python's built-in `int` is a reference row**, labelled as a library and
  never ranked with the lanes. It shows where a tuned bignum sits without
  pretending to be the same program, and costs no dependency. GMP is not added.

Probe before the gate: a 4000 x 4000-limb schoolbook multiply took 29.3 ms in
BUCHAR `-O 2`, 29.0 ms in `clang++ -O2` from the preset toolchain, 7.3 s in
Python on lists and 2.6 ms in Python `int`.

## Program

One algorithm, ported line for line:

- **Representation**: sign plus little-endian base-10^9 limbs in 64-bit signed
  integers. A limb product is below 10^18, so no 128-bit product, shift or
  bitwise operator is needed - BUCHAR has none - and decimal output is direct.
- **Kernels**: add, subtract, multiply by a small integer, schoolbook multiply,
  and Karatsuba above a fixed limb threshold shared by all lanes.
- **Series**: binary splitting `P, Q, T` over `[a, b)`, terms
  `N = digits / 14.18 + 2`.
- **Final step without long division**: fixed-point Newton iterations with
  precision doubling - `1/sqrt(10005)` and `1/(13591409 Q + T)` - then
  multiplications only. Fixed point is scaled by whole limbs, so truncation is
  dropping limbs.
- **Output**: the timed section prints seconds; the digits are printed after the
  bracket so their formatting is not timed.

Results return through `ref` parameters, not tuples: `1-47` and `1-48` make
tuple returns of arrays and recursive tuple unpacking unusable.

## Measurement

Same conventions as `benchmarks/buchar/linear_solve`: the clock is inside each
program (`now()`, `std::chrono::steady_clock`, `time.perf_counter`), each figure
is the minimum of several in-process trials, and process wall time is recorded
beside it, not as it. Digits are a command-line argument, so one executable
serves a sweep. The pure-Python lane is capped by size, because it is about 250
times slower; a skipped size is shown, not hidden.

**Correctness is checked, not assumed**: the driver compares every lane's
complete digit string with the Python `int` reference, and the reference's
first 50 digits with a constant.

## Layout and toolchain

`benchmarks/cross_language/chudnovsky/`: `pi.bu`, `pi.cpp`, `pi.py`,
`pi_reference.py`, `run.py`, `README.md`. C++ is built with the compiler that
built the selected tree, read from that tree's `CMakeCache.txt`, so both
compiled lanes share one LLVM. Every artifact goes under
`local/tmp/benchmarks/chudnovsky/`.

## Validation

`run.py --build dev` at small sizes and at 100 000 digits, with all lanes
agreeing with the reference; `python tests/docs/validate_agent_docs.py`;
`git diff --check`. No compiler source changes, so no harness run is owed.
