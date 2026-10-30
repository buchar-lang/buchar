// =============================================
// File: src\tools\bulab\lab\tree_layout.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "tree_layout.hpp"

#include <algorithm>
#include <cstddef>

namespace bulab {
namespace {

// A scalar longer than this is cut in a box; the JSON view keeps it whole.
constexpr std::size_t kValueChars = 32;
const char* const kEllipsis = "\xE2\x80\xA6";   // "…"

constexpr double kSiblingGap = 14;   // between the slots of two neighbours
constexpr double kLevelGap = 40;     // between a level's tallest box and the next

// The first `n` characters of UTF-8 text.
std::string utf8_prefix(const std::string& s, std::size_t n) {
  std::size_t chars = 0;
  for (std::size_t i = 0; i < s.size(); ++i) {
    if ((static_cast<unsigned char>(s[i]) & 0xC0) == 0x80) continue;
    if (chars++ == n) return s.substr(0, i);
  }
  return s;
}

std::string scalar_line(const TreeField& f) {
  if (utf8_length(f.value) <= kValueChars) return f.name + " = " + quoted(f.value);
  std::string q = quoted(utf8_prefix(f.value, kValueChars - 1));
  q.insert(q.size() - 1, kEllipsis);
  return f.name + " = " + q;
}

void add(Picture& p, const TreeNode& n, int parent, int depth, std::string edge) {
  const int self = static_cast<int>(p.boxes.size());
  p.boxes.emplace_back();
  Box& b = p.boxes.back();
  b.node = &n;
  b.parent = parent;
  b.depth = depth;
  b.edge = std::move(edge);
  b.lines.push_back(n.type);
  for (const TreeField& f : n.fields)
    if (f.kind == TreeField::Kind::Scalar) b.lines.push_back(scalar_line(f));
  if (parent >= 0) p.boxes[static_cast<std::size_t>(parent)].children.push_back(self);

  for (const TreeField& f : n.fields) {
    if (f.kind == TreeField::Kind::Node) {
      add(p, *f.node, self, depth + 1, f.name);
    } else if (f.kind == TreeField::Kind::List) {
      for (std::size_t i = 0; i < f.items.size(); ++i)
        add(p, *f.items[i], self, depth + 1, f.name + "[" + std::to_string(i) + "]");
    }
  }
}

// Buchheim, Juenger and Leipert, "Improving Walker's Algorithm to Run in
// Linear Time" (2002), with the separation of two neighbours taken from
// their widths rather than fixed, because a box is as wide as its text.
class TidyTree {
public:
  explicit TidyTree(std::vector<Box>& boxes)
      : b_(boxes), s_(boxes.size()) {
    for (std::size_t v = 0; v < b_.size(); ++v) {
      s_[v].ancestor = static_cast<int>(v);
      const auto& kids = b_[v].children;
      for (std::size_t i = 0; i < kids.size(); ++i)
        s_[static_cast<std::size_t>(kids[i])].number = static_cast<int>(i) + 1;
    }
  }

  void run() {
    firstWalk(0);
    secondWalk(0, 0);
  }

private:
  struct State {
    double prelim = 0, mod = 0, shift = 0, change = 0;
    int thread = -1;
    int ancestor = 0;
    int number = 1;   // 1-based position among its siblings
  };

  std::vector<Box>& b_;
  std::vector<State> s_;

  State& st(int v) { return s_[static_cast<std::size_t>(v)]; }
  const Box& box(int v) const { return b_[static_cast<std::size_t>(v)]; }

  double distance(int left, int right) const {
    return (box(left).slot + box(right).slot) / 2 + kSiblingGap;
  }

  int leftSibling(int v) const {
    const Box& n = box(v);
    if (n.parent < 0 || s_[static_cast<std::size_t>(v)].number == 1) return -1;
    return box(n.parent).children[static_cast<std::size_t>(s_[static_cast<std::size_t>(v)].number - 2)];
  }

  int leftmostSibling(int v) const {
    const Box& n = box(v);
    return n.parent < 0 ? -1 : box(n.parent).children.front();
  }

  int nextLeft(int v) const {
    return box(v).children.empty() ? s_[static_cast<std::size_t>(v)].thread : box(v).children.front();
  }

  int nextRight(int v) const {
    return box(v).children.empty() ? s_[static_cast<std::size_t>(v)].thread : box(v).children.back();
  }

  void firstWalk(int v) {
    const int w = leftSibling(v);
    if (box(v).children.empty()) {
      st(v).prelim = w < 0 ? 0 : st(w).prelim + distance(w, v);
      return;
    }
    int defaultAncestor = box(v).children.front();
    for (int c : box(v).children) {
      firstWalk(c);
      defaultAncestor = apportion(c, defaultAncestor);
    }
    executeShifts(v);
    const double mid = (st(box(v).children.front()).prelim +
                        st(box(v).children.back()).prelim) / 2;
    if (w < 0) {
      st(v).prelim = mid;
    } else {
      st(v).prelim = st(w).prelim + distance(w, v);
      st(v).mod = st(v).prelim - mid;
    }
  }

