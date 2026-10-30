// =============================================
// File: src\tools\bulab\lab\tree_model.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BULAB_LAB_TREE_MODEL_HPP
#define BULAB_LAB_TREE_MODEL_HPP

#include <memory>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_generic_node.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>

namespace bulab {

// The parsed tree as every view reads it (DG-BUCLE-LAB-C): built once from the
// AST, so the text tree, the JSON and every later picture show the same thing,
// and no view is richer than the JSON.
struct TreeNode;

struct TreeField {
  enum class Kind { Scalar, Node, List };
  std::string name;
  Kind kind = Kind::Scalar;
  std::string value;                              // Scalar
  std::unique_ptr<TreeNode> node;                 // Node
  std::vector<std::unique_ptr<TreeNode>> items;   // List: a flattened chain
};

struct TreeNode {
  std::string type;          // as the grammar's CREATE spells it
  bool hasToken = false;     // the token the node was created on
  std::string token;         // its name: TOK_LET, TK_IDENTIFIER, ...
  std::string lexeme;        // empty unless the node carries the token's text:
                             // CREATE seeds the position only (CopyLocOnly)
  unsigned line = 0;
  unsigned column = 0;
  std::vector<TreeField> fields;   // in the order they were set
};

// A scalar as every view spells it: a C-like string literal, so an empty
// value, a space and a newline are all visible.
std::string quoted(const std::string& s);

// The token a node was created on, as every view spells it: its name, its text
// when the node carries it, and its `line:column`. Empty when it has none.
std::string token_label(const TreeNode& n);

// `flatten` turns every chain of `item`/`next` nodes into one list field, and
// a chain at the root into the root's `items` list. It changes the view only.
std::unique_ptr<TreeNode> build_tree(const bucle::ast::BaseASTNode& root,
                                     const bucle::ast::GenericNodeSet& nodes,
                                     const bucle::lex::TokenNameIndex& tokenNames,
                                     bool flatten);

} // namespace bulab

#endif // BULAB_LAB_TREE_MODEL_HPP
