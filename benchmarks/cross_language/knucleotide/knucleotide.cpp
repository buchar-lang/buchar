// =============================================
// File: benchmarks\cross_language\knucleotide\knucleotide.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

// knucleotide.cpp - k-mer frequency tables over a DNA sequence, the C++ lane.
//
// ONE PROGRAM, SEVERAL LANGUAGES. knucleotide.bu, knucleotide.py and this file
// are the same algorithm, loop for loop; knucleotide.py's docstring describes
// it. A table is std::unordered_map<std::string, std::int64_t> and a k-mer a
// substr, the ordinary C++ form; `++counts[key]` is C++'s insert-or-increment.
// No packed integer key, no custom hash, no reserve: the figure is meant to
// measure the language's own hash table and strings.
//
// Usage: knucleotide <length> <trials> < sequence.txt
// Reads <length> bases as lines on stdin, then prints `seconds <smallest
// trial>` and the report, one integer a line.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>

namespace {

using table = std::unordered_map<std::string, std::int64_t>;

const std::string BASES = "ACGT";

table count(const std::string &seq, std::int64_t k) {
  table counts;
  for (std::int64_t i = 0; i < std::int64_t(seq.size()) - k + 1; ++i)
    ++counts[seq.substr(i, k)];
  return counts;
}

std::int64_t lookup(const table &counts, const std::string &key) {
  const auto found = counts.find(key);
  return found == counts.end() ? 0 : found->second;
}

std::vector<std::int64_t> tally(const std::string &seq) {
  const std::vector<std::int64_t> lengths{1, 2, 3, 4, 6, 12, 18};
  const std::vector<std::string> queries{"GGT", "GGTA", "GGTATT",
                                         "GGTATTTTAATT", "GGTATTTTAATTTATAGT"};
  std::vector<std::int64_t> report;
  for (const std::int64_t k : lengths) {
    const table counts = count(seq, k);
    report.push_back(counts.size());
    if (k == 1)
      for (int a = 0; a < 4; ++a)
        report.push_back(lookup(counts, BASES.substr(a, 1)));
    if (k == 2)
      for (int a = 0; a < 4; ++a)
        for (int b = 0; b < 4; ++b)
          report.push_back(
              lookup(counts, BASES.substr(a, 1) + BASES.substr(b, 1)));
    for (const std::string &q : queries)
      if (std::int64_t(q.size()) == k)
        report.push_back(lookup(counts, q));
  }
  return report;
}

} // namespace

int main(int argc, char **argv) {
  if (argc < 3) {
    std::fprintf(stderr, "usage: knucleotide <length> <trials> < sequence\n");
    return 2;
  }
  const std::int64_t length = std::atoll(argv[1]);
  const std::int64_t trials = std::atoll(argv[2]);
  std::string seq;
  std::string line;
  while (std::int64_t(seq.size()) < length && std::getline(std::cin, line) &&
         !line.empty())
    seq += line;
  double best = HUGE_VAL;
  std::vector<std::int64_t> report;
  for (std::int64_t trial = 0; trial < trials; ++trial) {
    const auto started = std::chrono::steady_clock::now();
    report = tally(seq);
    const std::chrono::duration<double> took =
        std::chrono::steady_clock::now() - started;
    best = std::min(best, took.count());
  }
  std::printf("seconds %.6g\n", best);
  for (const std::int64_t x : report)
    std::printf("%lld\n", static_cast<long long>(x));
  return 0;
}
