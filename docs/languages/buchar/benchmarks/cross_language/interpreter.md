<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

| n | BUCHAR | C++ | Python |
| ---: | ---: | ---: | ---: |
| 10 000 | 2.75 ms (1.0x) | 2.71 ms | 427 ms (158x) |
| 100 000 | 62.1 ms (1.0x) | 59.3 ms | 10.3 s (173x) |
| 1 000 000 | 1.57 s (1.1x) | 1.45 s | skipped |

Smallest of 3 trials. The ratio in brackets is to C++. C++ is the oracle every other lane is checked against.

![Each lane's time relative to C++ at each n, on a logarithmic axis. BUCHAR takes within a tenth of C++'s time, pure Python over a hundred times.](../../../../../benchmarks/cross_language/interpreter/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each n, on a logarithmic axis. BUCHAR takes within a tenth of C++'s time, pure Python over a hundred times.

![Seconds against n, both axes logarithmic. Every line rises faster than n, as trial division does.](../../../../../benchmarks/cross_language/interpreter/content/seconds.svg)

*Figure 2.* Seconds against n, both axes logarithmic. Every line rises faster than n, as trial division does.

## The `match` is a jump table

BUCHAR's `match` over every enumerator compiles to the same machine code as
the C++ `switch`: one comparison that the opcode is in range, and one indirect
jump through a table that locates the eleven handlers. Neither is a chain of
comparisons. The dispatch is therefore not where the two lanes differ.

## What the difference is made of

The handlers. Each one indexes the stack and the variables with a value only
known at run time, and BUCHAR checks every such index: an index out of range
stops a BUCHAR program with a diagnostic, so each access to the stack and the
variables carries one comparison against the array's fixed length, where C++
indexes a `std::vector` without one. This is the language's guarantee, and it
is the whole of the difference: C++ with its standard library's bounds checks
turned on runs within a few percent of BUCHAR.

The lane declares the fetched opcode with its type's name,
`let op: opcode = code[pc];`, as a BUCHAR programmer writes it. The compiler
treats the arrays' shapes as fixed for the duration of the loop, so every
access shifts its index by a constant; `let op := code[pc];` compiles to the
same loop.

## The BUCHAR lane

```buchar
# interpreter.bu - a bytecode interpreter summing the primes below n, the BUCHAR
# lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. interpreter.cpp, interpreter.py and this file
# are the same interpreter running the same bytecode, loop for loop;
# interpreter.py's docstring describes the machine and lists the bytecode. The
# opcodes are an `enum` and the dispatch is a `match` over every enumerator,
# with no `else`. BUCHAR has no conversion from `int` to an enumeration, so the
# program assembles its bytecode as an array of enumerators beside an array of
# integer operands, as the other lanes do.
#
# Usage: interpreter.exe <n> <trials>
# Prints `seconds <smallest trial>`, then the sum.

type opcode = enum[op_push, op_load, op_store, op_add, op_sub, op_mul, op_mod,
                   op_lt, op_jmp, op_jz, op_halt];

def execute(code: dynarray[opcode, 1], arg: dynarray[int, 1], n: int) -> int:
    var stack: dynarray[int, 16];
    var variables: dynarray[int, 8];
    variables[0] = n;
    var pc: int = 0;
    var sp: int = 0;
    while true:
        let op: opcode = code[pc];
        let a: int = arg[pc];
        pc += 1;
        match op:
            case op_push:
                stack[sp] = a;
                sp += 1;
            case op_load:
                stack[sp] = variables[a];
                sp += 1;
            case op_store:
                sp -= 1;
                variables[a] = stack[sp];
            case op_add:
                sp -= 1;
                stack[sp - 1] = stack[sp - 1] + stack[sp];
            case op_sub:
                sp -= 1;
                stack[sp - 1] = stack[sp - 1] - stack[sp];
            case op_mul:
                sp -= 1;
                stack[sp - 1] = stack[sp - 1] * stack[sp];
            case op_mod:
                sp -= 1;
                stack[sp - 1] = stack[sp - 1] % stack[sp];
            case op_lt:
                sp -= 1;
                stack[sp - 1] = int(stack[sp - 1] < stack[sp]);
            case op_jmp:
                pc = a;
            case op_jz:
                sp -= 1;
                if stack[sp] == 0:
                    pc = a;
                ::
            case op_halt:
                return variables[1];
        ::
    ::
    # Never reached: op_halt returns. The check that every path returns does
    # not know that `while true` with no `break` never ends, and refuses the
    # function without this line.
    return variables[1];
::

var code: dynarray[opcode, 37] = [
    op_push, op_store, op_push, op_store,
    op_load, op_load, op_sub, op_jz, op_push, op_store,
    op_load, op_load, op_mul, op_load, op_push, op_add, op_lt, op_jz,
    op_load, op_load, op_mod, op_jz,
    op_load, op_push, op_add, op_store, op_jmp,
    op_load, op_load, op_add, op_store,
    op_load, op_push, op_add, op_store, op_jmp,
    op_halt];
var arg: dynarray[int, 37] = [
    0, 1, 2, 2,
    0, 2, 0, 36, 2, 3,
    3, 3, 0, 2, 1, 0, 0, 27,
    2, 3, 0, 31,
    3, 1, 0, 3, 10,
    1, 2, 0, 1,
    2, 1, 0, 2, 4,
    0];

let n: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var total: int = 0;
for trial in range(trials):
    let started: float = now();
    total = execute(code, arg, n);
    best = min(best, now() - started);
::
print("seconds", best);
print(total);
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i7-10700: Intel(R) Core(TM) i7-10700 CPU @ 2.90GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-13, at commit `7aa0e5a3`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.13.0 |
| Trials | the smallest of 3, each timed inside the program |
| Sizes | n = 10 000, 100 000, 1 000 000 |

## What this does not measure

- **A tuned interpreter.** Fast interpreters dispatch with threaded code or
  computed jumps, cache the top of the stack in a register, or compile the
  bytecode; no lane here does any of these.
- **Python at its best.** The Python lane interprets in Python, which is an
  interpreter itself, so its time compounds two levels of interpretation.
- **Memory.** Time only.
