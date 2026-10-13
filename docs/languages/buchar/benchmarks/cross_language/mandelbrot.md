<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Mandelbrot - complex arithmetic

The Computer Language Benchmarks Game's mandelbrot, written as the same program
in BUCHAR, C++ and Python. The question: what BUCHAR's `complex` type compiles
to in a hot loop - whether `z * z + c` is a handful of multiplies and adds, or
carries the recovery code that C's complex multiply is required to have.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md). This one adds a
second C++ lane, below.

## The program

- **The grid** is `n x n` points over `[-1.5, 0.5] x [-1, 1]`: the point in
  column `x` and row `y` is `c = (2x/n - 1.5) + (2y/n - 1) i`, each coordinate
  computed the same way in every lane.
- **The iteration** starts from `z = 0` and computes `z = z * z + c` with the
  language's own complex type, at most 50 times. A point escapes at the first
  iteration after which `|z|^2 > 4`. The test is the squared magnitude, never
  `|z| > 2`: a square root rounds, and a point on the boundary could then
  escape an iteration earlier in one lane than in another.
- **The answer** is two integers: the number of points that never escape, and
  the sum of the escape iterations of the points that do. A trial is the whole
  grid.

| Lane | `z` and `c` | The escape test |
| --- | --- | --- |
| BUCHAR | `complex` | `abs2(z) > 4.` |
| C++ | `std::complex<double>` | `std::norm(z) > 4.0` |
| C++ (unguarded) | `std::complex<double>`, built with `-fcx-limited-range` | `z.real() * z.real() + z.imag() * z.imag() > 4.0` |
| Python | `complex` | `z.real * z.real + z.imag * z.imag > 4.0` |
| NumPy (reference) | a complex array of a block of rows, iterated in place over the points still inside | the same squares and sum, over the array |

## Two C++ lanes

C++ as a programmer writes it carries two guarantees that BUCHAR's complex
arithmetic does not give:

- **The multiply recovers from NaN.** Clang computes a complex product by C's
  rules (Annex G of the C standard), under which a product whose components
  both come out NaN is recomputed, in case an infinity was lost on the way. It
  therefore follows the inline product with a test of each component and a
  call to a library routine if both are NaN. BUCHAR's product is the inline
  product alone.
- **`std::norm` tests for infinity.** Before it squares the components, the
  standard library's `std::norm` checks whether either is infinite. BUCHAR's
  `abs2` squares and adds.

Neither guard can fire here - a point stops at `|z|^2 > 4`, far below
overflow - so both cost time without changing an answer. The **C++** lane keeps
them, as written, and is the baseline every ratio is drawn against.
**C++ (unguarded)** is the same program without them: built with
`-fcx-limited-range`, which drops the recovery, and with the squared magnitude
written out, since no flag removes the test in `std::norm`. The distance
between the two C++ lanes is what the guards cost; the distance between C++
(unguarded) and BUCHAR is code generation alone.

## How it is checked

Every program prints the two counts, and every lane must print exactly the
reference's. All of them, NumPy included, perform the same operations in the
same order and fuse none, so a point on the boundary escapes at the same
iteration everywhere. The sum of escape iterations is the stricter of the two
counts: a point escaping one iteration early changes it, where membership of
the set may not change at all.

The Benchmarks Game publishes a bitmap of the set rather than these counts, so
there is no published value to hold the reference to. The pure-Python lane
stops at `n = 1000`.

## Results

| n | BUCHAR | C++ | C++ (unguarded) | Python | NumPy (reference) |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 200 | 3.55 ms (0.88x) | 4.02 ms | 3.55 ms (0.88x) | 248 ms (62x) | 11.6 ms |
| 1 000 | 87.1 ms (0.88x) | 99.2 ms | 87.4 ms (0.88x) | 6.17 s (62x) | 212 ms |
| 4 000 | 1.38 s (0.87x) | 1.58 s | 1.39 s (0.88x) | skipped | 2.82 s |

