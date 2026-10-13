<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR/BENCHMARK-7 - dijkstra

Specification of a closed phase. Log: `buchar-benchmark-7.md`.
Authoring rules: `docs/references/development/work_tracking_contract.md`.

The entry below is the campaign specification's, as it stood when the phase
was scheduled; the campaign's shared rules and the benchmarks still to come
remain in `docs/references/phases/buchar-benchmark.md`. The phase had no gate.

## `BUCHAR/BENCHMARK-7` - `dijkstra`: a heap in a `dynarray`, a `list` as a queue

**Measures** a hand-written binary heap over `dynarray[int, 1]` - index
arithmetic, swaps and comparisons with an unpredictable branch - and
`list[int]` growing by `append`, on a graph large enough that neither fits in
cache.

**The graph.** An `n x n` grid, node `v = r * n + c`, edges to the right and
down neighbours, undirected. Weights come from the fasta generator's linear
congruential step - `IM = 139968`, `IA = 3877`, `IC = 29573`, `seed = 42`,
`seed = (seed * IA + IC) % IM` - one step per edge, `w = 1 + seed % 100`, in
the order: for each `v` in row-major order, its right edge (if `c < n - 1`),
then its down edge (if `r < n - 1`). Each program builds the two weight arrays,
`right[v]` and `down[v]`, outside the timed bracket.

**The program.** A trial is both searches from node 0:

- **Dijkstra** with a lazy-deletion binary min-heap of `(distance, node)` in
  two parallel arrays that grow by doubling (`resize(2 * size + 1)` in
  BUCHAR); a pop whose distance exceeds the node's settled distance is
  skipped. The heap compares distances only, and a sift-down takes the left
  child on a tie. Neighbours are visited right, down, left, up.
- **Breadth-first search** over the same grid, ignoring weights, with a
  `list[int]` as the queue: `append` at the back and a head index read from
  the front, never `pop(0)`. Depths start at -1.

**The answer** is two integers: the sum of all shortest distances, and the
sum of all BFS depths.

| Lane | Source | Form |
| --- | --- | --- |
| BUCHAR | `dijkstra.bu` | heap in two `dynarray[int, 1]`, queue a `list[int]` with a head index |
| C++ | `dijkstra.cpp` | heap in two `std::vector<std::int64_t>` written by hand, not `std::priority_queue`; queue a `std::vector` with a head index |
| Python | `dijkstra.py` | heap in two lists, queue a list with a head index |
| `heapq` (reference) | `dijkstra_reference.py` | `heapq` over `(distance, node)` tuples, and `collections.deque` for the search |

**Check.** Both sums exactly. The distance sum does not depend on how ties
are broken. The reference is itself held to the BFS sum's closed form: on a
grid the depth of `(r, c)` is `r + c`, so the sum is `n^2 (n - 1)`.

**Sizes.** `n` of 100, 500 and 2000 - 10^4, 2.5 x 10^5 and 4 x 10^6 nodes; the
pure-Python lane stops at 500. At 2000 the arrays take a few hundred
megabytes, and the reference, which runs at every size, takes tens of seconds
a trial.

**Probe, answered.**

- `list.pop(0)` shifts every element: draining a list of 10^4, 10^5 and 10^6
  elements took 6.9 ms, 1.03 s and 272 s, against 0.09 ms, 1.0 ms and 3.2 ms
  for `pop()` and 1 ms at 10^6 for a head index. Python's `list.pop(0)` costs
  the same (1.03 s at 10^5), so it is the semantics of a list, not a BUCHAR
  defect. The queue keeps a head index in every lane.
- `resize` keeps a `dynarray`'s elements, and doubling amortises: 10^7 pushes
  take 0.15 s.
- Every value is an `int`, so no declaration in a hot loop names a type
  (`6-10`).

**Gate.** None. The reference is the standard library's tuned C heap, as the
original entry said, so `DG-BENCHMARK-1-A`'s rule applies unchanged.
