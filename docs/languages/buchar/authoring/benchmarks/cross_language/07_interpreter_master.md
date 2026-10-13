<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/interpreter.md","benchmark":"benchmarks/cross_language/interpreter"} -->
# Interpreter - dispatch over an enumeration

A small bytecode interpreter, written as the same program in BUCHAR, C++ and
Python. The question: how fast BUCHAR runs branchy code - a `match` over an
`enum` of opcodes, executed over a thousand million times - and whether it
compiles that `match` to a jump table, as C++ compilers do with a `switch`.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md). This one departs
from them in one place: it has no reference row, and C++ is its oracle.

## The program

- **The machine** is a stack machine of eleven opcodes - push a constant, load
  and store a variable, add, subtract, multiply, remainder, less-than, jump,
  jump if zero, and halt - with a stack of 16 integers and 8 variables. The
  opcodes are an enumeration in every lane.
- **The bytecode** is 37 instructions that sum the primes below `n` by trial
  division. It is two parallel arrays, the opcodes and their operands, which
  each program assembles itself.
- **The interpreter** fetches an opcode and its operand, advances the program
  counter, and dispatches on the opcode with the language's own construct. A
  trial interprets the whole program; at `n = 1 000 000` that is over a
  thousand million instructions.

| Lane | The opcodes | The dispatch |
| --- | --- | --- |
| BUCHAR | `type opcode = enum[...]`, held in `dynarray[opcode, 1]` | `match` over every enumerator, no `else` |
| C++ | `enum class Op`, held in `std::vector<Op>` | `switch` over every enumerator, no `default` |
| Python | an `enum.Enum`, held in a list | `match` statement |

BUCHAR has no conversion from an integer to an enumeration, so its bytecode is
an array of enumerators rather than of integers; the other lanes hold theirs
the same way.

## How it is checked - no reference row

No library interprets this bytecode, so there is no reference row. The C++ lane
is the oracle: it runs first at every size, and the run stops unless its sum is
the published sum of the primes below `n` - 5 736 396 below 10 000,
454 396 537 below 100 000 and 37 550 402 023 below 1 000 000. Every other lane
must print the same sum exactly. C++ stays a ranked lane. The pure-Python lane
stops at `n = 100 000`.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each n, on a logarithmic axis. BUCHAR takes about twice C++'s time, pure Python over a hundred times."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against n, both axes logarithmic. Every line rises faster than n, as trial division does."} -->

## The `match` is a jump table

BUCHAR's `match` over every enumerator compiles to the same machine code as
the C++ `switch`: one comparison that the opcode is in range, and one indirect
jump through a table that locates the eleven handlers. Neither is a chain of
comparisons. The dispatch is therefore not where the two lanes differ.

## What the difference is made of

The handlers. Each one indexes the stack and the variables with a value only
known at run time, and two things make BUCHAR's handlers longer than C++'s:

- **BUCHAR checks every index.** An index out of range stops a BUCHAR program
  with a diagnostic, so each access to the stack and the variables carries a
  comparison; C++ indexes a `std::vector` without one. This is the language's
  guarantee, and C++ with its standard library's bounds checks turned on runs
  close to BUCHAR without the defect below.
- **A known defect costs the rest.** Declaring the fetched opcode with its
  type's name, `let op: opcode = code[pc];`, stops the current compiler from
  treating the arrays' shapes as fixed for the duration of the loop. Every
  access then multiplies its index by a stride read at run time and checks it
  against both ends of the range, where it would otherwise shift by a constant
  and make one comparison. Writing `let op := code[pc];` avoids it. The lane keeps the annotated form, as a BUCHAR programmer writes
  it, so that the figure shows the defect until it is fixed.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned interpreter.** Fast interpreters dispatch with threaded code or
  computed jumps, cache the top of the stack in a register, or compile the
  bytecode; no lane here does any of these.
- **Python at its best.** The Python lane interprets in Python, which is an
  interpreter itself, so its time compounds two levels of interpretation.
- **Memory.** Time only.
