<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Chudnovsky pi - one program, three languages

Pi to 100 000 decimal digits by the Chudnovsky series with binary splitting,
written as the same program in BUCHAR, C++ and Python. The question is how fast
BUCHAR executes a program that C++ also executes, not how fast it can compute
pi.

```powershell
python benchmarks/cross_language/chudnovsky/run.py --build dev
python benchmarks/cross_language/chudnovsky/run.py --build dev --digits 1000,10000
python benchmarks/cross_language/chudnovsky/run.py --build dev --json r.json
```

## Why every lane carries its own bignum

Published Chudnovsky benchmarks for C, Rust and Go call GMP, so what they time
is GMP: hand-tuned assembly with FFT multiplication, the same library under
every language. BUCHAR's arbitrary-precision integer is its own runtime, not
GMP, so taking part in that comparison would set one bignum library against
another and say nothing about BUCHAR's code generation.

So every lane runs **the same algorithm over the same hand-written bignum**,
function for function and loop for loop, and the figure measures code
generation. Python's built-in `int` - a C library with Karatsuba multiplication
- runs beside them as a **reference row**: it shows where a tuned bignum sits,
it is the source of truth for the digits, and it is never ranked with the
lanes. BUCHAR's builtin `bigint` runs the same series as a second reference
row, checked against the first.

## The program

`pi.py` is the readable statement of it; `pi.cpp` and `pi.bu` follow it line for
line.

- **Limbs.** A magnitude is base-10^9 limbs in 64-bit signed integers, least
  significant first. Two limbs multiply to less than 10^18, so no lane needs a
  128-bit product or a shift - BUCHAR has neither - and the decimal digits fall
  straight out of the limbs.
- **Multiplication** is schoolbook below 32 limbs and Karatsuba above.
- **The series** is binary splitting over `P`, `Q`, `T`. Only `T` can be
  negative, so only it carries a sign.
- **The final step divides by nothing.** `pi = 426880 sqrt(10005) Q / T` is
  evaluated in fixed point, a value held as `x * 10^(9 W)` for `W` fractional
  limbs. `1/sqrt(10005)` and `1/T` come from Newton iterations that double their
  precision each step, so the whole program needs only multiplication. Three
  guard limbs are carried and dropped.

Two places in `pi.bu` differ in form, never in work. `split` and `signed_add`
return through `ref` parameters where `pi.py` returns a tuple, because a
`dynarray` inside a returned tuple is not yet reliable in an executable
(`BUCHAR/1-47`) and a function cannot unpack its own recursive tuple result
(`BUCHAR/1-48`). And `e` and `pi` are reserved constants in BUCHAR, so the
variables are `top` and `scaled` in every lane.

## How it is measured

- **The clock is inside each program**: `now()`, `std::chrono::steady_clock`,
  `time.perf_counter`. Each program repeats the whole computation `--trials`
  times and prints the smallest bracket. The minimum, because every error on a
  clock adds. Formatting the digits is outside the bracket.
- **Process wall time is recorded beside it**, as `seconds_process`. It is not
  the measurement; it shows what start-up and output add.
- **The two compiled lanes share one LLVM.** C++ is built by the compiler that
  built the selected BUCHAR tree, read from its `CMakeCache.txt`, at `-O2`,
  `-static`, and `-march=x86-64-v3` - the baseline BUCHAR targets by default -
  with `-ffp-contract=off`, which every cross-language benchmark shares since
  `BUCHAR/BENCHMARK-2` and which changes nothing here. BUCHAR is built at
  `-O 2`. These steps are the shared driver's, `../driver.py`; the directory's
  [README](../README.md) states them for every benchmark.
- **Nothing is accepted unchecked.** The reference's leading digits are compared
  with a constant, and every lane's complete digit string with the reference's.
  A lane that disagrees is reported `WRONG`, and the run fails.
- **The pure-Python lane stops at `--python-max-digits`** (10 000), because it
  is two orders of magnitude slower. A size it skips is printed as `SKIPPED`.

