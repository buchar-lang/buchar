<!-- Generated file. Do not edit directly. -->
<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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

| n | BUCHAR | C++ | Python | heapq (reference) |
| ---: | ---: | ---: | ---: | ---: |
| 100 | 1.68 ms (1.7x) | 980 µs | 30.9 ms (32x) | 17.6 ms |
| 500 | 45.4 ms (1.5x) | 29.9 ms | 1.21 s (41x) | 570 ms |
| 2 000 | 962 ms (1.5x) | 653 ms | skipped | 12.7 s |

Smallest of 3 trials. The ratio in brackets is to C++. heapq is the reference row: a tuned library, shown for where tuned code stands, and not ranked with the lanes.

![Each lane's time relative to C++ at each grid side n, on a logarithmic axis, with heapq, the reference row, drawn apart. BUCHAR takes about one and a half times C++'s time; pure Python takes 30 to 40 times.](../../../../../benchmarks/cross_language/dijkstra/content/ratio.svg)

*Figure 1.* Each lane's time relative to C++ at each grid side n, on a logarithmic axis, with heapq, the reference row, drawn apart. BUCHAR takes about one and a half times C++'s time; pure Python takes 30 to 40 times.

![Seconds against n, both axes logarithmic. Every line rises with the n^2 nodes of the grid; heapq lies between the compiled lanes and pure Python.](../../../../../benchmarks/cross_language/dijkstra/content/seconds.svg)

*Figure 2.* Seconds against n, both axes logarithmic. Every line rises with the n^2 nodes of the grid; heapq lies between the compiled lanes and pure Python.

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

