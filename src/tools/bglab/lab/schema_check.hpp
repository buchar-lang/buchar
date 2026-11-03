// =============================================
// File: src\tools\bglab\lab\schema_check.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BGLAB_LAB_SCHEMA_CHECK_HPP
#define BGLAB_LAB_SCHEMA_CHECK_HPP

#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

#include <bucle/compiler/frontend/ast/ast_generic_node.hpp>
#include <bucle/compiler/frontend/syntax/snippet_site.hpp>

#include "ast_schema.hpp"
#include "grammar_session.hpp"

namespace bglab {

// A snippet's place in the grammar, as a diagnostic names it.
struct GrammarSite {
  std::string rule;
  std::string file;   // the grammar file as the grammar reader named it
  unsigned line = 0;
  unsigned column = 0;
};

// Where each generic node was created and each of its fields last set
// (CLI/BUCLE-LAB-4, DG-BUCLE-LAB-4-C): the parser announces every snippet's
// site before it runs it, and the node set reports what that snippet did. The
// observer and the events refer to this object, so it is neither copied nor
// moved while a parse runs.
class Provenance {
public:
  explicit Provenance(const Vocabulary& vocabulary);
  Provenance(const Provenance&) = delete;
  Provenance& operator=(const Provenance&) = delete;

  bucle::syntax::SnippetObserver observer();
  bucle::ast::GenericNodeEvents events();

  const GrammarSite* created(const bucle::ast::GenericASTNode& node) const;
  const GrammarSite* set(const bucle::ast::GenericASTNode& node, const std::string& field) const;

private:
  struct Record {
    int created = -1;
    std::vector<std::pair<std::string, int>> fields;   // name, site
  };

  void enter(const bucle::syntax::SnippetSite& site);
  const GrammarSite* at(int index) const;

  std::unordered_map<std::string, std::string> files_;   // leaf -> as read
  std::unordered_map<std::string, int> index_;
  std::vector<GrammarSite> sites_;
  int current_ = -1;
  std::unordered_map<const bucle::ast::GenericASTNode*, Record> records_;
};

// Checks a parsed tree against the schema: an unknown node type, an unknown
// field, and a field holding a value where the schema declares a node or the
// reverse. Each mismatch is one `<source>:<line>:<col>: error:` diagnostic with
// a `note:` naming the grammar snippet that created or set it; the same
// mismatch from the same snippet is reported once, at its first place in the
// tree. Empty when the tree keeps the contract.
std::string check_tree(const bucle::ast::BaseASTNode& root,
                       const bucle::ast::GenericNodeSet& nodes,
                       const AstSchema& schema, const Provenance& provenance,
                       const std::string& sourcePath, std::size_t* count);

// What the grammar alone shows: a CREATE of a type the schema lacks and a SET
// or SETNODE of a field no schema node declares, each at its snippet. Empty
// when there is none.
std::string check_grammar(const Vocabulary& vocabulary, const AstSchema& schema,
                          std::size_t* count);

} // namespace bglab

#endif // BGLAB_LAB_SCHEMA_CHECK_HPP
