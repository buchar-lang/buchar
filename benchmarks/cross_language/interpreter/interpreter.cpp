// =============================================
// File: benchmarks\cross_language\interpreter\interpreter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// interpreter.cpp - a bytecode interpreter summing the primes below n, the C++
// lane, and the oracle.
//
// ONE PROGRAM, SEVERAL LANGUAGES. interpreter.bu, interpreter.py and this file
// are the same interpreter running the same bytecode, loop for loop;
// interpreter.py's docstring describes the machine and lists the bytecode. The
// opcodes are an `enum class` and the dispatch is a `switch` over every
// enumerator, with no `default`. The stack and the variables are
// std::vector<std::int64_t>, indexed without a check, as C++ indexes them. No
// computed goto, no threaded code: the figure is meant to measure what the
// language's own dispatch compiles to.
//
// Usage: interpreter <n> <trials>
// Prints `seconds <smallest trial>`, then the sum.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

namespace {

enum class Op { Push, Load, Store, Add, Sub, Mul, Mod, Lt, Jmp, Jz, Halt };

const std::vector<Op> CODE = {
    Op::Push, Op::Store, Op::Push, Op::Store,
    Op::Load, Op::Load, Op::Sub, Op::Jz, Op::Push, Op::Store,
    Op::Load, Op::Load, Op::Mul, Op::Load, Op::Push, Op::Add, Op::Lt, Op::Jz,
    Op::Load, Op::Load, Op::Mod, Op::Jz,
    Op::Load, Op::Push, Op::Add, Op::Store, Op::Jmp,
    Op::Load, Op::Load, Op::Add, Op::Store,
    Op::Load, Op::Push, Op::Add, Op::Store, Op::Jmp,
    Op::Halt,
};
const std::vector<std::int64_t> ARG = {
    0, 1, 2, 2,
    0, 2, 0, 36, 2, 3,
    3, 3, 0, 2, 1, 0, 0, 27,
    2, 3, 0, 31,
    3, 1, 0, 3, 10,
    1, 2, 0, 1,
    2, 1, 0, 2, 4,
    0,
};

std::int64_t execute(const std::vector<Op> &code,
                     const std::vector<std::int64_t> &arg, std::int64_t n) {
  std::vector<std::int64_t> stack(16, 0);
  std::vector<std::int64_t> variables(8, 0);
  variables[0] = n;
  std::int64_t pc = 0;
  std::int64_t sp = 0;
  for (;;) {
    const Op op = code[pc];
    const std::int64_t a = arg[pc];
    pc += 1;
    switch (op) {
    case Op::Push:
      stack[sp] = a;
      sp += 1;
      break;
    case Op::Load:
      stack[sp] = variables[a];
      sp += 1;
      break;
    case Op::Store:
      sp -= 1;
      variables[a] = stack[sp];
      break;
    case Op::Add:
      sp -= 1;
      stack[sp - 1] = stack[sp - 1] + stack[sp];
      break;
    case Op::Sub:
      sp -= 1;
      stack[sp - 1] = stack[sp - 1] - stack[sp];
      break;
    case Op::Mul:
      sp -= 1;
      stack[sp - 1] = stack[sp - 1] * stack[sp];
      break;
    case Op::Mod:
      sp -= 1;
      stack[sp - 1] = stack[sp - 1] % stack[sp];
      break;
    case Op::Lt:
      sp -= 1;
      stack[sp - 1] = std::int64_t(stack[sp - 1] < stack[sp]);
      break;
    case Op::Jmp:
      pc = a;
      break;
    case Op::Jz:
      sp -= 1;
      if (stack[sp] == 0)
        pc = a;
      break;
    case Op::Halt:
      return variables[1];
    }
  }
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: interpreter <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  std::int64_t total = 0;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    total = execute(CODE, ARG, n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  std::printf("%lld\n", static_cast<long long>(total));
  return 0;
}
