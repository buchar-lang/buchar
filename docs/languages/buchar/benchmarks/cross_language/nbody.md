<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# N-body - records in an array

The Computer Language Benchmarks Game's n-body, written as the same program in
BUCHAR, C++ and Python. The question: how fast BUCHAR runs a tight loop of
floating-point arithmetic over the fields of records held in an array - no
allocation, no collection growth, nothing but loads, stores and `sqrt`.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md). This one departs
from them in one place: it has no reference row, and C++ is its oracle.

## The program

- **The system** is the Sun and the four Jovian planets, in astronomical units,
  years and solar masses times `4 pi^2`. A body is seven floats - position,
  velocity, mass. Before the first step the Sun's velocity is set so the total
  momentum is zero.
- **A step**, with `dt = 0.01`, visits each of the ten pairs once, updates both
  bodies' velocities from their separation, and then moves every body. The
  operands are in one order in every lane.
- **The answer** is the system's energy before the first step and after the
  last. A trial is the setup and every step.

| Lane | A body | The system |
| --- | --- | --- |
| BUCHAR | a `record` of seven `float` fields | `array[body, 5]`, passed by `ref` and updated as `bodies[i].vx -= ...` |
| C++ | a `struct` of seven `double`s | `body bodies[5]` |
| Python | an object | a list |

## How it is checked - no reference row

No library has a tuned n-body, and NumPy over five bodies would be slower than
the loop it replaced, so there is no reference row. The C++ lane is the oracle
instead: it runs first at every size, and the run stops unless its energies,
rounded to nine places, equal the published ones - `-0.169075164` before any
step, `-0.169087605` after 1000 steps and `-0.169059907` after 50 000 000.
Every other lane must then agree with C++ to a relative 1e-12. C++ stays a
ranked lane.

Every program prints each energy as `int(energy * 10^12)`, because BUCHAR
prints a `float` with six significant digits. Every lane performs the same
operations and the three agree exactly at every size each runs. The
pure-Python lane stops at 1 000 000 steps.

## Results

| steps | BUCHAR | C++ | Python |
| ---: | ---: | ---: | ---: |
| 1 000 | 64.6 µs (0.96x) | 67.3 µs | 8.35 ms (124x) |
| 1 000 000 | 66.5 ms (1.00x) | 66.8 ms | 9.04 s (135x) |
| 50 000 000 | 3.66 s (1.0x) | 3.57 s | skipped |

Smallest of 3 trials. The ratio in brackets is to C++. C++ is the oracle every other lane is checked against.

