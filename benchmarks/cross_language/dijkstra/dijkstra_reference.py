#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Shortest paths and breadth-first search over heapq and deque - the reference row.

THIS IS THE REFERENCE ROW, NOT A LANE. It runs dijkstra.py's two searches on
dijkstra.py's grid, but over the standard library's tuned containers: heapq,
whose push and pop are C, over (distance, node) tuples, and
collections.deque with popleft for the breadth-first queue. That is how a
Python programmer writes both searches, and its time says where the library
stands. The driver never ranks it with the lanes. Its other job is
correctness: every lane's two sums are compared with these
(DG-BENCHMARK-1-A).

THE SAME ANSWER, NOT THE SAME HEAP. heapq breaks a tie between two equal
distances by the node, the lanes' heap by position, so the two pop equal
distances in different orders. Neither sum depends on that order: a node's
shortest distance is unique, and so is its breadth-first depth.

Usage: dijkstra_reference.py <n> <trials>
Prints what dijkstra.py prints.
"""

import collections
import heapq
import math
import sys
import time

INFINITY = 1 << 62


def build_weights(n):
    right = [0] * (n * n)
    down = [0] * (n * n)
    seed = 42
    for r in range(n):
        for c in range(n):
            v = r * n + c
            if c < n - 1:
                seed = (seed * 3877 + 29573) % 139968
                right[v] = 1 + seed % 100
            if r < n - 1:
                seed = (seed * 3877 + 29573) % 139968
                down[v] = 1 + seed % 100
    return right, down


def dijkstra(right, down, n):
    push = heapq.heappush
    pop = heapq.heappop
    dist = [INFINITY] * (n * n)
    dist[0] = 0
    heap = [(0, 0)]
    while heap:
        d, u = pop(heap)
        if d > dist[u]:
            continue
        r, c = divmod(u, n)
        if c < n - 1:
            nd = d + right[u]
            if nd < dist[u + 1]:
                dist[u + 1] = nd
                push(heap, (nd, u + 1))
        if r < n - 1:
            nd = d + down[u]
            if nd < dist[u + n]:
                dist[u + n] = nd
                push(heap, (nd, u + n))
        if c > 0:
            nd = d + right[u - 1]
            if nd < dist[u - 1]:
                dist[u - 1] = nd
                push(heap, (nd, u - 1))
        if r > 0:
            nd = d + down[u - n]
            if nd < dist[u - n]:
                dist[u - n] = nd
                push(heap, (nd, u - n))
    return sum(dist)


def breadth_first(n):
    depth = [-1] * (n * n)
    depth[0] = 0
    queue = collections.deque([0])
    while queue:
        u = queue.popleft()
        r, c = divmod(u, n)
        if c < n - 1 and depth[u + 1] == -1:
            depth[u + 1] = depth[u] + 1
            queue.append(u + 1)
        if r < n - 1 and depth[u + n] == -1:
            depth[u + n] = depth[u] + 1
            queue.append(u + n)
        if c > 0 and depth[u - 1] == -1:
            depth[u - 1] = depth[u] + 1
            queue.append(u - 1)
        if r > 0 and depth[u - n] == -1:
            depth[u - n] = depth[u] + 1
            queue.append(u - n)
    return sum(depth)


def main():
    n = int(sys.argv[1])
    trials = int(sys.argv[2])
    right, down = build_weights(n)
    best = math.inf
    distances = 0
    depths = 0
    for _ in range(trials):
        started = time.perf_counter()
        distances = dijkstra(right, down, n)
        depths = breadth_first(n)
        best = min(best, time.perf_counter() - started)
    print("seconds %.6g" % best)
    print(distances, depths)


if __name__ == "__main__":
    main()
