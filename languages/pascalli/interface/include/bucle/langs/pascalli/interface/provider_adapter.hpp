// =============================================
// File: languages\pascalli\interface\include\bucle\langs\pascalli\interface\provider_adapter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGS_PASCALLI_INTERFACE_PROVIDER_ADAPTER_HPP
#define BUCLE_LANGS_PASCALLI_INTERFACE_PROVIDER_ADAPTER_HPP

#include <memory>
#include <string>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::langs::pascalli {

class PascalliHardcodedProvider final : public ::bucle::lang::Provider {
public:
  std::string language_key() const override { return "pascalli"; }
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

} // namespace bucle::langs::pascalli
#endif // BUCLE_LANGS_PASCALLI_INTERFACE_PROVIDER_ADAPTER_HPP
