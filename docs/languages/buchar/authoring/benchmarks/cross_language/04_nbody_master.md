<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/nbody.md","benchmark":"benchmarks/cross_language/nbody"} -->
# N-body - records in an array

The Computer Language Benchmarks Game's n-body, written as the same program in
BUCHAR, C++ and Python. The question: how fast BUCHAR runs a tight loop of
floating-point arithmetic over the fields of records held in an array - no
allocation, no collection growth, nothing but loads, stores and `sqrt`.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md). This one departs
from them in one place: it has no reference row, and C++ is its oracle.

## The program

- **The system** is the Sun and the four Jovian planets, in astronomical units,
  years and solar masses times `4 pi^2`. A body is seven floats - position,
  velocity, mass. Before the first step the Sun's velocity is set so the total
  momentum is zero.
- **A step**, with `dt = 0.01`, visits each of the ten pairs once, updates both
  bodies' velocities from their separation, and then moves every body. The
  operands are in one order in every lane.
- **The answer** is the system's energy before the first step and after the
  last. A trial is the setup and every step.

| Lane | A body | The system |
| --- | --- | --- |
| BUCHAR | a `record` of seven `float` fields | `array[body, 5]`, passed by `ref` and updated as `bodies[i].vx -= ...` |
| C++ | a `struct` of seven `double`s | `body bodies[5]` |
| Python | an object | a list |

## How it is checked - no reference row

No library has a tuned n-body, and NumPy over five bodies would be slower than
the loop it replaced, so there is no reference row. The C++ lane is the oracle
instead: it runs first at every size, and the run stops unless its energies,
rounded to nine places, equal the published ones - `-0.169075164` before any
step, `-0.169087605` after 1000 steps and `-0.169059907` after 50 000 000.
Every other lane must then agree with C++ to a relative 1e-12. C++ stays a
ranked lane.

Every program prints each energy as `int(energy * 10^12)`, because BUCHAR
prints a `float` with six significant digits. Every lane performs the same
operations and the three agree exactly at every size each runs. The
pure-Python lane stops at 1 000 000 steps.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each step count, on a logarithmic axis. BUCHAR's bar is close to the line at 1x; pure Python's is over a hundred times longer."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against the number of steps, both axes logarithmic. The BUCHAR and C++ lines lie on each other."} -->

## Records cost nothing

A record of seven `float` fields carries no reference count, the indices of a
five-element static array are proven in range, and `bodies[i].vx -= ...`
updates the record where it is. The loop that advances the system holds no
copy of a record and no call but `sqrt`, and both compilers run the same SLP
vectorizer over it, which packs the `x` and `y` components into one vector
operation.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned n-body.** The published fast programs vectorize the pair loop by
  hand; no lane here does.
- **Large systems.** Five bodies fit in a few cache lines; nothing here touches
  memory bandwidth.
- **Memory.** Time only.
