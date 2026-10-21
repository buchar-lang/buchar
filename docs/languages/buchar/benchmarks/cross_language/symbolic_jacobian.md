<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Symbolic Jacobian - a derivative taken while compiling

Newton's method for a system of three nonlinear equations, started from every
point of a lattice, written as the same program in BUCHAR, C++ and Python. The
question is one only BUCHAR can be asked: whether a Jacobian that `@d` derives
while compiling runs as fast as the same Jacobian written by hand. Two BUCHAR
programs answer it - one derives its Jacobian, the other writes it out - and
C++ and Python place them.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

- **The system** is a textbook example for Newton's method in three unknowns
  (Burden and Faires, *Numerical Analysis*):

  ```text
  3x - cos(yz) - 1/2 = 0
  x^2 - 81 (y + 0.1)^2 + sin z + 1.06 = 0
  e^(-xy) + 20 z + (10 pi - 3) / 3 = 0
  ```

  with the published root `(1/2, 0, -pi/6)`. Its Jacobian repeats `sin(yz)`
  and `e^(-xy)`, which a Jacobian written by hand computes once each.
- **A Newton step** solves `J d = F` by Gaussian elimination with partial
  pivoting and moves to `x - d`. Newton stops after 50 steps; when an iterate
  leaves `[-10, 10]^3` or a pivot is exactly zero, counted as diverged; or when
  every component of `d` is below `10^-12`, converged.
- **A trial** starts Newton from each of `side^3` points of a cubic lattice in
  `[-2, 2]^3`.
- **The answer** is the number of converged starts, the sum of `x + y + z`
  over their roots, and the root reached from the textbook's own start
  `(0.1, 0.1, -0.1)`.

| Lane | The system and its Jacobian |
| --- | --- |
| BUCHAR | written once as `expr F(x, y, z) = {...}`; the Jacobian is `@d[wrt = V(x, y, z)](F(x, y, z))`, read entry by entry with `@part` |
| BUCHAR (hand-written) | both written out, `sin(yz)` and `e^(-xy)` computed once |
| C++ | written out, as the hand-written BUCHAR lane |
| Python | written out, as the hand-written BUCHAR lane |

`@d` derives the Jacobian already simplified:

```text
{{3, sin(y*z)*z, sin(y*z)*y},
 {2*x, -162*(y + 0.1), cos(z)},
 {-exp(-x*y)*y, -exp(-x*y)*x, 20}}
```

## How it is checked

No library has a tuned equivalent, so there is no reference row. The C++ lane
is the oracle instead: it runs first at every size, and the root it reaches
from the textbook's start must be the published one to within `2 x 10^-9`.
Every other lane must then agree with C++: the number of converged starts
exactly, the sum of the roots to a relative 1e-9, and the textbook root to
`10^-9`. BUCHAR prints a `float` with six significant digits, so every program
prints each real as `int(value * 10^9)`.

All four lanes agree exactly at every size. About 99% of the starts converge,
each to one of two roots: the published one and
`(0.498144685, -0.199605896, -0.528825978)`. The pure-Python lane stops at
`side = 47`.

## Results

| side | BUCHAR | BUCHAR (hand-written) | C++ | Python |
| ---: | ---: | ---: | ---: | ---: |
| 22 | 3.45 ms (0.92x) | 3.27 ms (0.87x) | 3.76 ms | 164 ms (44x) |
| 47 | 33.6 ms (0.89x) | 31.8 ms (0.84x) | 37.9 ms | 1.57 s (41x) |
| 100 | 314 ms (0.92x) | 298 ms (0.87x) | 343 ms | skipped |

Smallest of 10 trials. The ratio in brackets is to C++. C++ is the oracle every other lane is checked against.

