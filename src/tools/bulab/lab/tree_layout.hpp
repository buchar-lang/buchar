// =============================================
// File: src\tools\bulab\lab\tree_layout.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BULAB_LAB_TREE_LAYOUT_HPP
#define BULAB_LAB_TREE_LAYOUT_HPP

#include <string>
#include <vector>

#include "tree_model.hpp"

namespace bulab {

// One node of the tree as a box in a picture. Every picture view - DOT,
// Mermaid, SVG and HTML - draws these, so all of them show the same labels.
struct Box {
  const TreeNode* node = nullptr;
  int parent = -1;              // index into Picture::boxes; -1 for the root
  std::vector<int> children;    // in field order, list items in list order
  int depth = 0;
  std::string edge;             // the field that holds it: `lhs`, `items[2]`
  std::vector<std::string> lines;  // the type, then `name = "value"` per scalar

  // Geometry, in SVG user units. Only layout_picture sets these.
  double width = 0;    // of the box
  double height = 0;
  double slot = 0;     // of the box or its edge label, whichever is wider
  double x = 0;        // centre
  double y = 0;        // top
};

struct Picture {
  std::vector<Box> boxes;       // pre-order; [0] is the root when non-empty
  double width = 0;
  double height = 0;
};

// The boxes of a tree, in pre-order, without geometry. A null root gives an
// empty picture.
Picture make_picture(const TreeNode* root);

// Sizes every box from its text and places it with a tidy-tree layout:
// Reingold and Tilford's, in the linear-time form of Buchheim, Juenger and
// Leipert. A parent is centred over its children, a subtree is drawn the
// same wherever it occurs, and siblings keep their order.
void layout_picture(Picture& picture);

// The text metrics the layout assumes; the SVG renderer states the same
// font, so a box always holds its text.
inline constexpr double kFontSize = 13;
inline constexpr double kCharWidth = 7.9;   // a monospace advance at kFontSize
inline constexpr double kLineHeight = 17;
inline constexpr double kPadX = 9;
inline constexpr double kPadY = 6;
inline constexpr double kMargin = 16;

// The number of characters, not bytes, in UTF-8 text.
std::size_t utf8_length(const std::string& s);

} // namespace bulab

#endif // BULAB_LAB_TREE_LAYOUT_HPP
