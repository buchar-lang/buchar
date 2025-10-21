// =============================================
// File: languages\pascalli\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/langs/pascalli/interface/provider_adapter.hpp>

// New registry hook
#include <buchar/lang/provider_registry.hpp>

// Language AST registry (your current function)
#include <buchar/langs/pascalli/ast/registry.hpp>

#include <buchar/langs/pascalli/lexer/pascalli_tokens.hpp>   // makePascalliLexerSpec()
#include <buchar/langs/pascalli/parser/pascalli_parser.hpp>  // PascalliParser

namespace buchar::langs::pascalli {

const ::buchar::lex::LexerSpec& PascalliHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::buchar::lex::LexerSpec>(
      ::buchar::langs::pascalli::lexer::makePascalliLexerSpec()
    );
  }
  return *cached_;
}

bool PascalliHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot) const
{
  // Build a default spec and delegate
  auto spec = ::buchar::langs::pascalli::lexer::makePascalliLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool PascalliHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot,
  const ::buchar::lex::LexerSpec& spec) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed only)
  ::buchar::ast::LangRegistrar reg(language_key()); // "buchar"
  this->register_ast_nodes(reg);

  // 2) Create parser and inject the language key so CREATE uses "buchar::<name>"
  ::buchar::langs::pascalli::parser::PascalliParser P;
  P.setAstLanguageKey(language_key());
  P.resetSpec(spec);
  
  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void PascalliHardcodedProvider::register_ast_nodes(::buchar::ast::LangRegistrar& reg) const {
  ::buchar::langs::pascalli::ast::register_pascalli_nodes(&reg);
}

// ---- static registration into the global ProviderRegistry ----
BUCHAR_REGISTER_PROVIDER("pascalli", PascalliHardcodedProvider)

} // namespace buchar::langs::pascalli
