// =============================================
// File: benchmarks\cross_language\heat2d\heat.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// heat.cpp - the 2-D heat equation by an explicit stencil, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. heat.bu, heat.py and this file are the same
// algorithm, loop for loop; heat.py's docstring describes it. A grid is one
// std::vector<double> indexed i * n + j, the ordinary C++ form of a 2-D array.
// No intrinsic, no restrict, no OpenMP: the figure is meant to measure code
// generation, and the driver builds this file with -ffp-contract=off because
// BUCHAR never fuses a multiply and an add.
//
// Usage: heat <n> <trials>
// Prints `seconds <smallest trial>`, then the mean temperature and the nodes
// (1, n/2), (5, n/2), (20, n/2) and (1, 1), each as int(kelvin * 10^9).

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <utility>
#include <vector>

namespace {

using grid = std::vector<double>;

const std::int64_t STEPS = 100;

void initialise(grid &u, std::int64_t n) {
  for (std::int64_t i = 0; i < n; ++i)
    for (std::int64_t j = 0; j < n; ++j)
      u[i * n + j] = 300.0;
  for (std::int64_t j = 0; j < n; ++j)
    u[j] = 400.0;
}

void step(const grid &u, grid &v, std::int64_t n, double alpha, double dt,
          double dx) {
  for (std::int64_t i = 1; i < n - 1; ++i)
    for (std::int64_t j = 1; j < n - 1; ++j)
      v[i * n + j] = u[i * n + j] + alpha * dt / (dx * dx) *
                     (u[(i - 1) * n + j] + u[(i + 1) * n + j] +
                      u[i * n + j - 1] + u[i * n + j + 1] -
                      4.0 * u[i * n + j]);
}

grid simulate(std::int64_t n) {
  const double alpha = 1.0e-4;
  const double dx = 1.0 / double(n - 1);
  const double dt = 0.2 * dx * dx / alpha;
  grid u(n * n, 0.0);
  initialise(u, n);
  grid v = u;
  for (std::int64_t s = 0; s < STEPS; ++s) {
    step(u, v, n, alpha, dt, dx);
    std::swap(u, v);
  }
  return u;
}

void print_scaled(double x) {
  std::printf("%lld\n", static_cast<long long>(x * 1.0e9));
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: heat <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  grid u;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    u = simulate(n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  double total = 0.0;
  for (const double x : u)
    total += x;
  print_scaled(total / double(n * n));
  print_scaled(u[1 * n + n / 2]);
  print_scaled(u[5 * n + n / 2]);
  print_scaled(u[20 * n + n / 2]);
  print_scaled(u[1 * n + 1]);
  return 0;
}
