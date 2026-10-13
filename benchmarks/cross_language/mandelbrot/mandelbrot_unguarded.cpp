// =============================================
// File: benchmarks\cross_language\mandelbrot\mandelbrot_unguarded.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// mandelbrot_unguarded.cpp - the C++ lane held to BUCHAR's guarantees.
//
// THE SAME PROGRAM AS mandelbrot.cpp, WITHOUT TWO GUARDS BUCHAR DOES NOT GIVE.
// mandelbrot.cpp is the C++ lane as a programmer writes it, and it carries two
// checks that BUCHAR's complex arithmetic does not:
//
// * The multiply recovers a product whose components are both NaN, as C99
//   Annex G requires: clang tests each component and calls __muldc3 if both
//   are NaN. The driver builds this file with -fcx-limited-range, which drops
//   the recovery and leaves the inline product BUCHAR emits.
// * std::norm tests both components for infinity before it squares them. No
//   flag removes that, so the escape test here is written out as
//   re * re + im * im - which is what BUCHAR's abs2 computes.
//
// Neither guard can fire in this program - a point escapes when |z|^2 > 4, far
// below overflow - so the two lanes give the same counts, and the difference
// in their times is what the guards cost. Everything else is mandelbrot.cpp's,
// line for line, and it is built with the same flags besides this one.
//
// Usage: mandelbrot_unguarded <n> <trials>
// Prints `seconds <smallest trial>`, then the number of points that never
// escape and the sum of the escape iterations of those that do.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <complex>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <utility>

namespace {

using cplx = std::complex<double>;

const std::int64_t ITERATIONS = 50;
const double LIMIT = 4.0;

std::pair<std::int64_t, std::int64_t> mandelbrot(std::int64_t n) {
  std::int64_t inside = 0;
  std::int64_t escapes = 0;
  for (std::int64_t y = 0; y < n; ++y) {
    const double ci = 2.0 * double(y) / double(n) - 1.0;
    for (std::int64_t x = 0; x < n; ++x) {
      const cplx c(2.0 * double(x) / double(n) - 1.5, ci);
      cplx z(0.0, 0.0);
      bool escaped = false;
      for (std::int64_t k = 1; k < ITERATIONS + 1; ++k) {
        z = z * z + c;
        if (z.real() * z.real() + z.imag() * z.imag() > LIMIT) {
          escapes += k;
          escaped = true;
          break;
        }
      }
      if (!escaped)
        inside += 1;
    }
  }
  return {inside, escapes};
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: mandelbrot_unguarded <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  std::pair<std::int64_t, std::int64_t> answer{0, 0};
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    answer = mandelbrot(n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  std::printf("%lld %lld\n", static_cast<long long>(answer.first),
              static_cast<long long>(answer.second));
  return 0;
}
