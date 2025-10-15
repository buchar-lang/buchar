// =============================================
// File: languages\buchar\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/buchar/interface/provider_adapter.hpp>

// New registry hook
#include <buchar/lang/provider_registry.hpp>

// Language AST registry (your current function)
#include <buchar/langs/buchar/ast/registry.hpp>

#include <buchar/langs/buchar/lexer/buchar_tokens.hpp>   // makeBucharLexerSpec()
#include <buchar/langs/buchar/parser/buchar_parser.hpp>  // BucharParser

namespace buchar::langs::buchar {

const ::buchar::lex::LexerSpec& BucharHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::buchar::lex::LexerSpec>(
      ::buchar::langs::buchar::lexer::makeBucharLexerSpec()
    );
  }
  return *cached_;
}

bool BucharHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot) const
{
  // Build a default spec and delegate
  auto spec = ::buchar::langs::buchar::lexer::makeBucharLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool BucharHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot,
  const ::buchar::lex::LexerSpec& spec) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed only)
  ::buchar::ast::LangRegistrar reg(language_key()); // "buchar"
  this->register_ast_nodes(reg);

  // 2) Create parser and inject the language key so CREATE uses "buchar::<name>"
  ::buchar::langs::buchar::parser::BucharParser P;
  P.setAstLanguageKey(language_key());
  P.resetSpec(spec);

  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void BucharHardcodedProvider::register_ast_nodes(::buchar::ast::LangRegistrar& reg) const {
  ::buchar::langs::buchar::ast::register_buchar_nodes(&reg);
}

// ---- static registration into the global ProviderRegistry ----
BUCHAR_REGISTER_PROVIDER("buchar", BucharHardcodedProvider)

} // namespace buchar::langs::buchar