![Each lane's time relative to C++ at each step count, on a logarithmic axis. BUCHAR's bar is close to the line at 1x; pure Python's is over a hundred times longer.](../../../../../benchmarks/cross_language/nbody/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each step count, on a logarithmic axis. BUCHAR's bar is close to the line at 1x; pure Python's is over a hundred times longer.

![Seconds against the number of steps, both axes logarithmic. The BUCHAR and C++ lines lie on each other.](../../../../../benchmarks/cross_language/nbody/content/seconds.svg)

*Figure 2.* Seconds against the number of steps, both axes logarithmic. The BUCHAR and C++ lines lie on each other.

## Records cost nothing

A record of seven `float` fields carries no reference count, the indices of a
five-element static array are proven in range, and `bodies[i].vx -= ...`
updates the record where it is. The loop that advances the system holds no
copy of a record and no call but `sqrt`, and both compilers run the same SLP
vectorizer over it, which packs the `x` and `y` components into one vector
operation.

## The BUCHAR lane

```buchar
# nbody.bu - the Jovian planets by symplectic integration, the BUCHAR lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. nbody.cpp, nbody.py and this file are the
# same algorithm, loop for loop; nbody.py's docstring describes it. A body is a
# record of seven float fields and the system an array of five, updated in
# place through `bodies[i].vx -= ...`.
#
# Usage: nbody.exe <steps> <trials>
# Prints `seconds <smallest trial>`, then the energy before the first step and
# after the last, each as int(energy * 10^12), because a printed float carries
# six digits.

let SOLAR_MASS: float = 4. * pi * pi;
let DAYS_PER_YEAR: float = 365.24;
let DT: float = 0.01;
let BODIES: int = 5;

type body = record:
    x: float = 0.;
    y: float = 0.;
    z: float = 0.;
    vx: float = 0.;
    vy: float = 0.;
    vz: float = 0.;
    mass: float = 0.;
::

def make_system(ref bodies: array[body, 5]) -> void:
    bodies[0] = body(x=0., y=0., z=0., vx=0., vy=0., vz=0., mass=SOLAR_MASS);
    bodies[1] = body(x=4.84143144246472090e+00,
                     y=-1.16032004402742839e+00,
                     z=-1.03622044471123109e-01,
                     vx=1.66007664274403694e-03 * DAYS_PER_YEAR,
                     vy=7.69901118419740425e-03 * DAYS_PER_YEAR,
                     vz=-6.90460016972063023e-05 * DAYS_PER_YEAR,
                     mass=9.54791938424326609e-04 * SOLAR_MASS);
    bodies[2] = body(x=8.34336671824457987e+00,
                     y=4.12479856412430479e+00,
                     z=-4.03523417114321381e-01,
                     vx=-2.76742510726862411e-03 * DAYS_PER_YEAR,
                     vy=4.99852801234917238e-03 * DAYS_PER_YEAR,
                     vz=2.30417297573763929e-05 * DAYS_PER_YEAR,
                     mass=2.85885980666130812e-04 * SOLAR_MASS);
    bodies[3] = body(x=1.28943695621391310e+01,
                     y=-1.51111514016986312e+01,
                     z=-2.23307578892655734e-01,
                     vx=2.96460137564761618e-03 * DAYS_PER_YEAR,
                     vy=2.37847173959480950e-03 * DAYS_PER_YEAR,
                     vz=-2.96589568540237556e-05 * DAYS_PER_YEAR,
                     mass=4.36624404335156298e-05 * SOLAR_MASS);
    bodies[4] = body(x=1.53796971148509165e+01,
                     y=-2.59193146099879641e+01,
                     z=1.79258772950371181e-01,
                     vx=2.68067772490389322e-03 * DAYS_PER_YEAR,
                     vy=1.62824170038242295e-03 * DAYS_PER_YEAR,
                     vz=-9.51592254519715870e-05 * DAYS_PER_YEAR,
                     mass=5.15138902046611451e-05 * SOLAR_MASS);
::

def offset_momentum(ref bodies: array[body, 5]) -> void:
    var px: float = 0.;
    var py: float = 0.;
    var pz: float = 0.;
    for i in range(BODIES):
        px += bodies[i].vx * bodies[i].mass;
        py += bodies[i].vy * bodies[i].mass;
        pz += bodies[i].vz * bodies[i].mass;
    ::
    bodies[0].vx = -px / SOLAR_MASS;
    bodies[0].vy = -py / SOLAR_MASS;
    bodies[0].vz = -pz / SOLAR_MASS;
::

def energy(bodies: array[body, 5]) -> float:
    var total: float = 0.;
    for i in range(BODIES):
        total += 0.5 * bodies[i].mass
            * (bodies[i].vx * bodies[i].vx + bodies[i].vy * bodies[i].vy
               + bodies[i].vz * bodies[i].vz);
        for j in range(i + 1, BODIES):
            let dx: float = bodies[i].x - bodies[j].x;
            let dy: float = bodies[i].y - bodies[j].y;
            let dz: float = bodies[i].z - bodies[j].z;
            total -= bodies[i].mass * bodies[j].mass
                / sqrt(dx * dx + dy * dy + dz * dz);
        ::
    ::
    return total;
::

def advance(ref bodies: array[body, 5], dt: float) -> void:
    for i in range(BODIES):
        for j in range(i + 1, BODIES):
            let dx: float = bodies[i].x - bodies[j].x;
            let dy: float = bodies[i].y - bodies[j].y;
            let dz: float = bodies[i].z - bodies[j].z;
            let d2: float = dx * dx + dy * dy + dz * dz;
            let mag: float = dt / (d2 * sqrt(d2));
            bodies[i].vx -= dx * bodies[j].mass * mag;
            bodies[i].vy -= dy * bodies[j].mass * mag;
            bodies[i].vz -= dz * bodies[j].mass * mag;
            bodies[j].vx += dx * bodies[i].mass * mag;
            bodies[j].vy += dy * bodies[i].mass * mag;
            bodies[j].vz += dz * bodies[i].mass * mag;
        ::
    ::
    for i in range(BODIES):
        bodies[i].x += dt * bodies[i].vx;
        bodies[i].y += dt * bodies[i].vy;
        bodies[i].z += dt * bodies[i].vz;
    ::
::

def simulate(steps: int) -> tuple[float, float]:
    var bodies: array[body, 5];
    make_system(ref bodies);
    offset_momentum(ref bodies);
    let before: float = energy(bodies);
    for step in range(steps):
        advance(ref bodies, DT);
    ::
    return before, energy(bodies);
::

let steps: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var before: float = 0.;
var after: float = 0.;
for trial in range(trials):
    let started: float = now();
    before, after = simulate(steps);
    best = min(best, now() - started);
::
print("seconds", best);
print(int(before * 1.0e12));
print(int(after * 1.0e12));
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i5-8350u: Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-12, at commit `65e42353`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.13.15 |
| Trials | the smallest of 3, each timed inside the program |
| Sizes | steps = 1 000, 1 000 000, 50 000 000 |

## What this does not measure

- **A tuned n-body.** The published fast programs vectorize the pair loop by
  hand; no lane here does.
- **Large systems.** Five bodies fit in a few cache lines; nothing here touches
  memory bandwidth.
- **Memory.** Time only.
