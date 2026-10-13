// =============================================
// File: benchmarks\cross_language\matmul\matmul.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// matmul.cpp - the dense matrix product C = A B as a loop, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. matmul.bu, matmul.py and this file are the
// same triple loop in i-k-j order, loop for loop; matmul.py's docstring
// describes the matrices, the product and the checksum. A matrix is a flat
// std::vector<double> in row-major order, indexed i * n + j, and C is
// allocated, zeroed, in the call. No intrinsic, no blocking, no restrict: the
// figure is meant to measure what the compiler makes of the loop as written,
// and the driver builds this file with -ffp-contract=off because BUCHAR never
// fuses a multiply and an add.
//
// Usage: matmul <n> <trials>
// Prints `seconds <smallest trial>`, then the checksum.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

namespace {

using matrix = std::vector<double>;

matrix fill(std::int64_t n, std::int64_t seed) {
  matrix m(n * n);
  for (std::int64_t i = 0; i < n; ++i)
    for (std::int64_t j = 0; j < n; ++j)
      m[i * n + j] = double((7 * i + 3 * j + seed) % 10 + 1);
  return m;
}

matrix multiply(const matrix &a, const matrix &b, std::int64_t n) {
  matrix c(n * n, 0.0);
  for (std::int64_t i = 0; i < n; ++i)
    for (std::int64_t p = 0; p < n; ++p) {
      const double aip = a[i * n + p];
      for (std::int64_t j = 0; j < n; ++j)
        c[i * n + j] += aip * b[p * n + j];
    }
  return c;
}

double checksum(const matrix &m, std::int64_t n) {
  double total = 0.0;
  for (std::int64_t i = 0; i < n; ++i)
    for (std::int64_t j = 0; j < n; ++j)
      total += m[i * n + j] * double((i + 2 * j) % 5 + 1);
  return total;
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: matmul <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  const matrix a = fill(n, 1);
  const matrix b = fill(n, 4);
  double best = HUGE_VAL;
  matrix c;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    c = multiply(a, b, n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  std::printf("%lld\n", static_cast<long long>(checksum(c, n)));
  return 0;
}
