<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/matmul.md","benchmark":"benchmarks/cross_language/matmul"} -->
# Matrix product - a loop against `a * b`

The product of two dense `n x n` matrices, written as the same triple loop in
BUCHAR, C++ and Python, beside a second BUCHAR program that writes `a * b`
instead. Two questions: what BUCHAR makes of the loop over a `matrix`, and
whether a BUCHAR programmer should write that loop at all.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md). This one adds a
second BUCHAR lane, below.

## The program

- **The matrices** are filled by one rule,
  `fill(n, seed)[i, j] = (7i + 3j + seed) mod 10 + 1`, with seed 1 for `A`
  and 4 for `B`: the values 1 to 10, never zero.
- **The product** is one call that allocates `C` and fills it in `i-k-j`
  order: each `a[i, p]` is read once, and that multiple of row `p` of `B` is
  added to row `i` of `C`. The innermost loop walks two rows with unit stride,
  the order in which a compiler can vectorize it. A trial is one product.
- **The answer** is one integer, a weighted sum of `C`'s entries,
  `sum of C[i, j] * ((i + 2j) mod 5 + 1)`, computed after the timed trials.

| Lane | The matrices | The product |
| --- | --- | --- |
| BUCHAR | `matrix[float, n, n]` | the loop, `C` declared in the call |
| BUCHAR (operator) | `matrix[float, n, n]` | `a * b` |
| C++ | one `std::vector<double>` each, indexed `i * n + j` | the loop, `C` allocated in the call |
| Python | lists of lists | the loop |
| NumPy (reference) | arrays | `a @ b`, which calls a tuned BLAS on every core |

## The operator lane

BUCHAR multiplies two matrices with `*`. The **BUCHAR (operator)** lane is the
loop lane with `multiply`'s body replaced by `return a * b;`; everything else
is the same program. `a * b` calls a routine in BUCHAR's runtime, written in C
and compiled by clang, which allocates its result and runs the same `i-k-j`
loop, so the two BUCHAR lanes do the same work. It skips the row update for a
zero `a[i, p]`, which the loops do not; the fill has no zeros, so it skips
nothing.

## How it is checked

Every entry of `C` is a whole number no larger than `100 n`, so every product
and every partial sum is exact in a double, in whatever order it is added. A
BLAS adds in an order of its own and still gets the same bits, so every lane
must print exactly the reference's checksum. The pure-Python lane stops at
`n = 300`.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each matrix order n, on a logarithmic axis, with NumPy, the reference row, drawn apart. The two BUCHAR lanes are slower than C++ at n = 300 and faster at n = 1000; pure Python is several hundred times slower."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against n, both axes logarithmic. The compiled lanes lie close together and rise as n cubed; NumPy's line lies well below them."} -->

## Three loops, one machine code

All three compiled forms - BUCHAR's loop, the runtime's product and clang's
C++ - turn the innermost loop into the same instructions: four 4-wide vector
multiplies and four adds, 16 elements an iteration, behind one test that `C`
and `B` do not overlap. BUCHAR's bounds checks are split off that loop before
it is vectorized. Where the rows differ, it is not because the compilers
generated different code.

- **At `n = 1000`** `B` is larger than the processor's last cache and is
  read from memory once per row of `C`. Memory sets the pace, every lane runs
  within a few percent of every other, and which comes first is chance.
- **At `n = 300`** the matrices stay in cache, and both BUCHAR lanes are
  slower than C++ by the same amount. A `matrix` keeps its elements in the
  same allocation as its description, and there the first element lands 16
  bytes past a 32-byte boundary, so half of the 32-byte loads and stores span
  two cache lines. C++'s vectors happened to be 32-byte aligned. Made to start
  16 bytes later, C++ runs at the operator lane's speed.
- **At `n = 100`** the loop lane lost to where its loop landed in memory: the
  same machine code, 16 bytes further on, runs at C++'s speed. Here, too, the
  heap places small matrices differently from run to run.

The answer to the second question is the operator. It is the same loop,
compiled by clang, and it was as fast as the BUCHAR loop or faster at every
size.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned product.** A BLAS divides the matrices into blocks that fit the
  caches, rearranges them for its vector units and runs on every core. No lane
  does any of that, which is the distance between the lanes and NumPy.
- **Allocation.** Every lane allocates `C` inside the timed call, so the
  figures include it, but nothing here compares allocators.
- **Memory.** Time only.
