// =============================================
// File: benchmarks\cross_language\dijkstra\dijkstra.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// dijkstra.cpp - shortest paths and breadth-first search on a grid, the C++
// lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. dijkstra.bu, dijkstra.py and this file are
// the same two searches, loop for loop; dijkstra.py's docstring describes the
// grid, the searches and the answer. The heap is two std::vector<std::int64_t>
// written by hand, not std::priority_queue, that grow by resize, passed with
// its size by reference; the breadth-first queue is a std::vector that grows
// by push_back and is read through a head index.
//
// Usage: dijkstra <n> <trials>
// Prints `seconds <smallest trial>`, then the two sums.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

namespace {

using array = std::vector<std::int64_t>;

constexpr std::int64_t INFINITY_DISTANCE = std::int64_t(1) << 62;

void build_weights(std::int64_t n, array &right, array &down) {
  std::int64_t seed = 42;
  for (std::int64_t r = 0; r < n; ++r)
    for (std::int64_t c = 0; c < n; ++c) {
      const std::int64_t v = r * n + c;
      if (c < n - 1) {
        seed = (seed * 3877 + 29573) % 139968;
        right[v] = 1 + seed % 100;
      }
      if (r < n - 1) {
        seed = (seed * 3877 + 29573) % 139968;
        down[v] = 1 + seed % 100;
      }
    }
}

void heap_push(array &heap_dist, array &heap_node, std::int64_t &size,
               std::int64_t d, std::int64_t v) {
  if (size == std::int64_t(heap_dist.size())) {
    heap_dist.resize(2 * size + 1);
    heap_node.resize(2 * size + 1);
  }
  std::int64_t i = size;
  while (i > 0) {
    const std::int64_t parent = (i - 1) >> 1;
    if (heap_dist[parent] <= d)
      break;
    heap_dist[i] = heap_dist[parent];
    heap_node[i] = heap_node[parent];
    i = parent;
  }
  heap_dist[i] = d;
  heap_node[i] = v;
  size += 1;
}

void heap_pop(array &heap_dist, array &heap_node, std::int64_t &size) {
  size -= 1;
  const std::int64_t last_dist = heap_dist[size];
  const std::int64_t last_node = heap_node[size];
  std::int64_t i = 0;
  while (true) {
    std::int64_t child = 2 * i + 1;
    if (child >= size)
      break;
    if (child + 1 < size) {
      if (heap_dist[child + 1] < heap_dist[child])
        child += 1;
    }
    if (heap_dist[child] >= last_dist)
      break;
    heap_dist[i] = heap_dist[child];
    heap_node[i] = heap_node[child];
    i = child;
  }
  heap_dist[i] = last_dist;
  heap_node[i] = last_node;
}

std::int64_t dijkstra(const array &right, const array &down, std::int64_t n) {
  array dist(n * n, INFINITY_DISTANCE);
  array heap_dist;
  array heap_node;
  std::int64_t size = 0;
  dist[0] = 0;
  heap_push(heap_dist, heap_node, size, 0, 0);
  while (size > 0) {
    const std::int64_t d = heap_dist[0];
    const std::int64_t u = heap_node[0];
    heap_pop(heap_dist, heap_node, size);
    if (d > dist[u])
      continue;
    const std::int64_t r = u / n;
    const std::int64_t c = u % n;
    if (c < n - 1) {
      const std::int64_t nd = d + right[u];
      if (nd < dist[u + 1]) {
        dist[u + 1] = nd;
        heap_push(heap_dist, heap_node, size, nd, u + 1);
      }
    }
    if (r < n - 1) {
      const std::int64_t nd = d + down[u];
      if (nd < dist[u + n]) {
        dist[u + n] = nd;
        heap_push(heap_dist, heap_node, size, nd, u + n);
      }
    }
    if (c > 0) {
      const std::int64_t nd = d + right[u - 1];
      if (nd < dist[u - 1]) {
        dist[u - 1] = nd;
        heap_push(heap_dist, heap_node, size, nd, u - 1);
      }
    }
    if (r > 0) {
      const std::int64_t nd = d + down[u - n];
      if (nd < dist[u - n]) {
        dist[u - n] = nd;
        heap_push(heap_dist, heap_node, size, nd, u - n);
      }
    }
  }
  std::int64_t total = 0;
  for (std::int64_t v = 0; v < n * n; ++v)
    total += dist[v];
  return total;
}

std::int64_t breadth_first(std::int64_t n) {
  array depth(n * n, -1);
  array queue;
  depth[0] = 0;
  queue.push_back(0);
  std::int64_t head = 0;
  while (head < std::int64_t(queue.size())) {
    const std::int64_t u = queue[head];
    head += 1;
    const std::int64_t r = u / n;
    const std::int64_t c = u % n;
    if (c < n - 1) {
      if (depth[u + 1] == -1) {
        depth[u + 1] = depth[u] + 1;
        queue.push_back(u + 1);
      }
    }
    if (r < n - 1) {
      if (depth[u + n] == -1) {
        depth[u + n] = depth[u] + 1;
        queue.push_back(u + n);
      }
    }
    if (c > 0) {
      if (depth[u - 1] == -1) {
        depth[u - 1] = depth[u] + 1;
        queue.push_back(u - 1);
      }
    }
    if (r > 0) {
      if (depth[u - n] == -1) {
        depth[u - n] = depth[u] + 1;
        queue.push_back(u - n);
      }
    }
  }
  std::int64_t total = 0;
  for (std::int64_t v = 0; v < n * n; ++v)
    total += depth[v];
  return total;
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: dijkstra <n> <trials>\n");
    return 2;
  }
  const std::int64_t n = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  array right(n * n);
  array down(n * n);
  build_weights(n, right, down);
  double best = HUGE_VAL;
  std::int64_t distances = 0;
  std::int64_t depths = 0;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    distances = dijkstra(right, down, n);
    depths = breadth_first(n);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  std::printf("%lld %lld\n", static_cast<long long>(distances),
              static_cast<long long>(depths));
  return 0;
}
