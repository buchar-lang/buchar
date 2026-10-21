<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/mandelbrot.md","benchmark":"benchmarks/cross_language/mandelbrot"} -->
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

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each grid size, on a logarithmic axis, with NumPy, the reference row, drawn apart. BUCHAR and the unguarded C++ lane are both shorter than C++ by the same length."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against grid size n, both axes logarithmic. The BUCHAR and unguarded C++ lines lie on each other, just below C++."} -->

## What `z * z + c` compiles to

BUCHAR's `z * z + c` becomes three multiplies and four additions - the two
cross products of `z * z` are equal, so the optimiser computes one and doubles
it - followed by
`abs2`'s two squares and an addition, with no branch but the escape test. The
C++ lanes compute the same product; the default lane adds the two NaN tests
after it and the two infinity tests before the escape test. With both gone, C++
and BUCHAR run at the same speed, to within a few percent.

Neither compiler packs the arithmetic into vector instructions. Each point's
iterations depend on each other, and both compilers keep the real and
imaginary parts in scalar registers; the published fast programs vectorize
across neighbouring points by hand instead, which no lane here does.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned Mandelbrot.** The published fast programs compute eight points at
  once in vector registers and run the rows on several threads; no lane here
  does either.
- **The bitmap.** The published program packs eight points into a byte and
  writes the image; here the answer is two counts, so nothing but the complex
  arithmetic is inside the timed bracket.
- **Memory.** Time only.
