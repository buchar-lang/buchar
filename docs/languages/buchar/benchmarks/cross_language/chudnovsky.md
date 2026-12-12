<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Chudnovsky pi - integer arithmetic on a hand-written bignum

Pi to 100 000 decimal digits by the Chudnovsky series with binary splitting,
written as the same program in BUCHAR, C++ and Python. The question is how fast
BUCHAR executes a program that C++ also executes, not how fast it can compute
pi.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## Why every lane carries its own bignum

Published Chudnovsky benchmarks for C, Rust and Go call GMP, so what they time
is GMP: hand-tuned assembly with FFT multiplication, the same library under
every language. BUCHAR's arbitrary-precision integer is its own runtime, not
GMP, so taking part in that comparison would set one bignum library against
another and say nothing about BUCHAR's code generation.

So every lane runs **the same algorithm over the same hand-written bignum**,
function for function and loop for loop, and the figures measure code
generation. Python's built-in `int` - a C library with Karatsuba
multiplication - runs beside them as the reference row: it shows where a tuned
bignum stands, it is the source of truth for the digits, and it is never
ranked with the lanes. BUCHAR's builtin `bigint` runs the same series as a
second reference row, checked against the first.

## The program

- **Limbs.** A magnitude is base-10^9 limbs in 64-bit signed integers, least
  significant first. Two limbs multiply to less than 10^18, so no lane needs a
  128-bit product, and the decimal digits fall straight out of the limbs.
- **Multiplication** is schoolbook below 32 limbs and Karatsuba above.
- **The series** is binary splitting over `P`, `Q` and `T`. Only `T` can be
  negative, so only it carries a sign.
- **The final step divides by nothing.** `pi = 426880 sqrt(10005) Q / T` is
  evaluated in fixed point. `1/sqrt(10005)` and `1/T` come from Newton
  iterations that double their precision each step, so the whole program needs
  only multiplication. Three guard limbs are carried and dropped.

The BUCHAR lane is about 450 lines, most of them the bignum, and is not
reproduced here.

## How it is checked

The reference's leading digits are compared with a constant written out
independently of every program, and every lane's complete digit string must
then equal the reference's. Formatting the digits is outside the timed
bracket. The pure-Python lane stops at 10 000 digits.

## Results

| digits | BUCHAR | C++ | Python | Python int (reference) | BUCHAR bigint (reference) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 000 | 220 µs (0.94x) | 233 µs | 8.36 ms (36x) | 92.2 µs | 90.1 µs |
| 10 000 | 7.68 ms (1.00x) | 7.70 ms | 387 ms (50x) | 4.16 ms | 3.40 ms |
| 100 000 | 328 ms (1.1x) | 301 ms | skipped | 161 ms | 141 ms |

Smallest of 10 trials. The ratio in brackets is to C++. Python int and BUCHAR bigint are the reference rows: tuned libraries, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each digit count, on a logarithmic axis. Python's int and BUCHAR's bigint, the two reference rows, are drawn apart: each is a tuned C library, not a lane.](../../../../../benchmarks/cross_language/chudnovsky/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each digit count, on a logarithmic axis. Python's int and BUCHAR's bigint, the two reference rows, are drawn apart: each is a tuned C library, not a lane.

![Seconds against the number of digits, both axes logarithmic.](../../../../../benchmarks/cross_language/chudnovsky/content/seconds.svg)

*Figure 2.* Seconds against the number of digits, both axes logarithmic.

Python's `int` and BUCHAR's builtin `bigint` are both faster than the compiled
lanes, which is what a reference row is for: each is a tuned C library, and
the lanes are the same straightforward bignum in three languages. The
pure-Python lane runs that bignum in the interpreter.

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | ultra5-238v: Intel(R) Core(TM) Ultra 5 238V |
| Operating system | Windows-11-10.0.26300-SP0 |
| Recorded | 2026-12-12, at commit `d1755bcc` |
| BUCHAR | 0.1.205 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-stable-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.15.0 |
| Trials | the smallest of 10, each timed inside the program |
| Sizes | digits = 1 000, 10 000, 100 000 |

## What this does not measure

- **A tuned bignum.** No lane uses FFT or Toom-Cook multiplication, and none
  should be compared with GMP figures published elsewhere.
- **Anything multi-threaded.** Every lane is sequential.
- **Memory.** Time only.
