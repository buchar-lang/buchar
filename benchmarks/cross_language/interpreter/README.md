<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Interpreter - one program, three languages, dispatch over an enumeration

A stack-machine bytecode interpreter, written as the same program in BUCHAR, C++
and Python, running one bytecode program that sums the primes below `n` by
trial division. The question: how fast BUCHAR runs branchy code - a `match`
over an `enum` of opcodes, executed up to 1.16 x 10^9 times - and whether it
lowers that `match` to a jump table as clang lowers a `switch`.

```powershell
python benchmarks/cross_language/interpreter/run.py --build dev
python benchmarks/cross_language/interpreter/run.py --build dev --sizes 10000,100000
python benchmarks/cross_language/interpreter/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md). This one
departs from them in one place, the oracle, below.

## The program

`interpreter.py` is the readable statement of it, with the machine and the
bytecode listed in its docstring; the other lanes follow it line for line.

- **The machine**: eleven opcodes - `PUSH`, `LOAD`, `STORE`, `ADD`, `SUB`,
  `MUL`, `MOD`, `LT`, `JMP`, `JZ`, `HALT` - a stack of 16 integers and 8
  variables. `HALT` returns variable 1.
- **The bytecode**: 37 instructions, two parallel arrays of opcodes and
  operands, assembled by each program; they sum the primes below `n`, held in
  variable 0.
- **The loop**: fetch the opcode and operand, advance the program counter,
  dispatch. A trial is the whole program: 2.1 x 10^6 instructions at
  `n = 10 000`, 4.7 x 10^7 at 100 000 and 1.16 x 10^9 at 1 000 000.

| Lane | Opcodes | Dispatch |
| --- | --- | --- |
| `interpreter.bu` | `enum`, in `dynarray[opcode, ..]` | `match`, every enumerator, no `else` |
| `interpreter.cpp` | `enum class`, in `std::vector<Op>` | `switch`, every enumerator, no `default` |
| `interpreter.py` | `enum.Enum`, in a list | `match` statement |

BUCHAR has no conversion from `int` to an enumeration - `ord`, `pred` and
`succ` are the whole surface - so the bytecode holds enumerators, not integers,
in every lane. The function is `execute`, because `run` is a BUCHAR builtin.
`execute` ends with a `return` after its `while true` loop that is never
reached: BUCHAR's every-path-returns check refuses the function without it.

## How it is checked - no reference row

No library interprets this bytecode, so the rule for a benchmark without a
tuned library applies (`DG-BENCHMARK-5-A`, after `DG-BENCHMARK-3-A`): the C++
lane is the oracle. It runs first at every size and must print the published
sum of the primes below `n` (OEIS A046731) - 5 736 396, 454 396 537 and
37 550 402 023 - and every other lane must print the C++ lane's sum exactly. The
pure-Python lane stops at `--python-max-size` (100 000).

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/interpreter.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

## The `match` is a jump table

The probe's question is answered yes. A `match` with a case for every
enumerator and no `else` is accepted, lowers to a chain of `icmp eq` that LLVM
folds into one `switch i64` over 0-10, and becomes the same machine code as
clang's `switch`: `cmp $0xa; ja` and one `jmpq *` through a table of 32-bit
offsets. A `match` on `int` literals produces the identical `switch`.

## What the gap is made of

The handlers, not the dispatch. The C++ lane and BUCHAR variants,
`n = 1 000 000`, smallest of three, two rounds, on the recording machine
(i7-10700):

| Variant | seconds |
| --- | ---: |
| C++, as written | 1.45-1.51 |
| C++, libc++ hardening (`-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST`) | 1.53-1.62 |
| BUCHAR, as written: `let op: opcode = code[pc];` | 1.52 |
| BUCHAR, `let op := code[pc];` | 1.53-1.58 |

- **Bounds checks.** BUCHAR checks every index into the stack and the
  variables, which C++ does not. C++ with libc++'s bounds checks runs within
  the spread of BUCHAR. This is the language contract, and it is the whole of
  the remaining gap.
- **A fixed defect.** Until `BUCHAR/6-10`, a declaration with a named type
  inside a loop - `let op: opcode` - turned off `6-3`'s header hoisting for
  every `dynarray` in the loop: the type spelling is a `DimNameASTNode`, which
  the hoisting scan did not know. Each access then multiplied by a stride
  loaded from the header and checked both ends of the range, where a hoisted
  one shifts by 3 and makes one unsigned comparison against the constant 16.
  The lane as written took 2.02-2.03 s on the same machine; the annotated and
  inferred forms now compile to the same loop. The measurements of the
  defect's cost and reach are in
  `docs/references/development/logs/buchar-6-10.spec.md`.

## What interpreting costs

The specification's reference row would have shown it; `DG-BENCHMARK-5-A`
leaves it here instead. The same trial division written directly, without the
bytecode, smallest of three on an i5-8350U:

| | interpreted | direct | ratio |
| --- | ---: | ---: | ---: |
| C++, `n = 100 000` | 0.105 s | 0.0082 s | 13x |
| C++, `n = 1 000 000` | 2.3-2.5 s | 0.223 s | 11x |
| Python, `n = 100 000` | 16.3 s | 0.357 s | 46x |

The direct C++ program needs its input and result pinned with empty `asm`
barriers, or clang moves the whole computation out of the timed bracket and
reports 0 seconds. Neither direct program is kept; they are a few lines each.

## Layout

| File | What it is |
| --- | --- |
| `interpreter.py` | the program, and the pure-Python lane |
| `interpreter.bu` | the BUCHAR lane |
| `interpreter.cpp` | the C++ lane, and the oracle |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned interpreter.** Threaded code, computed `goto`, a cached top of
  stack or a compiler to native code would all be faster; no lane uses one.
- **Python at its best.** The Python lane is an interpreter running inside an
  interpreter.
- **Memory.** Time only.
