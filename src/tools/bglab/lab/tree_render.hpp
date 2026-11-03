// =============================================
// File: src\tools\bglab\lab\tree_render.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_LAB_TREE_RENDER_HPP
#define BGLAB_LAB_TREE_RENDER_HPP

#include <string>

#include "source_text.hpp"
#include "tree_model.hpp"

namespace bglab {

// The format key of the JSON view. A consumer checks it before reading the
// rest; a change to what an existing key means takes a new number.
inline constexpr const char* kTreeFormat = "bglab-tree/1";

// `--tree text`: a box-drawn tree, one node or field per line.
std::string render_text(const TreeNode& root);

// `--tree json`: {"format", "source", "root"}, where "root" is null for a
// source checked by a grammar that builds no tree.
std::string render_json(const TreeNode* root, const std::string& source);

// The picture views. Each draws one box per node - its type and its scalar
// fields - and one edge per child, labelled with the field that holds it.
// A null root draws an empty picture.

// `--tree dot`: a Graphviz digraph; a node's token is its tooltip.
std::string render_dot(const TreeNode* root, const std::string& source);

// `--tree mermaid`: a Mermaid flowchart, for Markdown and web pages.
std::string render_mermaid(const TreeNode* root, const std::string& source);

// The two SPDX tags a picture states about itself, in the form BUCHAR's plot
// writers use (DG-LICENCE-I): a figure is copied away from its directory, so
// its terms travel inside it. Both are empty by default, and an empty one
// writes nothing. Neither may hold `--` or a line break, which would end the
// comment that carries it.
struct PictureTags {
  std::string copyright;
  std::string licence;
};

// `--tree svg`: the tree laid out by bglab, with a token tooltip per node and
// no script, for slides and handouts.
std::string render_svg(const TreeNode* root, const std::string& source,
                       const PictureTags& tags);

// `--tree html`: one offline page holding the same picture, the source beside
// it, and a script that collapses subtrees, reads out a node's token and
// highlights its span in the source.
std::string render_html(const TreeNode* root, const std::string& source,
                        const SourceText& text, const PictureTags& tags);

} // namespace bglab

#endif // BGLAB_LAB_TREE_RENDER_HPP
