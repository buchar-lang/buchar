// =============================================
// File: languages/buchar/parser/provider_hardcoded.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/buchar/interface/provider_hardcoded.hpp>

// Generated lexer & parser public headers
#include <buchar/langs/buchar/lexer/tokens.hpp>               // buchar::langs::buchar::lexer::makeCodeLexerSpec()
#include <buchar/langs/buchar/parser/GeneratedParser.hpp>     // class BucharParser

// Language AST registry (registers the node classes used by this frontend)
#include <buchar/langs/buchar/ast/registry.hpp>

namespace buchar::langs::buchar::provider {

::buchar::lex::LexerSpec make_lexer_spec() {
  // This is emitted by the lexer generator and declared in tokens.hpp.
  return ::buchar::langs::buchar::lexer::makeCodeLexerSpec();
}

bool parse_file(const std::string& path,
                std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot)
{
  // Make sure AST node types for this language are registered
  ::buchar::langs::buchar::ast::register_buchar_nodes();

  // Build a fresh spec and a parser instance
  auto spec = ::buchar::langs::buchar::lexer::makeCodeLexerSpec();

  ::buchar::langs::buchar::parser::BucharParser P;
  P.resetSpec(spec);

  if (!P.parseFile(path)) {
    outRoot.reset();
    return false;
  }

  // Transfer AST ownership out of the parser
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

} // namespace buchar::langs::buchar::provider
