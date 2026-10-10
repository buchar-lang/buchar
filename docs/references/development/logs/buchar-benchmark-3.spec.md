<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-3 - spectral-norm and n-body

Specification of a closed phase. Log: `buchar-benchmark-3.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The two entries below are the campaign specification's, as they stood when the
phase was scheduled; the campaign's shared rules and the benchmarks still to
come remain in `docs/references/phases/buchar-benchmark.md`. The `nbody` gate
was resolved by the maintainer as recommended, and is `DG-BENCHMARK-3-A` in
`docs/languages/buchar/design_visions_and_plans.md`.

## `spectralnorm` - floating-point arithmetic behind a call per element

**Measures** `float` arithmetic in a hot loop that calls a small function for
every element - whether BUCHAR inlines it as C++ does - over
`dynarray[float, 1]`.

**Program.** The Computer Language Benchmarks Game's spectral-norm: the
largest singular value of the infinite matrix
`A[i][j] = 1 / ((i + j)(i + j + 1) / 2 + i + 1)`, truncated to `n x n`, by 10
power iterations, each `v = A^T A u` then `u = A^T A v`, from `u` all ones.
`eval_a(i, j)` is the function called per
element; `multiply_av`, `multiply_atv` and `multiply_atav` are the loops. The
answer is `sqrt(u.v / v.v)`.

**Lanes.** `spectralnorm.bu`, `spectralnorm.cpp` (`std::vector<double>`),
`spectralnorm.py` (lists). **Reference:** the same iteration with `A` built as
a NumPy matrix and `A.T @ (A @ u)` - a tuned BLAS product, required as in
`heat2d`.

**Check.** The answer as `int(x * 10^15)`, relative 1e-12; the published value
at `n = 100` is `1.274219991`, which the reference is also compared with, as
`chudnovsky` compares its reference with the digits of pi.

**Sizes.** `n` of 100, 1000 and 5500, the last being the Benchmarks Game's;
the pure-Python lane stops at 1000.

**Probe first.** Whether `eval_a` is inlined into the loops at `-O 2`, from the
optimised IR - the answer is the benchmark's main finding, and it should be
predicted before it is measured.

## `nbody` - records in an array, `sqrt`, a tight floating-point loop

**Measures** `record` field access through an array of records, `sqrt`, and a
loop of floating-point arithmetic with no allocation at all.

**Program.** The Benchmarks Game's n-body: the Sun and four Jovian planets,
symplectic integration with `dt = 0.01`, the system's energy printed before and
after `steps` steps. A body is a record of seven `float` fields - position,
velocity, mass - never a record holding a static array.

**Lanes.** `nbody.bu` (`array[body, 5]`), `nbody.cpp` (`struct` array),
`nbody.py` (lists of objects or of lists, whichever is the plainer Python).
**Reference:** none from a library, because the standard library has no tuned
equivalent and NumPy over five bodies would be slower than the loop. The
published energies are the oracle: `-0.169075164` before any step,
`-0.169087605` after 1000 steps, and `-0.169059907` after 50 000 000.

**Check.** Both energies as `int(x * 10^12)`. Every lane performs the same
operations, so the lanes agree with each other to a relative 1e-12; at a
published size, each energy rounded to nine decimal places equals the
published value.

**Sizes.** `steps` of 1000 (the published check), 1 000 000 and 50 000 000;
the pure-Python lane stops at 1 000 000.

**Probe first.** That an array of records is updated in place through
`bodies[i].vx -= ...` and not through a copy of the record, and that a record
of seven `float`s carries no ARC traffic. A static array inside a record lowers
through two different layouts, which is the reason for seven scalar fields.

**Gate.** Whether a benchmark with no library reference row is acceptable when
published values exist, or whether the C++ lane stands in as the oracle above
the published size. Recommended: the published values plus agreement with C++,
stated in the README.