```buchar
# dijkstra.bu - shortest paths and breadth-first search on a grid, the BUCHAR
# lane.
#
# ONE PROGRAM, SEVERAL LANGUAGES. dijkstra.cpp, dijkstra.py and this file are
# the same two searches, loop for loop; dijkstra.py's docstring describes the
# grid, the searches and the answer. The heap is two `dynarray[int, 1]` that
# grow by `resize`, passed with its size by `ref`; the breadth-first queue is
# a `list[int]` that grows by `append` and is read through a head index.
#
# Usage: dijkstra.exe <n> <trials>
# Prints `seconds <smallest trial>`, then the two sums.

let INFINITY: int = 4611686018427387904;

def build_weights(n: int, ref right: dynarray[int, 1],
                  ref down: dynarray[int, 1]) -> void:
    var seed: int = 42;
    for r in range(n):
        for c in range(n):
            let v: int = r * n + c;
            if c < n - 1:
                seed = (seed * 3877 + 29573) % 139968;
                right[v] = 1 + seed % 100;
            ::
            if r < n - 1:
                seed = (seed * 3877 + 29573) % 139968;
                down[v] = 1 + seed % 100;
            ::
        ::
    ::
::

def heap_push(ref heap_dist: dynarray[int, 1], ref heap_node: dynarray[int, 1],
              ref size: int, d: int, v: int) -> void:
    if size == heap_dist.dimensions(0):
        heap_dist.resize(2 * size + 1);
        heap_node.resize(2 * size + 1);
    ::
    var i: int = size;
    while i > 0:
        let parent: int = (i - 1) shr 1;
        if heap_dist[parent] <= d:
            break;
        ::
        heap_dist[i] = heap_dist[parent];
        heap_node[i] = heap_node[parent];
        i = parent;
    ::
    heap_dist[i] = d;
    heap_node[i] = v;
    size += 1;
::

def heap_pop(ref heap_dist: dynarray[int, 1], ref heap_node: dynarray[int, 1],
             ref size: int) -> void:
    size -= 1;
    let last_dist: int = heap_dist[size];
    let last_node: int = heap_node[size];
    var i: int = 0;
    while true:
        var child: int = 2 * i + 1;
        if child >= size:
            break;
        ::
        if child + 1 < size:
            if heap_dist[child + 1] < heap_dist[child]:
                child += 1;
            ::
        ::
        if heap_dist[child] >= last_dist:
            break;
        ::
        heap_dist[i] = heap_dist[child];
        heap_node[i] = heap_node[child];
        i = child;
    ::
    heap_dist[i] = last_dist;
    heap_node[i] = last_node;
::

def dijkstra(right: dynarray[int, 1], down: dynarray[int, 1], n: int) -> int:
    var dist: dynarray[int, n * n];
    for v in range(n * n):
        dist[v] = INFINITY;
    ::
    var heap_dist: dynarray[int, 0];
    var heap_node: dynarray[int, 0];
    var size: int = 0;
    dist[0] = 0;
    heap_push(ref heap_dist, ref heap_node, ref size, 0, 0);
    while size > 0:
        let d: int = heap_dist[0];
        let u: int = heap_node[0];
        heap_pop(ref heap_dist, ref heap_node, ref size);
        if d > dist[u]:
            continue;
        ::
        let r: int = u // n;
        let c: int = u % n;
        if c < n - 1:
            let nd: int = d + right[u];
            if nd < dist[u + 1]:
                dist[u + 1] = nd;
                heap_push(ref heap_dist, ref heap_node, ref size, nd, u + 1);
            ::
        ::
        if r < n - 1:
            let nd: int = d + down[u];
            if nd < dist[u + n]:
                dist[u + n] = nd;
                heap_push(ref heap_dist, ref heap_node, ref size, nd, u + n);
            ::
        ::
        if c > 0:
            let nd: int = d + right[u - 1];
            if nd < dist[u - 1]:
                dist[u - 1] = nd;
                heap_push(ref heap_dist, ref heap_node, ref size, nd, u - 1);
            ::
        ::
        if r > 0:
            let nd: int = d + down[u - n];
            if nd < dist[u - n]:
                dist[u - n] = nd;
                heap_push(ref heap_dist, ref heap_node, ref size, nd, u - n);
            ::
        ::
    ::
    var total: int = 0;
    for v in range(n * n):
        total += dist[v];
    ::
    return total;
::

def breadth_first(n: int) -> int:
    var depth: dynarray[int, n * n];
    for v in range(n * n):
        depth[v] = -1;
    ::
    var queue: list[int];
    depth[0] = 0;
    queue.append(0);
    var head: int = 0;
    while head < queue.len:
        let u: int = queue[head];
        head += 1;
        let r: int = u // n;
        let c: int = u % n;
        if c < n - 1:
            if depth[u + 1] == -1:
                depth[u + 1] = depth[u] + 1;
                queue.append(u + 1);
            ::
        ::
        if r < n - 1:
            if depth[u + n] == -1:
                depth[u + n] = depth[u] + 1;
                queue.append(u + n);
            ::
        ::
        if c > 0:
            if depth[u - 1] == -1:
                depth[u - 1] = depth[u] + 1;
                queue.append(u - 1);
            ::
        ::
        if r > 0:
            if depth[u - n] == -1:
                depth[u - n] = depth[u] + 1;
                queue.append(u - n);
            ::
        ::
    ::
    var total: int = 0;
    for v in range(n * n):
        total += depth[v];
    ::
    return total;
::

let n: int = int(argv(1));
let trials: int = int(argv(2));
var right: dynarray[int, n * n];
var down: dynarray[int, n * n];
build_weights(n, ref right, ref down);
var best: float = 1.0e300;
var distances: int = 0;
var depths: int = 0;
for trial in range(trials):
    let started: float = now();
    distances = dijkstra(right, down, n);
    depths = breadth_first(n);
    best = min(best, now() - started);
::
print("seconds", best);
print(distances, depths);
```

## Recorded with

| Recorded with | |
| --- | --- |
| Machine | i5-8350u: Intel(R) Core(TM) i5-8350U CPU @ 1.70GHz |
| Operating system | Windows-10-10.0.19045-SP0 |
| Recorded | 2026-10-13, at commit `06afaa0d`, with uncommitted changes |
| BUCHAR | 0.1.0 on LLVM 22.1.8, `-O 2`, CPU baseline x86-64-v3 (llvm-mingw-release-dev-win) |
| C++ | clang version 22.1.8, `-O2 -std=c++17 -march=x86-64-v3 -ffp-contract=off -static` |
| Python | Python 3.13.16 |
| Trials | the smallest of 3, each timed inside the program |
| Sizes | n = 100, 500, 2 000 |

## What this does not measure

- **A tuned shortest-path search.** A heap with decrease-key, a radix heap
  for small integer weights, or a search from both ends would each beat a
  heap with stale entries, and no lane uses one.
- **The C++ standard library's heap.** `std::priority_queue` would compare a
  library's heap with a hand-written one.
- **Memory.** Time only. At `n = 2000` the arrays take a few hundred megabytes.
