// =============================================
// File: languages\bubas\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <bucle/langs/bubas/interface/provider_adapter.hpp>

#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

#include <bucle/langs/bubas/ast/registry.hpp>
#include <bucle/langs/bubas/lexer/bubas_tokens.hpp>
#include <bucle/langs/bubas/parser/bubas_parser.hpp>

namespace bucle::langs::bubas {

const ::bucle::lex::LexerSpec& BubasHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      bucle::langs::bubas::lexer::makeBubasLexerSpec()
    );
  }
  return *cached_;
}

bool BubasHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  auto spec = bucle::langs::bubas::lexer::makeBubasLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool BubasHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  return parse_file_observed(path, outRoot, spec, {});
}

bool BubasHardcodedProvider::parse_file_observed(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec,
  const ::bucle::syntax::SnippetObserver& onSnippet) const
{
  ::bucle::ast::LangRegistrar reg(language_key());
  this->register_ast_nodes(reg);
  bucle::langs::bubas::parser::BubasParser P;
  P.setAstLanguageKey(language_key());
  P.setSnippetObserver(onSnippet);
  P.resetSpec(spec);
  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void BubasHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::bubas::ast::register_bubas_nodes(&reg);
}

BUCLE_REGISTER_PROVIDER("bubas", BubasHardcodedProvider)

} // namespace bucle::langs::bubas
