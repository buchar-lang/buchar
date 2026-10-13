<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

<!-- snippet-doc {"output":"../../../benchmarks/cross_language/dijkstra.md","benchmark":"benchmarks/cross_language/dijkstra"} -->
# Dijkstra - a heap in an array, a list as a queue

Shortest paths and breadth-first search on a weighted grid, written as the
same program in BUCHAR, C++ and Python. The question: how fast BUCHAR runs a
hand-written binary heap - index arithmetic, moves and comparisons whose
outcome the data decides - and a list that grows by `append`, on a graph
too large for the cache.

The rules every benchmark here keeps are on
[How the cross-language benchmarks are measured](method.md).

## The program

- **The grid** has `n x n` nodes, each joined to its right and lower
  neighbours. Each edge weighs between 1 and 100, taken from the Benchmarks
  Game fasta generator's random sequence, one number per edge in row order.
  The weights are built before the timed trials.
- **A trial** runs two searches from one corner. **Dijkstra's algorithm**
  keeps a binary heap of distances and nodes in two arrays that double when
  full; a node is pushed again whenever its distance improves, and a stale
  entry is skipped when it is popped. **Breadth-first search** ignores the
  weights; its queue grows at the back and is read from the front through an
  index, never shifted.
- **The answer** is two integers: the sum of every node's shortest distance
  and the sum of every node's breadth-first depth.

| Lane | The heap | The queue |
| --- | --- | --- |
| BUCHAR | two `dynarray[int, 1]` grown by `resize` | a `list[int]` grown by `append` |
| C++ | two `std::vector<std::int64_t>`, written by hand rather than `std::priority_queue` | a `std::vector` grown by `push_back` |
| Python | two lists | a list grown by `append` |
| `heapq` (reference) | `heapq` over `(distance, node)` pairs | `collections.deque` |

## How it is checked

Both sums must equal the reference's exactly. A node's shortest distance does
not depend on the order in which a heap returns equal distances, so the
reference's heap and the lanes' agree although they break ties differently.
The reference is checked in turn against a closed form: on a grid the depth
of row `r`, column `c` is `r + c`, so the depths sum to `n^2 (n - 1)`. The
pure-Python lane stops at `n = 500`.

## Results

<!-- benchmark-table {"file":"content/results.md"} -->

<!-- benchmark-figure {"file":"content/ratio.svg","caption":"Each lane's time relative to C++ at each grid side n, on a logarithmic axis, with heapq, the reference row, drawn apart. BUCHAR takes about one and a half times C++'s time; pure Python takes 30 to 40 times."} -->

<!-- benchmark-figure {"file":"content/seconds.svg","caption":"Seconds against n, both axes logarithmic. Every line rises with the n^2 nodes of the grid; heapq lies between the compiled lanes and pure Python."} -->

At `n = 100` a trial takes one or two milliseconds, too short for the
processor's clock to settle, and BUCHAR's ratio to C++ varies between 1.4 and
1.9 from one run to the next. The larger sizes repeat to within a few
percent.

## Where the time goes

Dijkstra's algorithm takes nine tenths of each trial and almost all of the
difference.

- **A quarter of C++'s time is bounds checking.** A heap's indices are
  computed from the data - a parent, a child, the node just popped - so no
  analysis can prove them in range, and BUCHAR checks every one. C++ written
  with the same check runs 1.25 times slower than the C++ lane. That is the
  cost of the guarantee rather than of the code generated.
- **A tenth is inlining.** C++ inlines both heap functions into the search;
  BUCHAR keeps them as calls, so the heap's size stays in memory and is
  reloaded on every step down the heap. The same BUCHAR program built with
  `--lto=full`, where the linker sees that nothing outside the program calls
  them, recovers that tenth.

Breadth-first search is the other tenth of the trial. In BUCHAR, every
`append` is a call into the runtime, and after a call the loop reloads and
rechecks the other array it uses, so BUCHAR's search takes 1.25 to 1.4 times
C++'s. With a `dynarray` sized in advance as its queue, the search runs as
fast as C++'s or faster.

## The BUCHAR lane

<!-- benchmark-source {"lane":"BUCHAR"} -->

## Recorded with

<!-- benchmark-provenance {} -->

## What this does not measure

- **A tuned shortest-path search.** A heap with decrease-key, a radix heap
  for small integer weights, or a search from both ends would each beat a
  heap with stale entries, and no lane uses one.
- **The C++ standard library's heap.** `std::priority_queue` would compare a
  library's heap with a hand-written one.
- **Memory.** Time only. At `n = 2000` the arrays take a few hundred megabytes.
