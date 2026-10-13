#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""A bytecode interpreter summing the primes below n - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. interpreter.bu, interpreter.cpp and this file
are the same interpreter running the same bytecode, loop for loop, so the
figure measures how each language executes a dispatch over an enumeration.

THE MACHINE. A stack machine of eleven opcodes, an enumeration in every lane:

    PUSH a    push the constant a           ADD, SUB, MUL, MOD
    LOAD a    push variable a                   pop y, pop x, push x op y
    STORE a   pop into variable a           LT  pop y, pop x, push 1 if x < y else 0
    JMP a     continue at instruction a     JZ a  pop x; continue at a if x == 0
    HALT      stop; the answer is variable 1

A program is two parallel arrays, the opcodes and their operands, assembled by
the program itself; an opcode with no operand has 0. The stack holds 16 values
and there are 8 variables, both arrays of integers. The interpreter fetches an
opcode and its operand, advances the program counter, and dispatches on the
opcode with the language's own construct - `match` here and in BUCHAR, `switch`
in C++.

THE BYTECODE sums the primes below n, held in variable 0, by trial division:

     0  sum = 0                      PUSH 0, STORE 1
     2  p = 2                        PUSH 2, STORE 2
     4  outer: if n - p == 0 -> 36   LOAD 0, LOAD 2, SUB, JZ 36
     8  d = 2                        PUSH 2, STORE 3
    10  inner: if not d*d < p+1 -> 27
                                     LOAD 3, LOAD 3, MUL, LOAD 2, PUSH 1, ADD,
                                     LT, JZ 27
    18  if p % d == 0 -> 31          LOAD 2, LOAD 3, MOD, JZ 31
    22  d = d + 1; -> 10             LOAD 3, PUSH 1, ADD, STORE 3, JMP 10
    27  prime: sum = sum + p         LOAD 1, LOAD 2, ADD, STORE 1
    31  next: p = p + 1; -> 4        LOAD 2, PUSH 1, ADD, STORE 2, JMP 4
    36  done                         HALT

It needs n >= 2. Every arithmetic result is below 2^63 for the sizes run here.

THE ANSWER is the sum, an integer, compared exactly.

Usage: interpreter.py <n> <trials>
Prints `seconds <smallest trial>` and then the sum.
"""

import enum
import math
import sys
import time


class Op(enum.Enum):
    PUSH = enum.auto()
    LOAD = enum.auto()
    STORE = enum.auto()
    ADD = enum.auto()
    SUB = enum.auto()
    MUL = enum.auto()
    MOD = enum.auto()
    LT = enum.auto()
    JMP = enum.auto()
    JZ = enum.auto()
    HALT = enum.auto()


CODE = [
    Op.PUSH, Op.STORE, Op.PUSH, Op.STORE,
    Op.LOAD, Op.LOAD, Op.SUB, Op.JZ, Op.PUSH, Op.STORE,
    Op.LOAD, Op.LOAD, Op.MUL, Op.LOAD, Op.PUSH, Op.ADD, Op.LT, Op.JZ,
    Op.LOAD, Op.LOAD, Op.MOD, Op.JZ,
    Op.LOAD, Op.PUSH, Op.ADD, Op.STORE, Op.JMP,
    Op.LOAD, Op.LOAD, Op.ADD, Op.STORE,
    Op.LOAD, Op.PUSH, Op.ADD, Op.STORE, Op.JMP,
    Op.HALT,
]
ARG = [
    0, 1, 2, 2,
    0, 2, 0, 36, 2, 3,
    3, 3, 0, 2, 1, 0, 0, 27,
    2, 3, 0, 31,
    3, 1, 0, 3, 10,
    1, 2, 0, 1,
    2, 1, 0, 2, 4,
    0,
]


def execute(code, arg, n):
    stack = [0] * 16
    variables = [0] * 8
    variables[0] = n
    pc = 0
    sp = 0
    while True:
        op = code[pc]
        a = arg[pc]
        pc += 1
        match op:
            case Op.PUSH:
                stack[sp] = a
                sp += 1
            case Op.LOAD:
                stack[sp] = variables[a]
                sp += 1
            case Op.STORE:
                sp -= 1
                variables[a] = stack[sp]
            case Op.ADD:
                sp -= 1
                stack[sp - 1] = stack[sp - 1] + stack[sp]
            case Op.SUB:
                sp -= 1
                stack[sp - 1] = stack[sp - 1] - stack[sp]
            case Op.MUL:
                sp -= 1
                stack[sp - 1] = stack[sp - 1] * stack[sp]
            case Op.MOD:
                sp -= 1
                stack[sp - 1] = stack[sp - 1] % stack[sp]
            case Op.LT:
                sp -= 1
                stack[sp - 1] = int(stack[sp - 1] < stack[sp])
            case Op.JMP:
                pc = a
            case Op.JZ:
                sp -= 1
                if stack[sp] == 0:
                    pc = a
            case Op.HALT:
                return variables[1]


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    total = 0
    for _ in range(trials):
        started = time.perf_counter()
        total = execute(CODE, ARG, n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(total)


if __name__ == "__main__":
    main()