Everything built or written goes under `local/tmp/benchmarks/chudnovsky/`.

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/chudnovsky.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

## What the gap is made of

A 4000 x 4000-limb schoolbook multiply written as a bare loop runs at the same
speed in BUCHAR and C++ (29.3 ms against 29.0 ms), so the LLVM backend is not
the difference. The program around that loop is.

A sampling profile of both lanes at 100 000 digits - the same profiler on both,
reading the instruction pointer and walking the stack about every half
millisecond - splits BUCHAR's 2.7 s excess over C++ into four parts, each a
defect recorded in `docs/todo.md`:

| Share of the excess | Where | Defect |
| ---: | --- | --- |
| ~1.5 s | two `idivq` in the schoolbook inner loop, 85% of its samples | `BUCHAR/6-2` - a top-level `let` of a literal is a writable global, so `t % BASE` and `t // BASE` are hardware divisions, and two of them because every element store forces `BASE` to be reloaded |
| ~0.5 s | the heap allocator: a trimmed result costs seven allocations against one | `BUCHAR/6-4` - creation allocates header, shape and data separately, and `resize` three scratch arrays and a new buffer |
| ~0.45 s | `buchar_dynarray_resize_nd` and the `memmove` under it | `BUCHAR/6-4` - `resize` always reallocates and copies element by element, even when nothing changes |
| ~0.25 s | the short loops: `subtract`, `add`, `part`, `add_into`, each 7-8x slower than C++ | `BUCHAR/6-3` - each element access reloads the array header and keeps its bounds check, which also stops `subtract`'s borrow becoming a `cmov` |

Two of them were confirmed by removing them from a copy of `pi.bu`: skipping a
no-op `resize` takes 3.09 s to 2.55 s, and writing `BASE` as a literal then
takes it to 1.13 s, with the schoolbook loop at C++'s speed (0.24 s against
0.23 s). What is left of the 2.5x after that is the allocator and the short
loops.

Profiling a BUCHAR executable also exposed `BUCLE/UNWIND-1`: most BUCHAR
functions carry no Windows unwind table, so a profiler or debugger cannot walk
the stack through them. Self time is unaffected; callers above a BUCHAR
function are lost.

### Profiling a lane yourself

The profile above came from `src/scripts/windows/profiling/sample_profile.py`.
Run the driver once so the executables exist, then:

```powershell
python src/scripts/windows/profiling/sample_profile.py --build dev -- `
  local/tmp/benchmarks/chudnovsky/buchar/pi.exe 100000 1
python src/scripts/windows/profiling/sample_profile.py --build dev `
  --annotate schoolbook -- local/tmp/benchmarks/chudnovsky/buchar/pi.exe 100000 1
```

The second form prints `schoolbook`'s disassembly with each instruction's share,
which is how the two divisions were found. Profiling the C++ lane the same way
gives the comparison.

The benchmark keeps writing `BASE` and calling `resize` the way a programmer
would, and does not route around any of them. It exists to make them visible.
The analysis above was made at `a083665a`, when BUCHAR ran at 7.1x C++; all
three defects have since landed, and the recorded results are the current
figure.

## Layout

| File | What it is |
| --- | --- |
| `pi.py` | the program, and the pure-Python lane |
| `pi.cpp` | the C++ lane |
| `pi.bu` | the BUCHAR lane |
| `pi_reference.py` | the reference row: the same series over Python's `int` |
| `pi_bigint.bu` | the second reference row: the same series over BUCHAR's `bigint` |
| `run.py` | builds, runs, checks digits, tabulates, on `../driver.py` |

Every program takes `<digits> <trials>` and prints `seconds <smallest trial>`,
then the digits of `floor(pi * 10^digits)`. Lines are joined by the driver, so
one executable serves the whole sweep.

## What this does not measure

- **A tuned bignum.** No lane uses FFT or Toom-Cook multiplication, and none
  should be compared with GMP figures published elsewhere.
- **Anything multi-threaded.** All three lanes are sequential.
- **Memory.** Time only.
