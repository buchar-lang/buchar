// =============================================
// File: src\tools\bulab\lab\schema_check.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "schema_check.hpp"

#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <algorithm>
#include <set>
#include <tuple>

namespace bulab {
namespace {

using bucle::ast::BaseASTNode;
using bucle::ast::GenericASTNode;

std::string place(const GrammarSite& s) {
  return s.file + ":" + std::to_string(s.line) + ":" + std::to_string(s.column);
}

std::string note(const GrammarSite* s, const char* verb) {
  if (!s) return {};
  return "  " + place(*s) + ": note: " + verb + " by the snippet in rule <" + s->rule + ">\n";
}

struct TreeChecker {
  const bucle::ast::GenericNodeSet& nodes;
  const AstSchema& schema;
  const Provenance& provenance;
  const std::string& source;
  std::set<std::tuple<std::string, const GrammarSite*>> reported;
  std::string out;
  std::size_t count = 0;

  void report(const std::string& where, const std::string& message,
              const GrammarSite* site, const char* verb) {
    if (!reported.emplace(message, site).second) return;
    out += where + ": error: " + message + "\n" + note(site, verb);
    ++count;
  }

  // `where` is the nearest position at or above the node: a node created
  // without a token reports at its parent's.
  void walk(const BaseASTNode& n, std::string where) {
    if (n.hasToken()) {
      const auto loc = n.getToken().loc;
      where = source + ":" + std::to_string(loc.line) + ":" + std::to_string(loc.column);
    }
    if (!nodes.contains(n)) return;
    const auto& g = static_cast<const GenericASTNode&>(n);
    const SchemaNode* decl = schema.node(g.typeName());
    if (!decl)
      report(where, "the schema has no node type '" + g.typeName() + "'",
             provenance.created(g), "created");

    for (const auto& f : g.fields()) {
      if (decl) {
        const GrammarSite* site = provenance.set(g, f.name);
        const SchemaField* field = find_field(*decl, f.name);
        if (!field)
          report(where, "node type '" + g.typeName() + "' has no field '" + f.name +
                            "' in the schema", site, "set");
        else if (field->child && !f.child)
          report(where, "field '" + f.name + "' of '" + g.typeName() +
                            "' holds a value where the schema declares a child node", site, "set");
        else if (!field->child && f.child)
          report(where, "field '" + f.name + "' of '" + g.typeName() +
                            "' holds a node where the schema declares a scalar", site, "set");
      }
      if (f.child) walk(*f.child, where);
    }
  }
};

} // namespace

Provenance::Provenance(const Vocabulary& vocabulary) {
  for (const Snippet& s : vocabulary.snippets) {
    const std::string& file = s.node->origin.fileName;
    files_.emplace(std::string(bucle::syntax::grammar_file_leaf(file)), file);
  }
}

bucle::syntax::SnippetObserver Provenance::observer() {
  return [this](const bucle::syntax::SnippetSite& site) { enter(site); };
}

bucle::ast::GenericNodeEvents Provenance::events() {
  bucle::ast::GenericNodeEvents e;
  // An address freed by an abandoned alternative may come back: start afresh.
  e.created = [this](const GenericASTNode& node) { records_[&node] = Record{current_, {}}; };
  e.set = [this](const GenericASTNode& node, const std::string& field) {
    auto& fields = records_[&node].fields;
    for (auto& f : fields)
      if (f.first == field) { f.second = current_; return; }
    fields.emplace_back(field, current_);
  };
  return e;
}

void Provenance::enter(const bucle::syntax::SnippetSite& site) {
  const std::string key = std::string(site.rule) + "\n" + site.file + "\n" +
                          std::to_string(site.line) + ":" + std::to_string(site.column);
  auto it = index_.find(key);
  if (it == index_.end()) {
    GrammarSite g;
    g.rule = site.rule;
    const auto file = files_.find(site.file);
    g.file = file != files_.end() ? file->second : std::string(site.file);
    g.line = site.line;
    g.column = site.column;
    sites_.push_back(std::move(g));
    it = index_.emplace(key, static_cast<int>(sites_.size()) - 1).first;
  }
  current_ = it->second;
}

const GrammarSite* Provenance::at(int index) const {
  return index >= 0 ? &sites_[static_cast<std::size_t>(index)] : nullptr;
}

const GrammarSite* Provenance::created(const GenericASTNode& node) const {
  const auto it = records_.find(&node);
  return it != records_.end() ? at(it->second.created) : nullptr;
}

const GrammarSite* Provenance::set(const GenericASTNode& node, const std::string& field) const {
  const auto it = records_.find(&node);
  if (it == records_.end()) return nullptr;
  for (const auto& f : it->second.fields)
    if (f.first == field) return at(f.second);
  return nullptr;
}

std::string check_tree(const BaseASTNode& root, const bucle::ast::GenericNodeSet& nodes,
                       const AstSchema& schema, const Provenance& provenance,
                       const std::string& sourcePath, std::size_t* count) {
  TreeChecker c{nodes, schema, provenance, sourcePath, {}, {}, 0};
  c.walk(root, sourcePath);
  if (count) *count = c.count;
  return c.out;
}

std::string check_grammar(const Vocabulary& vocabulary, const AstSchema& schema,
                          std::size_t* count) {
  using bucle::ast::assembler::Op;
  struct Finding {
    std::string file;
    unsigned line, column;
    std::string text;
    bool operator<(const Finding& o) const {
      return std::tie(file, line, column, text) < std::tie(o.file, o.line, o.column, o.text);
    }
  };
  std::set<Finding> found;
  for (const Snippet& s : vocabulary.snippets) {
    const auto& o = s.node->origin;
    const std::string in = " (in rule <" + s.rule->ruleName + ">)";
    for (const auto& instr : s.node->codeIR) {
      if (instr.op == Op::Create && !schema.node(instr.nodeType))
        found.insert({o.fileName, o.line, o.column,
                      "the schema has no node type '" + instr.nodeType + "'" + in});
      else if ((instr.op == Op::Set || instr.op == Op::SetNode) &&
               !schema.declares_field(bucle::ast::ast_lower_copy(instr.field)))
        found.insert({o.fileName, o.line, o.column,
                      "no node type in the schema has a field '" +
                          bucle::ast::ast_lower_copy(instr.field) + "'" + in});
    }
  }
  std::string out;
  for (const Finding& f : found)
    out += f.file + ":" + std::to_string(f.line) + ":" + std::to_string(f.column) +
           ": error: " + f.text + "\n";
  if (count) *count = found.size();
  return out;
}

} // namespace bulab
