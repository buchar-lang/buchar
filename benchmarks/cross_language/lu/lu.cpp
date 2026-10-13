// =============================================
// File: benchmarks\cross_language\lu\lu.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// lu.cpp - LU factorisation without pivoting, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. lu.bu, lu.py and this file are the same
// right-looking elimination, loop for loop; lu.py's docstring describes the
// matrix, the factorisation and the checksum. A matrix is a flat
// std::vector<double> in row-major order, indexed i * n + j; a trial copies
// it by assignment and factors the copy in place through a reference. No
// intrinsic, no blocking, no restrict, and the driver builds this file with
// -ffp-contract=off because BUCHAR never fuses a multiply and an add.
//
// Usage: lu <n> <trials>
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

matrix dominant(std::int64_t n) {
  matrix m = fill(n, 2);
  for (std::int64_t i = 0; i < n; ++i) {
    double row = 0.0;
    for (std::int64_t j = 0; j < n; ++j)
      row += std::fabs(m[i * n + j]);
    m[i * n + i] = row + 1.0;
  }
  return m;
}

void factor_inplace(matrix &a, std::int64_t n) {
  for (std::int64_t k = 0; k < n; ++k)
    for (std::int64_t i = k + 1; i < n; ++i) {
      a[i * n + k] = a[i * n + k] / a[k * n + k];
      const double l = a[i * n + k];
      for (std::int64_t j = k + 1; j < n; ++j)
        a[i * n + j] = a[i * n + j] - l * a[k * n + j];
    }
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
    std::fprintf(stderr, "usage: lu <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  const matrix a = dominant(n);
  double best = HUGE_VAL;
  matrix factors;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    factors = a;
    factor_inplace(factors, n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  std::printf("%lld\n", static_cast<long long>(checksum(factors, n) * 1.0e6));
  return 0;
}
