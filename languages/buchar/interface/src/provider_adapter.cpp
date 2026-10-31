// =============================================
// File: languages\buchar\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/interface/provider_adapter.hpp>

// New registry hook
#include <bucle/compiler/frontend/lang/provider_registry.hpp>

// Language AST registry (your current function)
#include <bucle/langs/buchar/ast/registry.hpp>

#include <bucle/langs/buchar/lexer/buchar_tokens.hpp>   // makeBucharLexerSpec()
#include <bucle/langs/buchar/parser/buchar_parser.hpp>  // BucharParser

// GEN-7 BU6: The no-op AST-to-BIR stub registrar that was here has been removed.
// All language-specific registrations (lowering entrypoint, pass plans, etc.)
// are performed by buchar_control_panel.cpp via BUCLE_REGISTER_LANGUAGE_INIT.


namespace bucle::langs::buchar {

const ::bucle::lex::LexerSpec& BucharHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      ::bucle::langs::buchar::lexer::makeBucharLexerSpec()
    );
  }
  return *cached_;
}

bool BucharHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  // Build a default spec and delegate
  auto spec = ::bucle::langs::buchar::lexer::makeBucharLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool BucharHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  return parse_file_observed(path, outRoot, spec, {});
}

bool BucharHardcodedProvider::parse_file_observed(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec,
  const ::bucle::syntax::SnippetObserver& onSnippet) const
{
  // 1) Ensure this language’s AST nodes are registered (prefixed only)
  ::bucle::ast::LangRegistrar reg(language_key()); // "buchar"
  this->register_ast_nodes(reg);

  // 2) Create parser and inject the language key so CREATE uses "buchar::<name>"
  ::bucle::langs::buchar::parser::BucharParser P;
  P.setAstLanguageKey(language_key());
  P.setSnippetObserver(onSnippet);
  P.resetSpec(spec);

  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void BucharHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::buchar::ast::register_buchar_nodes(&reg);
}

// ---- static registration into the global ProviderRegistry ----
BUCLE_REGISTER_PROVIDER("buchar", BucharHardcodedProvider)

} // namespace bucle::langs::buchar
