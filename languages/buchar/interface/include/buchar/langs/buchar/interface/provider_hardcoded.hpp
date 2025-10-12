// =============================================
// File: languages\buchar\interface\include\buchar\langs\buchar\interface\provider_hardcoded.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_BUCHAR_PARSER_PROVIDER_HARDCODED_HPP
#define BUCHAR_LANGUAGES_BUCHAR_PARSER_PROVIDER_HARDCODED_HPP

#include <memory>
#include <string>

#include <buchar/lexer/lexer_engine.hpp>   // LexerSpec
#include <buchar/ast/ast_kernel.hpp>       // BaseASTNode

namespace buchar::langs::buchar::provider {

  // Return a fresh lexer spec that matches the generated tokens and rules
  // for the Buchar language (calls the generated makeCodeLexerSpec()).
  ::buchar::lex::LexerSpec make_lexer_spec();

  // Parse a single file with the hardcoded/generated parser.
  // On success, returns true and moves the AST root to outRoot.
  // (Ensures language-specific AST node types are registered.)
  bool parse_file(const std::string& path,
                  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot);

  // NEW: Same as above, but using a caller-provided LexerSpec.
  // This lets the hardcoded frontend consume the exact effective spec
  // (e.g., after applying manifest presets), matching the dynamic path.
  bool parse_file(const std::string& path,
                  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot,
                  const ::buchar::lex::LexerSpec& spec);

} // namespace buchar::langs::buchar::provider

#endif // BUCHAR_LANGUAGES_BUCHAR_PARSER_PROVIDER_HARDCODED_HPP