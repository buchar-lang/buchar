// =============================================
// File: src\tools\bulab\lab\grammar_session.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BULAB_LAB_GRAMMAR_SESSION_HPP
#define BULAB_LAB_GRAMMAR_SESSION_HPP

#include <cstddef>
#include <string>
#include <vector>

#include <bucle/compiler/frontend/syntax/syntax_parser.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/util/json_wrapper.hpp>

namespace bulab {

// A grammar element that carries an assembler snippet, and the rule whose
// body holds it.
struct Snippet {
  const bucle::syntax::TNode* node = nullptr;
  const bucle::syntax::TRule* rule = nullptr;
};

// What a grammar's assembler snippets name, each in the order first met by a
// walk from <start>. A grammar with no type builds no tree: it checks syntax.
struct Vocabulary {
  std::vector<std::string> types;    // CREATE operands
  std::vector<std::string> fields;   // SET / SETNODE field names
  std::vector<Snippet> snippets;     // every element that carries one
  std::size_t rules = 0;             // rules reachable from <start>
};

// One grammar, read once: its rules, its program lexer, and what it builds.
// It owns the terminal catalog the grammar was read with, and a CodeParser
// must be given that same catalog, so the session is neither copied nor moved.
class GrammarSession {
public:
  GrammarSession();
  GrammarSession(const GrammarSession&) = delete;
  GrammarSession& operator=(const GrammarSession&) = delete;

  // Reads `path`. False once the grammar parser or a `#lexer` line has written
  // its diagnostic to standard error.
  bool load(const std::string& path);

  const Vocabulary& vocabulary() const noexcept;

  // The program lexer, in the shape of a manifest's `generator.lexer.spec`:
  // bulab's defaults with the grammar's `#lexer` lines merged over them.
  const bucle::util::json::Json& lexerSpec() const noexcept;

  const bucle::syntax::PRule& startRule() const noexcept;
  const bucle::syntax::TerminalCatalog* catalog() const noexcept;

private:
  bucle::syntax::TerminalCatalog catalog_;
  bucle::syntax::SyntaxParser syn_;
  bucle::util::json::Json lexerSpec_;
  Vocabulary vocabulary_;
};

} // namespace bulab

#endif // BULAB_LAB_GRAMMAR_SESSION_HPP
