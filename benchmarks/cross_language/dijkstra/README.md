<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Dijkstra - one program, three languages, a heap and a queue

Shortest paths and breadth-first search on a weighted grid, written as the same
program in BUCHAR, C++ and Python. The question: how fast BUCHAR runs a
hand-written binary heap over `dynarray[int, ..]` - index arithmetic, moves and
comparisons whose branch the data decides - and a `list[int]` that grows by
`append`, on a graph that does not fit in cache.

```powershell
python benchmarks/cross_language/dijkstra/run.py --build dev
python benchmarks/cross_language/dijkstra/run.py --build dev --sizes 100,500
python benchmarks/cross_language/dijkstra/run.py --build dev --json r.json
```

The conventions every cross-language benchmark keeps - the clock inside each
program, the smallest of several trials, one LLVM for both compiled lanes,
every answer checked - are in [the directory's README](../README.md).

## The program

`dijkstra.py` is the readable statement of it; the other lanes follow it line
for line.

- **The grid** has `n x n` nodes, `v = r * n + c`, each joined to its right
  and lower neighbours. Each edge's weight is `1 + seed % 100`, one step of
  the fasta generator's linear congruential sequence per edge
  (`seed = (seed * 3877 + 29573) % 139968`, from 42), taken in row-major order,
  right edge before down edge. The weights are built before the timed trials.
- **A trial** runs both searches from node 0, each allocating its own arrays.
  **Dijkstra** keeps a binary min-heap of `(distance, node)` in two parallel
  arrays that grow to `2 * size + 1` when full, pushes a node again whenever
  its distance improves, and skips a popped pair whose distance is stale. The
  heap compares distances only; a sift moves a hole rather than swapping, and
  a sift-down takes the left child on a tie. Neighbours are visited right,
  down, left, up. **Breadth-first search** ignores the weights; its queue
  grows at the back and is read through a head index, never shifted.
- **The answer** is two integers: the sum of every node's shortest distance,
  and the sum of every node's breadth-first depth.

| Lane | The heap | The queue |
| --- | --- | --- |
| `dijkstra.bu` | two `dynarray[int, ..]` grown by `resize`, with the size, passed by `ref` | a `list[int]` grown by `append`, and a head index |
| `dijkstra.cpp` | two `std::vector<std::int64_t>` grown by `resize`, written by hand rather than `std::priority_queue` | a `std::vector` grown by `push_back`, and a head index |
| `dijkstra.py` | two lists grown by `extend` | a list grown by `append`, and a head index |
| `dijkstra_reference.py` | the reference row: `heapq` over `(distance, node)` tuples | `collections.deque` with `popleft` |

Every test that guards a subscript is nested rather than joined by `and`,
because BUCHAR's `and` evaluates both of its operands, and `c < n - 1 and
depth[u + 1] == -1` would read past the last node. The other lanes nest the
same tests, so each compiles the same branches.

No lane drains its queue with `pop(0)`. A list's front removal shifts every
element: draining 10^5 elements that way took 1.03 s in BUCHAR and in Python
alike, and 10^6 took 272 s in BUCHAR, where a head index read 10^6 in 1 ms.
That is the semantics of a list, not a defect.

## How it is checked

Both sums exactly, against `heapq`'s. A node's shortest distance is unique, so
the distance sum does not depend on how a heap breaks ties - `heapq` breaks
them by node, the lanes' heap by position. The reference is itself held to the
depth sum's closed form: on a grid the depth of `(r, c)` is `r + c`, so the sum
is `n^2 (n - 1)`, and `run.py` refuses a reference that prints anything else.
The pure-Python lane stops at `--python-max-size` (500).

The reference is the standard library's: `heapq`'s push and pop are C, and
`deque` is the queue the documentation recommends. Writing `u // n` and `u % n`
for `divmod`, or calling `heapq.heappush` without binding it to a local name,
moved its time by no more than run-to-run noise, 4%.

## Results

The recorded results - the table, the figures and the record that produced them -
are on [the benchmark's page](../../../docs/languages/buchar/benchmarks/cross_language/dijkstra.md).
`run.py --record <machine>` writes the record, `results/<machine>.json`, and
`benchmarks/generate_content.py` draws the page's tables and figures from it.
This README keeps no copy, so each number has one source.

At `n = 100` a trial takes one to two milliseconds, too short for the
processor's clock to settle: six repeated runs of three trials each on the
i5-8350U put BUCHAR at 1.42x to 1.92x C++. On the i7-10700, two consecutive
`--record` runs of one build gave 1.75x and 1.21x, where 15 interleaved rounds
of that build all lay within 4% of 0.82 ms. The larger sizes repeat to within a
few percent.

## What the gap is made of

Dijkstra is nine tenths of a trial and nearly all of the gap. Timed alone,
smallest of 30 trials at `n = 300` and of 3 at `n = 2000`, three rounds each,
on the i5-8350U before `BUCHAR/6-13` and `BUCLE/OPT-6`, as a ratio to the C++
lane:

| Variant | n = 300 | n = 2000 |
| --- | ---: | ---: |
| C++, the lane | 1.00 | 1.00 |
| C++, the two heap functions kept out of line | 1.03 | 1.02 |
| C++, every subscript checked as BUCHAR checks it | 1.26 | 1.25 |
| C++, both | 1.32 | 1.29 |
| BUCHAR, the lane | 1.51 | 1.48 |
| BUCHAR's own IR, the program's functions made `internal` | 1.37 | 1.33 |
| the same, the two heap functions forced inline | 1.34 | 1.32 |

**A quarter is the range checks.** A heap's subscripts are computed from the
data - `parent`, `child`, the node popped - so nothing can prove them in range,
and BUCHAR checks every one: the checks 6-6 and 6-8 remove from counted loops
have no counted loop to be removed from here. C++ written with the same check, an
unsigned compare and a trap, loses 25% to it. That is the price of the
guarantee, not code generation.

**Linkage was a tenth, and is gone.** Until `BUCLE/OPT-6` every function of
a program module had external linkage, so LLVM could not treat `heap_pop`,
called once, as a local function with one caller. It stayed a call, and `size`
stayed behind its `ref`, reloaded on every step of the sift-down. On the
i5-8350U, marking the program's functions internal in its own IR and
rebuilding with clang recovered 1.48x to 1.33x at `n = 2000`, and `--lto=full`
the same. A program's functions other than `main` are now internal, and
`heap_pop` is inlined into `main`. `heap_push`, called five times, stays a call,
a local symbol the profiler still names. On the i7-10700 the gain is a twentieth:
0.599 s to 0.567 s at `n = 2000`, smallest of five interleaved rounds, which is
what `--lto=full` gave the unchanged compiler (0.564 s). `6-13`'s list had
already taken part of the gap.

The rest, about 5%, is the check's form: BUCHAR compares an index with both
zero and the extent, where the C++ variant makes one unsigned compare.

**Breadth-first search no longer pays for the list.** Its share of a trial is
a tenth. Before `BUCHAR/6-13`, `append` was a call into the runtime that LLVM
kept out of line. The loop also lost 6-3's hoisting, because the header
allowlist refused any method call. So after every append the loop reloaded the
`depth` array's header and checked it again. Since `6-13` the growth is a cold
function apart, an `int` is appended by a typed store into the slot the list
hands back, an `append` of a value that holds no collection leaves the loop's
headers hoisted, and the list's own counts carry the `dynarray` header's alias
tag. Timed alone on the i7-10700, smallest of 20 trials over five interleaved
rounds, as a ratio to the C++ lane:

| Queue | n = 250 | n = 1000 | n = 2000 |
| --- | ---: | ---: | ---: |
| `list[int]`, before `6-13` | 1.04 | 1.47 | 1.49 |
| `list[int]` | 0.69 | 1.07 | 1.05 |
| `dynarray[int, ..]` sized `n * n` in advance | 0.58 | 0.79 | 0.83 |

The list now costs what C++'s `vector::push_back` costs, within a few percent.
A queue sized in advance stays faster in both languages, because it has no
capacity to test and no length to store.

## Layout

| File | What it is |
| --- | --- |
| `dijkstra.py` | the program, and the pure-Python lane |
| `dijkstra.bu` | the BUCHAR lane |
| `dijkstra.cpp` | the C++ lane |
| `dijkstra_reference.py` | the reference row, `heapq` and `deque` |
| `run.py` | builds, runs, checks and tabulates, on `../driver.py` |

## What this does not measure

- **A tuned shortest-path search.** A decrease-key heap, a radix heap for
  small integer weights, or a bidirectional search would each beat the lazy
  heap; no lane uses one.
- **The standard containers of C++.** `std::priority_queue` is not used, so
  that the C++ lane runs BUCHAR's heap; it would compare a library's heap with
  a hand-written one.
- **Memory.** Time only. At `n = 2000` the arrays take a few hundred megabytes.
