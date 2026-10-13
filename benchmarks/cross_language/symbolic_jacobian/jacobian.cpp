// =============================================
// File: benchmarks\cross_language\symbolic_jacobian\jacobian.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// jacobian.cpp - Newton's method from a lattice of starts, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. jacobian_symbolic.bu, jacobian_hand.bu,
// jacobian.py and this file are the same algorithm, loop for loop;
// jacobian.py's docstring describes it. The Jacobian is written out by hand,
// with sin(yz) and e^(-xy) computed once, as in jacobian_hand.bu. No
// intrinsic, no restrict, no OpenMP: the figure is meant to measure code
// generation, and the driver builds this file with -ffp-contract=off because
// BUCHAR never fuses a multiply and an add.
//
// THIS LANE IS THE ORACLE. symbolic_jacobian has no reference row, so the
// driver checks the root this lane reaches from Burden and Faires' start
// against the published one, and every other lane against this one.
//
// Usage: jacobian <side> <trials>
// Prints `seconds <smallest trial>`, then the number of converged starts, the
// sum of x + y + z over their roots, and the root from (0.1, 0.1, -0.1), each
// real as int(value * 10^9).

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>

namespace {

const double PI = 3.141592653589793;
const int STEPS = 50;
const double BOUND = 10.0;
const double TOLERANCE = 1.0e-12;

void residual(double x, double y, double z, double *f) {
  f[0] = 3.0 * x - std::cos(y * z) - 0.5;
  f[1] = x * x - 81.0 * (y + 0.1) * (y + 0.1) + std::sin(z) + 1.06;
  f[2] = std::exp(-x * y) + 20.0 * z + (10.0 * PI - 3.0) / 3.0;
}

void jacobian(double x, double y, double z, double (*j)[3]) {
  const double s = std::sin(y * z);
  const double ex = std::exp(-x * y);
  j[0][0] = 3.0;
  j[0][1] = z * s;
  j[0][2] = y * s;
  j[1][0] = 2.0 * x;
  j[1][1] = -162.0 * (y + 0.1);
  j[1][2] = std::cos(z);
  j[2][0] = -y * ex;
  j[2][1] = -x * ex;
  j[2][2] = 20.0;
}

// Solve a d = b in place; false when a pivot is exactly zero.
bool solve(double (*a)[3], double *b, double *d) {
  for (int k = 0; k < 3; ++k) {
    int p = k;
    for (int r = k + 1; r < 3; ++r)
      if (std::fabs(a[r][k]) > std::fabs(a[p][k]))
        p = r;
    if (a[p][k] == 0.0)
      return false;
    if (p != k) {
      for (int c = 0; c < 3; ++c)
        std::swap(a[k][c], a[p][c]);
      std::swap(b[k], b[p]);
    }
    for (int i = k + 1; i < 3; ++i) {
      const double m = a[i][k] / a[k][k];
      for (int c = k; c < 3; ++c)
        a[i][c] -= m * a[k][c];
      b[i] -= m * b[k];
    }
  }
  for (int i = 2; i >= 0; --i) {
    double s = 0.0;
    for (int c = i + 1; c < 3; ++c)
      s += a[i][c] * d[c];
    d[i] = (b[i] - s) / a[i][i];
  }
  return true;
}

// Newton from (x, y, z); true, with the root in `root`, if it converged.
bool newton(double x, double y, double z, double *root) {
  double f[3];
  double j[3][3];
  double d[3];
  for (int step = 0; step < STEPS; ++step) {
    residual(x, y, z, f);
    jacobian(x, y, z, j);
    if (!solve(j, f, d))
      return false;
    x -= d[0];
    y -= d[1];
    z -= d[2];
    if (std::fabs(x) > BOUND || std::fabs(y) > BOUND || std::fabs(z) > BOUND)
      return false;
    if (std::fabs(d[0]) < TOLERANCE && std::fabs(d[1]) < TOLERANCE &&
        std::fabs(d[2]) < TOLERANCE) {
      root[0] = x;
      root[1] = y;
      root[2] = z;
      return true;
    }
  }
  return false;
}

// Newton from every lattice point: the converged starts and their roots' sum.
void lattice(std::int64_t side, std::int64_t &converged, double &total) {
  converged = 0;
  total = 0.0;
  double root[3];
  for (std::int64_t l = 0; l < side; ++l) {
    const double z = -2.0 + 4.0 * (l + 0.5) / side;
    for (std::int64_t jj = 0; jj < side; ++jj) {
      const double y = -2.0 + 4.0 * (jj + 0.5) / side;
      for (std::int64_t i = 0; i < side; ++i) {
        const double x = -2.0 + 4.0 * (i + 0.5) / side;
        if (newton(x, y, z, root)) {
          converged += 1;
          total += root[0] + root[1] + root[2];
        }
      }
    }
  }
}

void print_scaled(double x) {
  std::printf("%lld\n", static_cast<long long>(x * 1.0e9));
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: jacobian <side> <trials>\n");
    return 2;
  }
  const std::int64_t side = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  std::int64_t converged = 0;
  double total = 0.0;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    lattice(side, converged, total);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  double root[3] = {0.0, 0.0, 0.0};
  newton(0.1, 0.1, -0.1, root);
  std::printf("seconds %.6g\n", best);
  std::printf("%lld\n", static_cast<long long>(converged));
  print_scaled(total);
  print_scaled(root[0]);
  print_scaled(root[1]);
  print_scaled(root[2]);
  return 0;
}
