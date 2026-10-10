// =============================================
// File: benchmarks\cross_language\nbody\nbody.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// nbody.cpp - the Jovian planets by symplectic integration, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. nbody.bu, nbody.py and this file are the same
// algorithm, loop for loop; nbody.py's docstring describes it. A body is a
// struct of seven doubles and the system an array of five. No intrinsic, no
// restrict, no OpenMP: the figure is meant to measure code generation, and the
// driver builds this file with -ffp-contract=off because BUCHAR never fuses a
// multiply and an add.
//
// THIS LANE IS THE ORACLE. nbody has no reference row, so the driver checks
// this lane's energies against the published ones wherever a size has them and
// every other lane against this one.
//
// Usage: nbody <steps> <trials>
// Prints `seconds <smallest trial>`, then the energy before the first step and
// after the last, each as int(energy * 10^12).

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>

namespace {

const double PI = 3.141592653589793;
const double SOLAR_MASS = 4.0 * PI * PI;
const double DAYS_PER_YEAR = 365.24;
const double DT = 0.01;
const int BODIES = 5;

struct body {
  double x, y, z, vx, vy, vz, mass;
};

void make_system(body *bodies) {
  bodies[0] = {0.0, 0.0, 0.0, 0.0, 0.0, 0.0, SOLAR_MASS};
  bodies[1] = {4.84143144246472090e+00,
               -1.16032004402742839e+00,
               -1.03622044471123109e-01,
               1.66007664274403694e-03 * DAYS_PER_YEAR,
               7.69901118419740425e-03 * DAYS_PER_YEAR,
               -6.90460016972063023e-05 * DAYS_PER_YEAR,
               9.54791938424326609e-04 * SOLAR_MASS};
  bodies[2] = {8.34336671824457987e+00,
               4.12479856412430479e+00,
               -4.03523417114321381e-01,
               -2.76742510726862411e-03 * DAYS_PER_YEAR,
               4.99852801234917238e-03 * DAYS_PER_YEAR,
               2.30417297573763929e-05 * DAYS_PER_YEAR,
               2.85885980666130812e-04 * SOLAR_MASS};
  bodies[3] = {1.28943695621391310e+01,
               -1.51111514016986312e+01,
               -2.23307578892655734e-01,
               2.96460137564761618e-03 * DAYS_PER_YEAR,
               2.37847173959480950e-03 * DAYS_PER_YEAR,
               -2.96589568540237556e-05 * DAYS_PER_YEAR,
               4.36624404335156298e-05 * SOLAR_MASS};
  bodies[4] = {1.53796971148509165e+01,
               -2.59193146099879641e+01,
               1.79258772950371181e-01,
               2.68067772490389322e-03 * DAYS_PER_YEAR,
               1.62824170038242295e-03 * DAYS_PER_YEAR,
               -9.51592254519715870e-05 * DAYS_PER_YEAR,
               5.15138902046611451e-05 * SOLAR_MASS};
}

void offset_momentum(body *bodies) {
  double px = 0.0;
  double py = 0.0;
  double pz = 0.0;
  for (int i = 0; i < BODIES; ++i) {
    px += bodies[i].vx * bodies[i].mass;
    py += bodies[i].vy * bodies[i].mass;
    pz += bodies[i].vz * bodies[i].mass;
  }
  bodies[0].vx = -px / SOLAR_MASS;
  bodies[0].vy = -py / SOLAR_MASS;
  bodies[0].vz = -pz / SOLAR_MASS;
}

double energy(const body *bodies) {
  double total = 0.0;
  for (int i = 0; i < BODIES; ++i) {
    const body &b = bodies[i];
    total += 0.5 * b.mass * (b.vx * b.vx + b.vy * b.vy + b.vz * b.vz);
    for (int j = i + 1; j < BODIES; ++j) {
      const body &c = bodies[j];
      const double dx = b.x - c.x;
      const double dy = b.y - c.y;
      const double dz = b.z - c.z;
      total -= b.mass * c.mass / std::sqrt(dx * dx + dy * dy + dz * dz);
    }
  }
  return total;
}

void advance(body *bodies, double dt) {
  for (int i = 0; i < BODIES; ++i) {
    body &b = bodies[i];
    for (int j = i + 1; j < BODIES; ++j) {
      body &c = bodies[j];
      const double dx = b.x - c.x;
      const double dy = b.y - c.y;
      const double dz = b.z - c.z;
      const double d2 = dx * dx + dy * dy + dz * dz;
      const double mag = dt / (d2 * std::sqrt(d2));
      b.vx -= dx * c.mass * mag;
      b.vy -= dy * c.mass * mag;
      b.vz -= dz * c.mass * mag;
      c.vx += dx * b.mass * mag;
      c.vy += dy * b.mass * mag;
      c.vz += dz * b.mass * mag;
    }
  }
  for (int i = 0; i < BODIES; ++i) {
    bodies[i].x += dt * bodies[i].vx;
    bodies[i].y += dt * bodies[i].vy;
    bodies[i].z += dt * bodies[i].vz;
  }
}

void simulate(std::int64_t steps, double &before, double &after) {
  body bodies[BODIES];
  make_system(bodies);
  offset_momentum(bodies);
  before = energy(bodies);
  for (std::int64_t step = 0; step < steps; ++step)
    advance(bodies, DT);
  after = energy(bodies);
}

void print_scaled(double x) {
  std::printf("%lld\n", static_cast<long long>(x * 1.0e12));
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: nbody <steps> <trials>\n");
    return 2;
  }
  const std::int64_t steps = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  double best = HUGE_VAL;
  double before = 0.0;
  double after = 0.0;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    simulate(steps, before, after);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  print_scaled(before);
  print_scaled(after);
  return 0;
}
