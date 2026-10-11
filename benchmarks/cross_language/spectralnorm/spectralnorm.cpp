// =============================================
// File: benchmarks\cross_language\spectralnorm\spectralnorm.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// spectralnorm.cpp - the spectral norm by power iteration, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. spectralnorm.bu, spectralnorm.py and this
// file are the same algorithm, loop for loop; spectralnorm.py's docstring
// describes it. A vector is a std::vector<double>, and eval_a is an ordinary
// function the compiler may inline. No intrinsic, no restrict, no OpenMP: the
// figure is meant to measure code generation, and the driver builds this file
// with -ffp-contract=off because BUCHAR never fuses a multiply and an add.
//
// Usage: spectralnorm <n> <trials>
// Prints `seconds <smallest trial>`, then the answer as int(x * 10^15).

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

namespace {

using vec = std::vector<double>;

const std::int64_t STEPS = 10;

double eval_a(std::int64_t i, std::int64_t j) {
  return 1.0 / double(((i + j) * (i + j + 1) >> 1) + i + 1);
}

void multiply_av(const vec &u, vec &v) {
  const std::int64_t n = std::int64_t(u.size());
  for (std::int64_t i = 0; i < n; ++i) {
    double s = 0.0;
    for (std::int64_t j = 0; j < n; ++j)
      s += eval_a(i, j) * u[j];
    v[i] = s;
  }
}

void multiply_atv(const vec &u, vec &v) {
  const std::int64_t n = std::int64_t(u.size());
  for (std::int64_t i = 0; i < n; ++i) {
    double s = 0.0;
    for (std::int64_t j = 0; j < n; ++j)
      s += eval_a(j, i) * u[j];
    v[i] = s;
  }
}

void multiply_atav(const vec &u, vec &v, vec &tmp) {
  multiply_av(u, tmp);
  multiply_atv(tmp, v);
}

double spectral_norm(std::int64_t n) {
  vec u(n, 1.0);
  vec v(n, 0.0);
  vec tmp(n, 0.0);
  for (std::int64_t step = 0; step < STEPS; ++step) {
    multiply_atav(u, v, tmp);
    multiply_atav(v, u, tmp);
  }
  double vbv = 0.0;
  double vv = 0.0;
  for (std::int64_t i = 0; i < n; ++i) {
    vbv += u[i] * v[i];
    vv += v[i] * v[i];
  }
  return std::sqrt(vbv / vv);
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: spectralnorm <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  double answer = 0.0;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    answer = spectral_norm(n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  std::printf("%lld\n", static_cast<long long>(answer * 1.0e15));
  return 0;
}
