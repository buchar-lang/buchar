// =============================================
// File: languages\buchar\interface\include\bucle\langs\buchar\interface\provider_adapter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LANGUAGES_BUCHAR_PARSER_PROVIDER_ADAPTER_HPP
#define BUCLE_LANGUAGES_BUCHAR_PARSER_PROVIDER_ADAPTER_HPP

#pragma once
#include <memory>
#include <optional>
#include <string>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::langs::buchar {

class BucharHardcodedProvider final : public ::bucle::lang::Provider {
public:
  std::string language_key() const override { return "buchar"; }

  const ::bucle::lex::LexerSpec& lexer_spec() const override;

  // Dynamic path not provided by the hardcoded provider; return nullptr.
  std::unique_ptr<::bucle::parser::CodeParser> make_parser() const override { return {}; }

  // Hardcoded path: delegate to your existing functions.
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

  // AST registration; for now we call your existing registry (plain names).
  void register_ast_nodes(::bucle::ast::LangRegistrar& reg) const override;

private:
  // Cache keeps the spec alive for the returned reference.
  mutable std::unique_ptr<::bucle::lex::LexerSpec> cached_;
};

} // namespace bucle::langs::buchar

#endif // BUCLE_LANGUAGES_BUCHAR_PARSER_PROVIDER_ADAPTER_HPP