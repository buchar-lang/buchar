<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/5-45 - subquadratic `bigint` division

**Commit:** `0b44e228` (2026-11-11)

**Kind:** fix

The Chudnovsky benchmark's `bigint` reference row was the slowest row at
100 000 digits. It took 0.495 s, against 0.361 s for the hand-written BUCHAR
lane, 0.327 s for C++ and 0.173 s for Python's `int`. It now takes 0.145 s,
3.4 times faster, and is ahead of Python's `int` (0.168 s). The fix is in
the `bigint` runtime fragment alone. No language, lowering or ABI signature
changed.

## Cause

A sample profile of `pi_bigint.exe 100000` put 76% of the samples in
`buchar_bigint_div`:

- 50% came from `root_10005`: each level's Newton steps divide a 2w-digit
  number by a w-digit one, and the top level does three of them.
- 25% came from the final `q * 426880 * root // t`: a 290 000-digit
  dividend over a 190 000-digit divisor.

Multiplication took about 18%. The fragment's division was Knuth's algorithm
D, which is quadratic: one division of 20 000 limbs by 10 000 is about 10^8
limb steps. Multiplication is Karatsuba. DG-5-38-A says these are the
algorithms Python's `int` uses, but that holds only for short operands.
Above about 300 digits CPython moves to the recursive division in `_pylong`,
so on these sizes the row compared a quadratic division with a subquadratic
one.

## What changed

- `languages/buchar/runtime/buchar_bigint_rt.c`: Burnikel and Ziegler's
  recursive division. `divide_2n1n` splits a 2n/n division into two 3n/2n
  steps. `divide_3n2n` estimates the quotient from the divisor's top half,
  corrects it with one product against the bottom half, and adds the divisor
  back at most twice. `divide_burnikel_ziegler` scales the divisor to j * 2^k
  limbs with j <= 80 and its top bit set, then runs long division over the
  dividend in blocks of that length. Algorithm D remains as the base case and
  for any division whose divisor has at most 80 limbs
  (`BURNIKEL_ZIEGLER_LIMBS`) or whose quotient is shorter than 40 limbs
  (`BURNIKEL_ZIEGLER_QUOTIENT_LIMBS`). The products are the existing
  Karatsuba, and every buffer is a checked scratch allocation that is freed.
- `languages/buchar/runtime/buchar_abi.json`: the `bigint_div` doc string
  names both algorithms. The ABI baseline records signatures only, so it did
  not move.
- `tests/runtime/program_instruction_baseline.json`: two new mnemonics,
  `shlxl` and `vpsrlvd`. Both are x86-64-v3 (BMI2 and AVX2), both come only
  from `buchar_bigint_div`, where the 32-bit shift helpers inline, and the
  vocabulary was re-recorded over the whole corpus.

Timed standalone, a 2n/n division costs:

| Divisor limbs | Before | After |
| ---: | ---: | ---: |
| 81 | 7.0 µs | 6.3 µs |
| 400 | 153 µs | 78 µs |
| 1 000 | 943 µs | 318 µs |
| 10 000 | 90.3 ms | 13.0 ms |

At the threshold it is no slower. The profile after the change is
multiplication-bound: Karatsuba takes 78% of the samples, and algorithm D's
base case and the 3n/2n step take under 4%. A different threshold could
therefore gain little.

## Cases

- `t1423_bigint_division_recursive`, `expect_heap_balance`. It reaches the
  new path with seven operand shapes:
  - a quotient of all-ones limbs;
  - a remainder of b - 1, which makes the B^n - 1 estimate;
  - a divisor whose top half is a lone bit and whose bottom half is all ones,
    so an estimate is corrected twice;
  - a quotient ten divisor-blocks long, in all four sign combinations;
  - a divisor whose top bit is already set;
  - a power-of-two divisor.

  Each line checks `a == (a // b) * b + a % b`, the bound on the remainder
  and its sign. It then prints the quotient and remainder modulo a prime,
  and the output matches Python's `int`. The defect was speed, not a wrong
  answer, so the case passes on the old compiler too. It guards the new path
  against a regression.

`t1400_bigint_arithmetic` already reached the path, with 298- and 351-limb
divisors, and is unchanged.

## Validation

- The fragment alone was compiled into a C driver against stand-in ARC
  doors and checked against Python's `int`. The 5-38 mixed-operation oracle
  ran 4 seeds of 1 609 cases. A division oracle ran 6 seeds of 500 cases:
  divisors of 79 to 3 000 limbs, quotients of 1 to 12 000 limbs, all-ones
  runs, remainders of 0, b - 1 and q * b - 1, and every sign. There were no
  mismatches, and every allocation was freed. An instrumented copy showed
  every new branch taken: the B^n - 1 estimate, one correction and two
  corrections.
- Dev and Stable release presets built without warnings, after all three
  languages were regenerated.
- `check_runtime_fragments.py` passed on Dev and Stable;
  `check_runtime_abi.py`, `check_vocabulary_agreement.py`,
  `check_runtime_ownership.py` and, after the re-record,
  `check_program_target.py` passed on Dev.
- `t1423` runs identically in hardcoded and dynamic mode at `-O 0` and
  `-O 2`, with 14 370 allocations and 14 370 frees. Its golden was recorded
  under parity.
- BUCHAR compile, full suite under `parity --deep` on Dev: 1 854 passed and
  1 failed. The failure was `t1024_bud_walked_shapes_refused`, whose own
  execution exceeded the 5 s limit in hardcoded mode under the parallel run.
  It uses no `bigint`, and it passes alone. No existing golden moved. The 12
  `bigint` cases, `t1423` included, also pass under `parity` on Stable.
- The Chudnovsky benchmark, smallest of 5 trials on Dev, at 1 000, 10 000
  and 100 000 digits: `bigint` took 97 µs, 3.5 ms and 0.145 s, where it took
  123 µs, 5.9 ms and 0.495 s before. Every digit agrees with the reference.
  The recorded results in `results/` were not re-recorded.

## Remaining risk

- Decimal conversion is still quadratic. It is outside the benchmark's
  timing bracket, but it is 9% of the process's samples at 100 000 digits.
- DG-5-38-A's rationale still says algorithm D is the algorithm Python uses.
  The record is history and was not edited. The fragment's header and the
  ABI doc now state the algorithm in use.
