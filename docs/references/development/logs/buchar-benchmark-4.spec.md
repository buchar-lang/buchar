<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-4 - mandelbrot

Specification of a closed phase. Log: `buchar-benchmark-4.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The entry below is the campaign specification's, as it stood when the phase
was scheduled; the campaign's shared rules and the benchmarks still to come
remain in `docs/references/phases/buchar-benchmark.md`. Its two gates were
resolved by the maintainer - the C++ gate differently from the recommendation
below, with two C++ lanes - and are `DG-BENCHMARK-4-A` and `DG-BENCHMARK-4-B` in
`docs/languages/buchar/design_visions_and_plans.md`.

## `mandelbrot` - `complex` arithmetic

**Measures** BUCHAR's `complex` in a hot loop: whether `z * z + c` compiles to
four multiplies and a handful of adds, or carries the NaN recovery that
C99 Annex G requires of a complex multiply.

**Scheduled as `BUCHAR/BENCHMARK-4`.** BUCHAR has had shifts and `or` on
integers since `BUCHAR/1-60`, so that phase may check the published bit-packed
PBM output instead of the two counts below, and decides which at its gate.

**Program.** The Benchmarks Game's mandelbrot without its bit packing: an
`n x n` grid over `[-1.5, 0.5] x [-1, 1]`, 50 iterations, escape at
`|z|^2 > 4`. The answer is the number of points that never escape, and the sum
of escape iterations over the points that do.

**Lanes.** `mandelbrot.bu` (`complex`), `mandelbrot.cpp`
(`std::complex<double>`), `mandelbrot.py` (Python's `complex`).
**Reference:** NumPy over a complex array, with an escape mask.

**Check.** Both counts exactly. A point on the boundary can escape one
iteration earlier in one lane if the operations differ, so the lanes must use
`abs2(z) > 4.` - not `abs(z) > 2.` - and the same multiply. If they still
differ, the check becomes a tolerance on the iteration sum, and the README
says why.

**Sizes.** `n` of 200, 1000 and 4000; the pure-Python lane stops at 1000.

**Probe first.** What each lane's complex multiply compiles to, read from the
optimised IR and the disassembly: an inline product, an inline product with a
NaN-recovery branch, or a call to `__muldc3`. If C++ carries a recovery that
BUCHAR does not, the C++ lane is paying for a guarantee BUCHAR does not give,
and the gate below decides what to do about it.

**Gate.** Whether the C++ lane is built to match BUCHAR's complex arithmetic -
with `-fcx-limited-range`, if the probe shows that flag removes the recovery,
as `-ffp-contract=off` matches BUCHAR's contraction - or left at the C++
default and the difference reported. Recommended: match BUCHAR, and record the
flag in the JSON as `cxx_flags` already records the others.
