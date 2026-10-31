// =============================================
// File: languages\pascalli\interface\src\provider_adapter.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#include <bucle/langs/pascalli/interface/provider_adapter.hpp>

#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

#include <bucle/langs/pascalli/ast/registry.hpp>
#include <bucle/langs/pascalli/lexer/pascalli_tokens.hpp>
#include <bucle/langs/pascalli/parser/pascalli_parser.hpp>

namespace bucle::langs::pascalli {

const ::bucle::lex::LexerSpec& PascalliHardcodedProvider::lexer_spec() const {
  if (!cached_) {
    cached_ = std::make_unique<::bucle::lex::LexerSpec>(
      bucle::langs::pascalli::lexer::makePascalliLexerSpec()
    );
  }
  return *cached_;
}

bool PascalliHardcodedProvider::parse_file(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const
{
  auto spec = bucle::langs::pascalli::lexer::makePascalliLexerSpec();
  return parse_file_with_spec(path, outRoot, spec);
}

bool PascalliHardcodedProvider::parse_file_with_spec(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec) const
{
  return parse_file_observed(path, outRoot, spec, {});
}

bool PascalliHardcodedProvider::parse_file_observed(
  const std::string& path,
  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
  const ::bucle::lex::LexerSpec& spec,
  const ::bucle::syntax::SnippetObserver& onSnippet) const
{
  ::bucle::ast::LangRegistrar reg(language_key());
  this->register_ast_nodes(reg);
  bucle::langs::pascalli::parser::PascalliParser P;
  P.setAstLanguageKey(language_key());
  P.setSnippetObserver(onSnippet);
  P.resetSpec(spec);
  if (!P.parseFile(path)) { outRoot.reset(); return false; }
  outRoot = std::move(P.rootHandle());
  return static_cast<bool>(outRoot);
}

void PascalliHardcodedProvider::register_ast_nodes(::bucle::ast::LangRegistrar& reg) const {
  ::bucle::langs::pascalli::ast::register_pascalli_nodes(&reg);
}

BUCLE_REGISTER_PROVIDER("pascalli", PascalliHardcodedProvider)

} // namespace bucle::langs::pascalli
