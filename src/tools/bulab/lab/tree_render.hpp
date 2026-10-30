// =============================================
// File: src\tools\bulab\lab\tree_render.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BULAB_LAB_TREE_RENDER_HPP
#define BULAB_LAB_TREE_RENDER_HPP

#include <string>

#include "tree_model.hpp"

namespace bulab {

// The format key of the JSON view. A consumer checks it before reading the
// rest; a change to what an existing key means takes a new number.
inline constexpr const char* kTreeFormat = "bulab-tree/1";

// `--tree text`: a box-drawn tree, one node or field per line.
std::string render_text(const TreeNode& root);

// `--tree json`: {"format", "source", "root"}, where "root" is null for a
// source checked by a grammar that builds no tree.
std::string render_json(const TreeNode* root, const std::string& source);

} // namespace bulab

#endif // BULAB_LAB_TREE_RENDER_HPP
