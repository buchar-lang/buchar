// =============================================
// File: languages\pascalli\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/interface/provider_adapter.hpp>

#include <bucle/lang/provider_registry.hpp>                // BUCLE_REGISTER_PROVIDER

#include <bucle/ast/lang_scoped.hpp>                       // LangRegistrar

#include <bucle/langs/pascalli/ast/registry.hpp>           // register_pascalli_nodes(...)
#include <bucle/langs/pascalli/lexer/pascalli_tokens.hpp>  // makePascalliLexerSpec()
#include <bucle/langs/pascalli/parser/pascalli_parser.hpp> // PascalliParser

namespace bucle::langs::pascalli {

// --- Provider: lexer spec (lazy) ------------------------------------------------
const ::bucle::lex::LexerSpec& PascalliHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      ::bucle::langs::pascalli::lexer::makePascalliLexerSpec()
    );
  }
  return *cached_;
}

// --- Provider: parse using default spec ----------------------------------------
bool PascalliHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  auto spec = ::bucle::langs::pascalli::lexer::makePascalliLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

// --- Provider: parse using caller-provided spec --------------------------------
bool PascalliHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed with language_key()).
  ::bucle::ast::LangRegistrar reg(language_key()); // "pascalli"
  this->register_ast_nodes(reg);

  // 2) Build the hardcoded Pascalli parser and parse.
  ::bucle::langs::pascalli::parser::PascalliParser P;
  P.setAstLanguageKey(language_key()); // ensures CREATE uses "pascalli::<Node>"
  P.resetSpec(spec);

  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}


// --- Provider: AST node registration -------------------------------------------
void PascalliHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::pascalli::ast::register_pascalli_nodes(&reg);
}

// --- Register this provider into the global registry ---------------------------
BUCLE_REGISTER_PROVIDER("pascalli", PascalliHardcodedProvider)

} // namespace bucle::langs::pascalli
