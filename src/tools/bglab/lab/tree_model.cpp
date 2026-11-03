// =============================================
// File: src\tools\bglab\lab\tree_model.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "tree_model.hpp"

#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/lexer/token_print.hpp>

#include <cstdio>
#include <utility>

namespace bglab {
namespace {

using bucle::ast::BaseASTNode;
using bucle::ast::GenericASTNode;

struct Builder {
  const bucle::ast::GenericNodeSet& nodes;
  const bucle::lex::TokenNameIndex& tokenNames;
  bool flatten;

  const GenericASTNode* generic(const BaseASTNode& n) const {
    return nodes.contains(n) ? static_cast<const GenericASTNode*>(&n) : nullptr;
  }

  // A sequence cell: an `item` node, and at most a `next` node besides.
  bool is_cell(const BaseASTNode& n) const {
    const GenericASTNode* g = generic(n);
    if (!g) return false;
    bool item = false;
    for (const auto& f : g->fields()) {
      if (!f.child) return false;
      if (f.name == "item") item = true;
      else if (f.name != "next") return false;
    }
    return item;
  }

  // The cells of one chain, in order, as list items. A `next` that is not a
  // cell ends the chain and is kept as its last item, so no node is lost.
  std::vector<std::unique_ptr<TreeNode>> items_of(const BaseASTNode& head) const {
    std::vector<std::unique_ptr<TreeNode>> out;
    const BaseASTNode* cell = &head;
    while (cell) {
      const GenericASTNode* g = generic(*cell);
      const BaseASTNode* next = nullptr;
      for (const auto& f : g->fields()) {
        if (f.name == "item") out.push_back(build(*f.child));
        else next = f.child.get();
      }
      if (next && !is_cell(*next)) {
        out.push_back(build(*next));
        next = nullptr;
      }
      cell = next;
    }
    return out;
  }

  // The node's own line: its type and the token it was created on.
  std::unique_ptr<TreeNode> label(const BaseASTNode& n) const {
    auto t = std::make_unique<TreeNode>();
    if (const GenericASTNode* g = generic(n)) {
      t->type = g->typeName();
    } else if (!bucle::ast::ASTNodeFactory::tryGetTypeNameById(n.nodeTypeId(), t->type)) {
      t->type = "?";
    }
    if (n.hasToken()) {
      const bucle::lex::Token tok = n.getToken();
      t->hasToken = true;
      t->token = std::string(bucle::lex::token_id_name(tokenNames, tok.id, tok.kind));
      t->lexeme = tok.lexeme;
      t->line = tok.loc.line;
      t->column = tok.loc.column;
    }
    return t;
  }

  std::unique_ptr<TreeNode> build(const BaseASTNode& n) const {
    auto t = label(n);
    const GenericASTNode* g = generic(n);
    if (!g) return t;

    for (const auto& f : g->fields()) {
      TreeField field;
      field.name = f.name;
      if (!f.child) {
        field.kind = TreeField::Kind::Scalar;
        field.value = f.scalar;
      } else if (flatten && is_cell(*f.child)) {
        field.kind = TreeField::Kind::List;
        field.items = items_of(*f.child);
      } else {
        field.kind = TreeField::Kind::Node;
        field.node = build(*f.child);
      }
      t->fields.push_back(std::move(field));
    }
    return t;
  }
};

} // namespace

std::string quoted(const std::string& s) {
  std::string out = "\"";
  for (unsigned char c : s) {
    switch (c) {
      case '"':  out += "\\\""; break;
      case '\\': out += "\\\\"; break;
      case '\n': out += "\\n";  break;
      case '\r': out += "\\r";  break;
      case '\t': out += "\\t";  break;
      default:
        if (c < 0x20) {
          char buf[8];
          std::snprintf(buf, sizeof buf, "\\x%02X", c);
          out += buf;
        } else {
          out += static_cast<char>(c);
        }
    }
  }
  out += "\"";
  return out;
}

std::string token_label(const TreeNode& n) {
  if (!n.hasToken) return {};
  std::string out = n.token;
  if (!n.lexeme.empty()) out += " " + quoted(n.lexeme);
  out += "  " + std::to_string(n.line) + ":" + std::to_string(n.column);
  return out;
}

std::unique_ptr<TreeNode> build_tree(const BaseASTNode& root,
                                     const bucle::ast::GenericNodeSet& nodes,
                                     const bucle::lex::TokenNameIndex& tokenNames,
                                     bool flatten) {
  const Builder b{nodes, tokenNames, flatten};
  if (!flatten || !b.is_cell(root)) return b.build(root);

  // A chain at the root: the root keeps its own type and token, and its
  // cells become one list.
  auto t = b.label(root);
  TreeField field;
  field.name = "items";
  field.kind = TreeField::Kind::List;
  field.items = b.items_of(root);
  t->fields.push_back(std::move(field));
  return t;
}

} // namespace bglab
