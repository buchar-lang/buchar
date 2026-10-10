#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The Jovian planets by symplectic integration - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. nbody.bu, nbody.cpp and this file are the same
algorithm, loop for loop, so the figure measures how each language executes it.
There is no reference row: no library has a tuned equivalent, and NumPy over
five bodies would be slower than the loop. The C++ lane is the oracle, checked
against the published energies wherever a size has one.

THE PROBLEM. The Computer Language Benchmarks Game's n-body: the Sun, Jupiter,
Saturn, Uranus and Neptune, with positions in astronomical units, velocities
in AU per year and masses in solar masses times 4 pi^2. A body is seven floats
- position, velocity, mass - held in an object of its own. Before the first
step the Sun's velocity is set so the system's total momentum is zero.

A STEP, with dt = 0.01, visits every pair (i, j) with i < j once,

    dx, dy, dz = position of i - position of j
    d2 = dx dx + dy dy + dz dz
    mag = dt / (d2 * sqrt(d2))
    velocity of i -= (dx, dy, dz) * mass of j * mag
    velocity of j += (dx, dy, dz) * mass of i * mag

and then moves every body by dt times its velocity. The operands are in that
order in every lane, so every lane performs the same floating-point operations.

THE ANSWER is the system's energy before the first step and after the last,
each printed as int(energy * 10^12): BUCHAR prints a float with six significant
digits and has no format with more. The published energies are -0.169075164
before any step, -0.169087605 after 1000 steps and -0.169059907 after
50 000 000.

Usage: nbody.py <steps> <trials>
Prints `seconds <smallest trial>` and then the two energies, one a line.
"""

import math
import sys
import time

SOLAR_MASS = 4.0 * math.pi * math.pi
DAYS_PER_YEAR = 365.24
DT = 0.01


class Body:
    def __init__(self, x, y, z, vx, vy, vz, mass):
        self.x = x
        self.y = y
        self.z = z
        self.vx = vx
        self.vy = vy
        self.vz = vz
        self.mass = mass


def make_system():
    return [
        Body(0.0, 0.0, 0.0, 0.0, 0.0, 0.0, SOLAR_MASS),
        Body(4.84143144246472090e+00,
             -1.16032004402742839e+00,
             -1.03622044471123109e-01,
             1.66007664274403694e-03 * DAYS_PER_YEAR,
             7.69901118419740425e-03 * DAYS_PER_YEAR,
             -6.90460016972063023e-05 * DAYS_PER_YEAR,
             9.54791938424326609e-04 * SOLAR_MASS),
        Body(8.34336671824457987e+00,
             4.12479856412430479e+00,
             -4.03523417114321381e-01,
             -2.76742510726862411e-03 * DAYS_PER_YEAR,
             4.99852801234917238e-03 * DAYS_PER_YEAR,
             2.30417297573763929e-05 * DAYS_PER_YEAR,
             2.85885980666130812e-04 * SOLAR_MASS),
        Body(1.28943695621391310e+01,
             -1.51111514016986312e+01,
             -2.23307578892655734e-01,
             2.96460137564761618e-03 * DAYS_PER_YEAR,
             2.37847173959480950e-03 * DAYS_PER_YEAR,
             -2.96589568540237556e-05 * DAYS_PER_YEAR,
             4.36624404335156298e-05 * SOLAR_MASS),
        Body(1.53796971148509165e+01,
             -2.59193146099879641e+01,
             1.79258772950371181e-01,
             2.68067772490389322e-03 * DAYS_PER_YEAR,
             1.62824170038242295e-03 * DAYS_PER_YEAR,
             -9.51592254519715870e-05 * DAYS_PER_YEAR,
             5.15138902046611451e-05 * SOLAR_MASS),
    ]


def offset_momentum(bodies):
    px = 0.0
    py = 0.0
    pz = 0.0
    for b in bodies:
        px += b.vx * b.mass
        py += b.vy * b.mass
        pz += b.vz * b.mass
    bodies[0].vx = -px / SOLAR_MASS
    bodies[0].vy = -py / SOLAR_MASS
    bodies[0].vz = -pz / SOLAR_MASS


def energy(bodies):
    n = len(bodies)
    total = 0.0
    for i in range(n):
        b = bodies[i]
        total += 0.5 * b.mass * (b.vx * b.vx + b.vy * b.vy + b.vz * b.vz)
        for j in range(i + 1, n):
            c = bodies[j]
            dx = b.x - c.x
            dy = b.y - c.y
            dz = b.z - c.z
            total -= b.mass * c.mass / math.sqrt(dx * dx + dy * dy + dz * dz)
    return total


def advance(bodies, dt):
    n = len(bodies)
    for i in range(n):
        b = bodies[i]
        for j in range(i + 1, n):
            c = bodies[j]
            dx = b.x - c.x
            dy = b.y - c.y
            dz = b.z - c.z
            d2 = dx * dx + dy * dy + dz * dz
            mag = dt / (d2 * math.sqrt(d2))
            b.vx -= dx * c.mass * mag
            b.vy -= dy * c.mass * mag
            b.vz -= dz * c.mass * mag
            c.vx += dx * b.mass * mag
            c.vy += dy * b.mass * mag
            c.vz += dz * b.mass * mag
    for b in bodies:
        b.x += dt * b.vx
        b.y += dt * b.vy
        b.z += dt * b.vz


def simulate(steps):
    bodies = make_system()
    offset_momentum(bodies)
    before = energy(bodies)
    for _ in range(steps):
        advance(bodies, DT)
    return before, energy(bodies)


def main():
    steps = int(sys.argv[1])
    trials = int(sys.argv[2])
    best = math.inf
    before = after = 0.0
    for _ in range(trials):
        started = time.perf_counter()
        before, after = simulate(steps)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(int(before * 1.0e12))
    print(int(after * 1.0e12))


if __name__ == "__main__":
    main()
