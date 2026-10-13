#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Shortest paths and breadth-first search on a grid - the Python lane.

ONE PROGRAM, SEVERAL LANGUAGES. dijkstra.bu, dijkstra.cpp and this file are
the same two searches, loop for loop, so the figure measures how each language
executes them. dijkstra_reference.py runs the same searches over heapq and
collections.deque, a labelled reference row.

THE GRAPH. An n x n grid; node v = r * n + c has an undirected edge to its
right neighbour and to the one below it. The weights come from the fasta
generator's linear congruential step,

    seed = (seed * 3877 + 29573) % 139968,    seed starting at 42,

one step per edge, w = 1 + seed % 100, taken for each v in row-major order:
its right edge if c < n - 1, then its down edge if r < n - 1. right[v] and
down[v] hold them. They are built before the timed trials.

A TRIAL is both searches from node 0, each allocating its own arrays.

- Dijkstra keeps a binary min-heap of (distance, node) pairs in two parallel
  arrays, which grow to 2 * size + 1 entries when full. A node's distance is
  pushed again whenever it improves, and a popped pair whose distance exceeds
  the node's settled distance is skipped (lazy deletion). The heap compares
  distances only; a sift-down takes the left child on a tie. Neighbours are
  visited right, down, left, up.
- Breadth-first search ignores the weights. Its queue is a list that grows by
  append and is read from the front through a head index; nothing is ever
  removed from it. Depths start at -1, meaning unvisited.

Every test that guards a subscript is nested rather than joined by `and`,
because BUCHAR's `and` evaluates both of its operands; the other lanes follow
it so that each compiles the same branches.

THE ANSWER is two integers: the sum of every node's shortest distance, and
the sum of every node's breadth-first depth. Both are exact. The distance sum
does not depend on how the heap breaks ties, and on a grid the depth of
(r, c) is r + c, so the depth sum is n^2 (n - 1).

Usage: dijkstra.py <n> <trials>
Prints `seconds <smallest trial>`, then the two sums.
"""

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


def heap_push(heap_dist, heap_node, size, d, v):
    if size == len(heap_dist):
        heap_dist.extend([0] * (size + 1))
        heap_node.extend([0] * (size + 1))
    i = size
    while i > 0:
        parent = (i - 1) >> 1
        if heap_dist[parent] <= d:
            break
        heap_dist[i] = heap_dist[parent]
        heap_node[i] = heap_node[parent]
        i = parent
    heap_dist[i] = d
    heap_node[i] = v
    return size + 1


def heap_pop(heap_dist, heap_node, size):
    size -= 1
    last_dist = heap_dist[size]
    last_node = heap_node[size]
    i = 0
    while True:
        child = 2 * i + 1
        if child >= size:
            break
        if child + 1 < size:
            if heap_dist[child + 1] < heap_dist[child]:
                child += 1
        if heap_dist[child] >= last_dist:
            break
        heap_dist[i] = heap_dist[child]
        heap_node[i] = heap_node[child]
        i = child
    heap_dist[i] = last_dist
    heap_node[i] = last_node
    return size


def dijkstra(right, down, n):
    dist = [INFINITY] * (n * n)
    heap_dist = []
    heap_node = []
    dist[0] = 0
    size = heap_push(heap_dist, heap_node, 0, 0, 0)
    while size > 0:
        d = heap_dist[0]
        u = heap_node[0]
        size = heap_pop(heap_dist, heap_node, size)
        if d > dist[u]:
            continue
        r = u // n
        c = u % n
        if c < n - 1:
            nd = d + right[u]
            if nd < dist[u + 1]:
                dist[u + 1] = nd
                size = heap_push(heap_dist, heap_node, size, nd, u + 1)
        if r < n - 1:
            nd = d + down[u]
            if nd < dist[u + n]:
                dist[u + n] = nd
                size = heap_push(heap_dist, heap_node, size, nd, u + n)
        if c > 0:
            nd = d + right[u - 1]
            if nd < dist[u - 1]:
                dist[u - 1] = nd
                size = heap_push(heap_dist, heap_node, size, nd, u - 1)
        if r > 0:
            nd = d + down[u - n]
            if nd < dist[u - n]:
                dist[u - n] = nd
                size = heap_push(heap_dist, heap_node, size, nd, u - n)
    total = 0
    for v in range(n * n):
        total += dist[v]
    return total


def breadth_first(n):
    depth = [-1] * (n * n)
    queue = []
    depth[0] = 0
    queue.append(0)
    head = 0
    while head < len(queue):
        u = queue[head]
        head += 1
        r = u // n
        c = u % n
        if c < n - 1:
            if depth[u + 1] == -1:
                depth[u + 1] = depth[u] + 1
                queue.append(u + 1)
        if r < n - 1:
            if depth[u + n] == -1:
                depth[u + n] = depth[u] + 1
                queue.append(u + n)
        if c > 0:
            if depth[u - 1] == -1:
                depth[u - 1] = depth[u] + 1
                queue.append(u - 1)
        if r > 0:
            if depth[u - n] == -1:
                depth[u - n] = depth[u] + 1
                queue.append(u - n)
    total = 0
    for v in range(n * n):
        total += depth[v]
    return total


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
