// =============================================
// File: src\tools\bglab\lab\grammar_session.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "grammar_session.hpp"

#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/syntax/lexer_directives.hpp>

#include <iostream>
#include <unordered_set>

namespace bglab {
namespace {

using Json = bucle::util::json::Json;

// The program lexer when a grammar states none: C-like, because that is what
// most first grammars expect. A grammar replaces any of it with `#lexer`
// lines; one `delimiter` line replaces all four delimiters.
Json default_lexer_spec() {
  Json spec = Json::object();
  spec["identifiersCaseSensitive"] = true;
  spec["skipCommentsToWhitespace"] = true;
  spec["handleDirectives"] = false;
  spec["emitNewline"] = false;
  Json delimiters = Json::array();
  delimiters.push_back({{"id", "TK_STRING"}, {"name", "TK_STRING"},
                        {"open", "\""}, {"close", "\""}, {"allowEscapes", true}});
  delimiters.push_back({{"id", "TK_CHARLIT"}, {"name", "TK_CHARLIT"},
                        {"open", "'"}, {"close", "'"}, {"allowEscapes", true}});
  delimiters.push_back({{"id", "TK_BLOCKTEXT"}, {"name", "TK_BLOCKCOMMENT"},
                        {"open", "/*"}, {"close", "*/"},
                        {"isComment", true}, {"allowNesting", true}});
  delimiters.push_back({{"id", "TK_BLOCKTEXT"}, {"name", "TK_LINECOMMENT"},
                        {"open", "//"}, {"close", "\\n"}, {"isComment", true}});
  spec["delimiters"] = std::move(delimiters);
  return spec;
}

void add_once(std::vector<std::string>& list, std::unordered_set<std::string>& seen,
              const std::string& name) {
  if (seen.insert(name).second) list.push_back(name);
}

// Every rule reachable from <start>, and every snippet in it. The order is
// that of the walk, which depends only on the grammar, so two runs agree.
Vocabulary collect(const bucle::syntax::PRule& start) {
  using bucle::ast::assembler::Op;
  Vocabulary v;
  std::unordered_set<std::string> types, fields;
  std::unordered_set<const bucle::syntax::TRule*> seenRules;
  std::unordered_set<const bucle::syntax::TNode*> seenNodes;

  std::vector<const bucle::syntax::TRule*> rules{start.get()};
  while (!rules.empty()) {
    const bucle::syntax::TRule* rule = rules.back();
    rules.pop_back();
    if (!rule || !seenRules.insert(rule).second) continue;
    ++v.rules;

    std::vector<const bucle::syntax::TNode*> nodes{rule->inputNode.get()};
    while (!nodes.empty()) {
      const bucle::syntax::TNode* node = nodes.back();
      nodes.pop_back();
      if (!node || !seenNodes.insert(node).second) continue;
      if (!node->codeIR.empty()) v.snippets.push_back({node, rule});
      for (const auto& instr : node->codeIR) {
        if (instr.op == Op::Create) add_once(v.types, types, instr.nodeType);
        else if (instr.op == Op::Set || instr.op == Op::SetNode)
          add_once(v.fields, fields, instr.field);
      }
      if (node->nonterminalSymbol) rules.push_back(node->nonterminalSymbol.get());
      for (const auto& b : node->forkBranches) nodes.push_back(b.get()); // BUCLE/PARSER-2
      nodes.push_back(node->altNode.get());
      nodes.push_back(node->nextNode.get());
    }
  }
  return v;
}

} // namespace

GrammarSession::GrammarSession() : catalog_("TOK_") {
  syn_.setTerminalCatalog(&catalog_);
}

bool GrammarSession::load(const std::string& path) {
  if (!syn_.parseSyntaxFile(path) || syn_.getError() != 0) {
    std::cerr << "bglab: the grammar '" << path << "' has errors\n";
    return false;
  }
  lexerSpec_ = default_lexer_spec();
  std::string error;
  if (!bucle::syntax::apply_lexer_directives(lexerSpec_, syn_.lexerDirectives(), &error)) {
    std::cerr << error << "\n";
    return false;
  }
  vocabulary_ = collect(syn_.getStartRule());
  return true;
}

const Vocabulary& GrammarSession::vocabulary() const noexcept { return vocabulary_; }

const bucle::util::json::Json& GrammarSession::lexerSpec() const noexcept { return lexerSpec_; }

const bucle::syntax::PRule& GrammarSession::startRule() const noexcept {
  return syn_.getStartRule();
}

const bucle::syntax::TerminalCatalog* GrammarSession::catalog() const noexcept {
  return &catalog_;
}

} // namespace bglab
