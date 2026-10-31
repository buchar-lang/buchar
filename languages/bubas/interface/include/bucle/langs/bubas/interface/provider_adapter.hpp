// =============================================
// File: languages\bubas\interface\include\bucle\langs\bubas\interface\provider_adapter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUBAS's Ultrasimple BUCLE Applied Syntax

#ifndef BUCLE_LANGS_BUBAS_INTERFACE_PROVIDER_ADAPTER_HPP
#define BUCLE_LANGS_BUBAS_INTERFACE_PROVIDER_ADAPTER_HPP

#include <memory>
#include <string>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::langs::bubas {

class BubasHardcodedProvider final : public ::bucle::lang::Provider {
public:
  std::string language_key() const override { return "bubas"; }
  const ::bucle::lex::LexerSpec& lexer_spec() const override;
  std::unique_ptr<::bucle::parser::CodeParser> make_parser() const override { return {}; }
  bool parse_file(const std::string& path,
                  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const override;
  bool parse_file_with_spec(const std::string& path,
                            std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
                            const ::bucle::lex::LexerSpec& spec) const override;

  // The same parse, announcing each snippet's grammar site (CLI/BUCLE-LAB-4).
  bool parse_file_observed(const std::string& path,
                           std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
                           const ::bucle::lex::LexerSpec& spec,
                           const ::bucle::syntax::SnippetObserver& onSnippet) const override;
  void register_ast_nodes(::bucle::ast::LangRegistrar& reg) const override;

private:
  mutable std::unique_ptr<::bucle::lex::LexerSpec> cached_;
};

} // namespace bucle::langs::bubas
#endif // BUCLE_LANGS_BUBAS_INTERFACE_PROVIDER_ADAPTER_HPP