![Each lane's time relative to C++ at each lattice side, on a logarithmic axis. The BUCHAR lane whose Jacobian @d derives takes about nine tenths of C++'s time, the hand-written one a twentieth less; pure Python takes 40 to 45 times.](../../../../../benchmarks/cross_language/symbolic_jacobian/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each lattice side, on a logarithmic axis. The BUCHAR lane whose Jacobian @d derives takes about nine tenths of C++'s time, the hand-written one a twentieth less; pure Python takes 40 to 45 times.

![Seconds against lattice side, both axes logarithmic. Every line rises with the side^3 starting points; the hand-written BUCHAR line lies just below the other two compiled lanes.](../../../../../benchmarks/cross_language/symbolic_jacobian/content/seconds.svg)

*Figure 2.* Seconds against lattice side, both axes logarithmic. Every line rises with the side^3 starting points; the hand-written BUCHAR line lies just below the other two compiled lanes.

## The derived Jacobian adds no work

![The BUCHAR lane whose Jacobian @d derives, relative to the BUCHAR lane that writes it by hand, at each lattice side. A bar near 1x would mean the two run at one speed.](../../../../../benchmarks/cross_language/symbolic_jacobian/content/symbolic.svg)

*Figure 3.* The BUCHAR lane whose Jacobian @d derives, relative to the BUCHAR lane that writes it by hand, at each lattice side. A bar near 1x would mean the two run at one speed.

`@d` runs while compiling and leaves nothing symbolic behind: each entry of the
Jacobian becomes ordinary `float` arithmetic, and the optimiser merges the two
`sin(y*z)` of the derived form as it would in hand-written code. The two BUCHAR
programs do the same arithmetic and call the same functions as often. They
differ in the order of one multiplication in the residual,
`81 * ((y + 0.1)^2)` against `(81 * (y + 0.1)) * (y + 0.1)`.

That one difference is enough to steer the optimiser. With the whole Newton
step in one function, it packs two of the derived lane's subtractions into one
vector instruction and keeps a vector across the loop, and leaves the
hand-written lane scalar, which runs about a twentieth faster. The derivation adds
no arithmetic; the gap is in how the same arithmetic is scheduled.

## Where the time goes

The derived lane takes about nine tenths of C++'s time and the hand-written lane
a twentieth less.
A program's functions are private to it, so, as in C++, the residual, the
Jacobian and the linear solve are inlined into the Newton loop rather than
called from it.

Every lane calls `sin`, `cos` and `exp` twice per Newton step, once for the
residual and once for the Jacobian. A C library's `exp` may set `errno`, so no
compiler merges the residual's `e^(-xy)` with the Jacobian's, in C++ or in
BUCHAR.

## The BUCHAR lanes

With the Jacobian derived by `@d`:

```buchar
# jacobian_symbolic.bu - Newton's method from a lattice of starts, the BUCHAR
# lane whose Jacobian `@d` derives while compiling.
#
# ONE PROGRAM, SEVERAL LANGUAGES. jacobian_hand.bu, jacobian.cpp, jacobian.py
# and this file are the same algorithm, loop for loop; jacobian.py's docstring
# describes it. Here the system is written once, as the listing `F`, and its
# Jacobian is `@d` of that listing with respect to `V`, taken while compiling;
# `residual` and `jacobian` read their entries with `@part`. Nothing symbolic
# is left at run time: each entry is ordinary `float` arithmetic.
#
# Usage: jacobian_symbolic.exe <side> <trials>
# Prints `seconds <smallest trial>`, then the number of converged starts, the
# sum of x + y + z over their roots, and the root from (0.1, 0.1, -0.1), each
# real as int(value * 10^9), because a printed float carries six digits.

let STEPS: int = 50;
let BOUND: float = 10.;
let TOLERANCE: float = 1.0e-12;

expr F(x, y, z) = {3. * x - cos(y * z) - 0.5,
                   x^2. - 81. * (y + 0.1)^2. + sin(z) + 1.06,
                   exp(-x * y) + 20. * z + (10. * pi - 3.) / 3.};
expr V(x, y, z) = {x, y, z};
expr J(x, y, z) = @d[wrt = V(x, y, z)](F(x, y, z));

def residual(x: float, y: float, z: float, ref f: array[float, 3]) -> void:
    f[0] = @part(F(x, y, z), 0);
    f[1] = @part(F(x, y, z), 1);
    f[2] = @part(F(x, y, z), 2);
::

def jacobian(x: float, y: float, z: float, ref j: array[float, 3, 3]) -> void:
    j[0, 0] = @part(@part(J(x, y, z), 0), 0);
    j[0, 1] = @part(@part(J(x, y, z), 0), 1);
    j[0, 2] = @part(@part(J(x, y, z), 0), 2);
    j[1, 0] = @part(@part(J(x, y, z), 1), 0);
    j[1, 1] = @part(@part(J(x, y, z), 1), 1);
    j[1, 2] = @part(@part(J(x, y, z), 1), 2);
    j[2, 0] = @part(@part(J(x, y, z), 2), 0);
    j[2, 1] = @part(@part(J(x, y, z), 2), 1);
    j[2, 2] = @part(@part(J(x, y, z), 2), 2);
::

# Solve a d = b in place; false when a pivot is exactly zero.
def solve(ref a: array[float, 3, 3], ref b: array[float, 3],
          ref d: array[float, 3]) -> bool:
    for k in range(3):
        var p: int = k;
        for r in range(k + 1, 3):
            if abs(a[r, k]) > abs(a[p, k]):
                p = r;
            ::
        ::
        if a[p, k] == 0.:
            return false;
        ::
        if p != k:
            for c in range(3):
                let held: float = a[k, c];
                a[k, c] = a[p, c];
                a[p, c] = held;
            ::
            let held: float = b[k];
            b[k] = b[p];
            b[p] = held;
        ::
        for i in range(k + 1, 3):
            let m: float = a[i, k] / a[k, k];
            for c in range(k, 3):
                a[i, c] -= m * a[k, c];
            ::
            b[i] -= m * b[k];
        ::
    ::
    for q in range(3):
        let i: int = 2 - q;
        var s: float = 0.;
        for c in range(i + 1, 3):
            s += a[i, c] * d[c];
        ::
        d[i] = (b[i] - s) / a[i, i];
    ::
    return true;
::

# Newton from (x0, y0, z0); true, with the root in `root`, if it converged.
def newton(x0: float, y0: float, z0: float,
           ref root: array[float, 3]) -> bool:
    var x: float = x0;
    var y: float = y0;
    var z: float = z0;
    var f: array[float, 3];
    var j: array[float, 3, 3];
    var d: array[float, 3];
    for step in range(STEPS):
        residual(x, y, z, ref f);
        jacobian(x, y, z, ref j);
        if not solve(ref j, ref f, ref d):
            return false;
        ::
        x -= d[0];
        y -= d[1];
        z -= d[2];
        if abs(x) > BOUND or abs(y) > BOUND or abs(z) > BOUND:
            return false;
        ::
        if abs(d[0]) < TOLERANCE and abs(d[1]) < TOLERANCE
                and abs(d[2]) < TOLERANCE:
            root[0] = x;
            root[1] = y;
            root[2] = z;
            return true;
        ::
    ::
    return false;
::

# Newton from every lattice point: the converged starts and their roots' sum.
def lattice(side: int) -> tuple[int, float]:
    var converged: int = 0;
    var total: float = 0.;
    var root: array[float, 3];
    for l in range(side):
        let z: float = -2. + 4. * (float(l) + 0.5) / float(side);
        for jj in range(side):
            let y: float = -2. + 4. * (float(jj) + 0.5) / float(side);
            for i in range(side):
                let x: float = -2. + 4. * (float(i) + 0.5) / float(side);
                if newton(x, y, z, ref root):
                    converged += 1;
                    total += root[0] + root[1] + root[2];
                ::
            ::
        ::
    ::
    return converged, total;
::

let side: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var converged: int = 0;
var total: float = 0.;
for trial in range(trials):
    let started: float = now();
    converged, total = lattice(side);
    best = min(best, now() - started);
::
var root: array[float, 3];
newton(0.1, 0.1, -0.1, ref root);
print("seconds", best);
print(converged);
print(int(total * 1.0e9));
print(int(root[0] * 1.0e9));
print(int(root[1] * 1.0e9));
print(int(root[2] * 1.0e9));
```

With the Jacobian written by hand:

```buchar
# jacobian_hand.bu - Newton's method from a lattice of starts, the BUCHAR lane
# with its Jacobian written by hand.
#
# ONE PROGRAM, SEVERAL LANGUAGES. jacobian_symbolic.bu, jacobian.cpp,
# jacobian.py and this file are the same algorithm, loop for loop;
# jacobian.py's docstring describes it. This file writes the residual and the
# Jacobian out, as the C++ and Python lanes do, with sin(yz) and e^(-xy)
# computed once; jacobian_symbolic.bu is this file with both taken from one
# `expr` and `@d`. `e` is a reserved constant, so e^(-xy) is named `ex`.
#
# Usage: jacobian_hand.exe <side> <trials>
# Prints `seconds <smallest trial>`, then the number of converged starts, the
# sum of x + y + z over their roots, and the root from (0.1, 0.1, -0.1), each
# real as int(value * 10^9), because a printed float carries six digits.

let STEPS: int = 50;
let BOUND: float = 10.;
let TOLERANCE: float = 1.0e-12;

def residual(x: float, y: float, z: float, ref f: array[float, 3]) -> void:
    f[0] = 3. * x - cos(y * z) - 0.5;
    f[1] = x * x - 81. * (y + 0.1) * (y + 0.1) + sin(z) + 1.06;
    f[2] = exp(-x * y) + 20. * z + (10. * pi - 3.) / 3.;
::

def jacobian(x: float, y: float, z: float, ref j: array[float, 3, 3]) -> void:
    let s: float = sin(y * z);
    let ex: float = exp(-x * y);
    j[0, 0] = 3.;
    j[0, 1] = z * s;
    j[0, 2] = y * s;
    j[1, 0] = 2. * x;
    j[1, 1] = -162. * (y + 0.1);
    j[1, 2] = cos(z);
    j[2, 0] = -y * ex;
    j[2, 1] = -x * ex;
    j[2, 2] = 20.;
::

# Solve a d = b in place; false when a pivot is exactly zero.
def solve(ref a: array[float, 3, 3], ref b: array[float, 3],
          ref d: array[float, 3]) -> bool:
    for k in range(3):
        var p: int = k;
        for r in range(k + 1, 3):
            if abs(a[r, k]) > abs(a[p, k]):
                p = r;
            ::
        ::
        if a[p, k] == 0.:
            return false;
        ::
        if p != k:
            for c in range(3):
                let held: float = a[k, c];
                a[k, c] = a[p, c];
                a[p, c] = held;
            ::
            let held: float = b[k];
            b[k] = b[p];
            b[p] = held;
        ::
        for i in range(k + 1, 3):
            let m: float = a[i, k] / a[k, k];
            for c in range(k, 3):
                a[i, c] -= m * a[k, c];
            ::
            b[i] -= m * b[k];
        ::
    ::
    for q in range(3):
        let i: int = 2 - q;
        var s: float = 0.;
        for c in range(i + 1, 3):
            s += a[i, c] * d[c];
        ::
        d[i] = (b[i] - s) / a[i, i];
    ::
    return true;
::

# Newton from (x0, y0, z0); true, with the root in `root`, if it converged.
def newton(x0: float, y0: float, z0: float,
           ref root: array[float, 3]) -> bool:
    var x: float = x0;
    var y: float = y0;
    var z: float = z0;
    var f: array[float, 3];
    var j: array[float, 3, 3];
    var d: array[float, 3];
    for step in range(STEPS):
        residual(x, y, z, ref f);
        jacobian(x, y, z, ref j);
        if not solve(ref j, ref f, ref d):
            return false;
        ::
        x -= d[0];
        y -= d[1];
        z -= d[2];
        if abs(x) > BOUND or abs(y) > BOUND or abs(z) > BOUND:
            return false;
        ::
        if abs(d[0]) < TOLERANCE and abs(d[1]) < TOLERANCE
                and abs(d[2]) < TOLERANCE:
            root[0] = x;
            root[1] = y;
            root[2] = z;
            return true;
        ::
    ::
    return false;
::

# Newton from every lattice point: the converged starts and their roots' sum.
def lattice(side: int) -> tuple[int, float]:
    var converged: int = 0;
    var total: float = 0.;
    var root: array[float, 3];
    for l in range(side):
        let z: float = -2. + 4. * (float(l) + 0.5) / float(side);
        for jj in range(side):
            let y: float = -2. + 4. * (float(jj) + 0.5) / float(side);
            for i in range(side):
                let x: float = -2. + 4. * (float(i) + 0.5) / float(side);
                if newton(x, y, z, ref root):
                    converged += 1;
                    total += root[0] + root[1] + root[2];
                ::
            ::
        ::
    ::
    return converged, total;
::

let side: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var converged: int = 0;
var total: float = 0.;
for trial in range(trials):
    let started: float = now();
    converged, total = lattice(side);
    best = min(best, now() - started);
::
var root: array[float, 3];
newton(0.1, 0.1, -0.1, ref root);
print("seconds", best);
print(converged);
print(int(total * 1.0e9));
print(int(root[0] * 1.0e9));
print(int(root[1] * 1.0e9));
print(int(root[2] * 1.0e9));
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | ultra5-238v: Intel(R) Core(TM) Ultra 5 238V |
| Operating system | Windows-11-10.0.26300-SP0 |
| Recorded | 2026-10-21, at commit `fe780b94` |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-stable-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.15.0 |
| Trials | the smallest of 10, each timed inside the program |
| Sizes | side = 22, 47, 100 |

## What this does not measure

- **Compile time.** `@d` runs while compiling; only the program's run time is
  timed.
- **A large system.** Three unknowns; a derivative over hundreds of variables
  would ask a different question.
- **Python's symbolic route.** SymPy's generated functions are not a lane.
- **A tuned solver.** No lane uses a library's linear solver or a
  quasi-Newton update.
- **Memory.** Time only.
