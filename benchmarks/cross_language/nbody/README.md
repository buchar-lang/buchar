<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# N-body - one program, three languages, records in an array

The Computer Language Benchmarks Game's n-body, written as the same program in
BUCHAR, C++ and Python. The question: how fast BUCHAR runs a tight loop of
floating-point arithmetic over the fields of records held in an array - no
allocation, no collection growth, nothing but loads, stores and `sqrt`.

```powershell
python benchmarks/cross_language/nbody/run.py --build dev
python benchmarks/cross_language/nbody/run.py --build dev --steps 1000,1000000
python benchmarks/cross_language/nbody/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md). This one
departs from them in one place, the oracle, below.

## The program

`nbody.py` is the readable statement of it; the other lanes follow it line for
line.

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
| `nbody.bu` | a `record` of seven `float` fields | `array[body, 5]`, passed by `ref` and updated as `bodies[i].vx -= ...` |
| `nbody.cpp` | a `struct` of seven `double`s | `body bodies[5]` |
| `nbody.py` | an object | a list |

Seven scalar fields rather than two three-element arrays, because a static
array inside a record lowers through two different layouts, which would be a
second question.

## How it is checked - no reference row

No library has a tuned n-body, and NumPy over five bodies would be slower than
the loop it replaced, so there is no reference row. The C++ lane is the oracle
instead (`DG-BENCHMARK-3-A`): it runs first at every size, and the driver stops
unless its energies, rounded to nine places, equal the published ones -
`-0.169075164` before any step, `-0.169087605` after 1000 steps and
`-0.169059907` after 50 000 000. Every other lane must then agree with C++ to a
relative 1e-12. C++ stays a ranked lane.

Every program prints each energy as `int(energy * 10^12)`, because BUCHAR
prints a `float` with six significant digits. Every lane performs the same
operations - C++ is built with `-ffp-contract=off` to keep them so - and the
three agree exactly at every size each runs. The pure-Python lane stops at
`--python-max-steps` (1 000 000).

## First results

Dev tree at `77e22838`, one Windows 10 machine, smallest of three trials, every
lane agreeing with C++ and C++ with the published energies:

| steps | BUCHAR | C++ | Python lane |
| ---: | ---: | ---: | ---: |
| 1000 | 78 us (1.22x) | 64 us | 7.3 ms (114x) |
| 1 000 000 | 82 ms (1.23x) | 66 ms | 8.74 s (132x) |
| 50 000 000 | 4.53 s (1.28x) | 3.55 s | skipped |

The ratio is to C++.

## Records cost nothing

`advance`'s optimised IR holds no copy of a record, no ARC call, no bounds
check and no call but `sqrt`: `bodies[i].vx -= ...` updates the record in
place, a record of seven `float`s carries no reference count, and the indices
of a five-element static array are proven in range. Each field is loaded once
per pair - LLVM separates the fields of two bodies by their offsets within the
56-byte record - which is all the C++ lane gets from its type-based alias
information.

## What the gap is made of

Vectorization, and nothing else. Clang packs `(x, y)` and `(vx, vy)` into
two-wide vector operations with its SLP vectorizer; before `BUCLE/OPT-2`,
BUCLE's middle end ran without a target and without the SLP vectorizer, so
BUCHAR's loop was scalar. At 5 000 000 steps, smallest of five:

| Variant | seconds |
| --- | ---: |
| C++, plain | 0.34 |
| C++, `-fno-slp-vectorize` | 0.41-0.43 |
| BUCHAR, `-O 2` | 0.41 |
| BUCHAR, `-O 2 --lto` | 0.33-0.35 |

C++ without SLP runs at BUCHAR's speed, and BUCHAR built with `--lto` - whose
link-time half LLD runs with a target and with SLP - runs at C++'s, with
identical energies. `BUCLE/OPT-2` gave the `-O 2` middle end the target and
the SLP vectorizer (DG-OPT-2-A), and the gap closed. Dev tree with `OPT-2`, the
same machine, smallest of five:

| steps | BUCHAR | C++ |
| ---: | ---: | ---: |
| 1 000 000 | 49 ms (0.98x) | 50 ms |
| 5 000 000 | 0.253 s (1.01x) | 0.250 s |

The *First results* table predates it.

## Layout

| File | What it is |
| --- | --- |
| `nbody.py` | the program, and the pure-Python lane |
| `nbody.bu` | the BUCHAR lane |
| `nbody.cpp` | the C++ lane, and the oracle |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned n-body.** The published fast programs vectorize the pair loop by
  hand; no lane here does.
- **Large systems.** Five bodies fit in a few cache lines; nothing here touches
  memory bandwidth.
- **Memory.** Time only.