Smallest of 3 trials. The ratio in brackets is to C++. NumPy is the reference row: a tuned library, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each grid size, on a logarithmic axis, with NumPy, the reference row, drawn apart. BUCHAR and the unguarded C++ lane are both shorter than C++ by the same length.](../../../../../benchmarks/cross_language/mandelbrot/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each grid size, on a logarithmic axis, with NumPy, the reference row, drawn apart. BUCHAR and the unguarded C++ lane are both shorter than C++ by the same length.

![Seconds against grid size n, both axes logarithmic. The BUCHAR and unguarded C++ lines lie on each other, just below C++.](../../../../../benchmarks/cross_language/mandelbrot/content/seconds.svg)

*Figure 2.* Seconds against grid size n, both axes logarithmic. The BUCHAR and unguarded C++ lines lie on each other, just below C++.

## What `z * z + c` compiles to

BUCHAR's `z * z + c` becomes three multiplies and four additions - the two
cross products of `z * z` are equal, so the optimiser computes one and doubles
it - followed by
`abs2`'s two squares and an addition, with no branch but the escape test. The
C++ lanes compute the same product; the default lane adds the two NaN tests
after it and the two infinity tests before the escape test. With both gone, C++
and BUCHAR run at the same speed, to within a percent.

Neither compiler packs the arithmetic into vector instructions. Each point's
iterations depend on each other, and both compilers keep the real and
imaginary parts in scalar registers; the published fast programs vectorize
across neighbouring points by hand instead, which no lane here does.

## The BUCHAR lane

```buchar
# mandelbrot.bu - the Mandelbrot set on a grid, the BUCHAR lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. mandelbrot.cpp, mandelbrot.py and this file
# are the same algorithm, loop for loop; mandelbrot.py's docstring describes
# it. z and c are `complex`, z * z + c is the language's own complex
# arithmetic, and the escape test is abs2(z), the squared magnitude.
#
# Usage: mandelbrot.exe <n> <trials>
# Prints `seconds <smallest trial>`, then the number of points that never
# escape and the sum of the escape iterations of those that do.

let ITERATIONS: int = 50;
let LIMIT: float = 4.;

def mandelbrot(n: int) -> tuple[int, int]:
    var inside: int = 0;
    var escapes: int = 0;
    for y in range(n):
        let ci: float = 2. * float(y) / float(n) - 1.;
        for x in range(n):
            let c: complex = complex(2. * float(x) / float(n) - 1.5, ci);
            var z: complex = complex(0., 0.);
            var escaped: bool = false;
            for k in range(1, ITERATIONS + 1):
                z = z * z + c;
                if abs2(z) > LIMIT:
                    escapes += k;
                    escaped = true;
                    break;
                ::
            ::
            if not escaped:
                inside += 1;
            ::
        ::
    ::
    return inside, escapes;
::

let n: int = int(argv(1));
let trials: int = int(argv(2));
var best: float = 1.0e300;
var inside: int = 0;
var escapes: int = 0;
for trial in range(trials):
    let started: float = now();
    inside, escapes = mandelbrot(n);
    best = min(best, now() - started);
::
print("seconds", best);
print(inside, escapes);
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i5-8350u: Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-13, at commit `8bfcfede`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| C++ (unguarded) | as C++, and `-fcx-limited-range` |
| Python | Python 3.13.16, NumPy 2.2.5 |
| Trials | the smallest of 3, each timed inside the program |
| Sizes | n = 200, 1 000, 4 000 |

## What this does not measure

- **A tuned Mandelbrot.** The published fast programs compute eight points at
  once in vector registers and run the rows on several threads; no lane here
  does either.
- **The bitmap.** The published program packs eight points into a byte and
  writes the image; here the answer is two counts, so nothing but the complex
  arithmetic is inside the timed bracket.
- **Memory.** Time only.