  int apportion(int v, int defaultAncestor) {
    const int w = leftSibling(v);
    if (w < 0) return defaultAncestor;

    int vir = v, vor = v, vil = w, vol = leftmostSibling(v);
    double sir = st(vir).mod, sor = st(vor).mod;
    double sil = st(vil).mod, sol = st(vol).mod;
    while (nextRight(vil) >= 0 && nextLeft(vir) >= 0) {
      vil = nextRight(vil);
      vir = nextLeft(vir);
      vol = nextLeft(vol);
      vor = nextRight(vor);
      st(vor).ancestor = v;
      const double shift = (st(vil).prelim + sil) - (st(vir).prelim + sir) + distance(vil, vir);
      if (shift > 0) {
        moveSubtree(ancestor(vil, v, defaultAncestor), v, shift);
        sir += shift;
        sor += shift;
      }
      sil += st(vil).mod;
      sir += st(vir).mod;
      sol += st(vol).mod;
      sor += st(vor).mod;
    }
    if (nextRight(vil) >= 0 && nextRight(vor) < 0) {
      st(vor).thread = nextRight(vil);
      st(vor).mod += sil - sor;
    }
    if (nextLeft(vir) >= 0 && nextLeft(vol) < 0) {
      st(vol).thread = nextLeft(vir);
      st(vol).mod += sir - sol;
      defaultAncestor = v;
    }
    return defaultAncestor;
  }

  // The greatest uncommon ancestor of `vil` and `v`, when it is a sibling of v.
  int ancestor(int vil, int v, int defaultAncestor) const {
    const int a = s_[static_cast<std::size_t>(vil)].ancestor;
    return box(a).parent == box(v).parent ? a : defaultAncestor;
  }

  void moveSubtree(int wl, int wr, double shift) {
    const double subtrees = st(wr).number - st(wl).number;
    st(wr).change -= shift / subtrees;
    st(wr).shift += shift;
    st(wl).change += shift / subtrees;
    st(wr).prelim += shift;
    st(wr).mod += shift;
  }

  void executeShifts(int v) {
    double shift = 0, change = 0;
    const auto& kids = box(v).children;
    for (auto it = kids.rbegin(); it != kids.rend(); ++it) {
      st(*it).prelim += shift;
      st(*it).mod += shift;
      change += st(*it).change;
      shift += st(*it).shift + change;
    }
  }

  void secondWalk(int v, double m) {
    b_[static_cast<std::size_t>(v)].x = st(v).prelim + m;
    for (int c : box(v).children) secondWalk(c, m + st(v).mod);
  }
};

} // namespace

std::size_t utf8_length(const std::string& s) {
  std::size_t n = 0;
  for (unsigned char c : s)
    if ((c & 0xC0) != 0x80) ++n;
  return n;
}

Picture make_picture(const TreeNode* root) {
  Picture p;
  if (root) add(p, *root, -1, 0, "");
  return p;
}

void layout_picture(Picture& p) {
  if (p.boxes.empty()) {
    p.width = p.height = 2 * kMargin;
    return;
  }

  int depth = 0;
  for (Box& b : p.boxes) {
    std::size_t chars = 0;
    for (const std::string& line : b.lines) chars = std::max(chars, utf8_length(line));
    b.width = static_cast<double>(chars) * kCharWidth + 2 * kPadX;
    b.height = static_cast<double>(b.lines.size()) * kLineHeight + 2 * kPadY;
    b.slot = std::max(b.width, static_cast<double>(utf8_length(b.edge)) * kCharWidth);
    depth = std::max(depth, b.depth);
  }

  TidyTree(p.boxes).run();

  // Levels are as tall as their tallest box, so a box of three scalars does
  // not overlap the level below it.
  std::vector<double> top(static_cast<std::size_t>(depth) + 1, 0);
  std::vector<double> tallest(top.size(), 0);
  for (const Box& b : p.boxes)
    tallest[static_cast<std::size_t>(b.depth)] =
        std::max(tallest[static_cast<std::size_t>(b.depth)], b.height);
  top[0] = kMargin;
  for (std::size_t d = 1; d < top.size(); ++d) top[d] = top[d - 1] + tallest[d - 1] + kLevelGap;

  double left = p.boxes.front().x, right = left;
  for (const Box& b : p.boxes) {
    left = std::min(left, b.x - b.slot / 2);
    right = std::max(right, b.x + b.slot / 2);
  }
  for (Box& b : p.boxes) {
    b.x += kMargin - left;
    b.y = top[static_cast<std::size_t>(b.depth)];
  }
  p.width = right - left + 2 * kMargin;
  p.height = top.back() + tallest.back() + kMargin;
}

} // namespace bulab
