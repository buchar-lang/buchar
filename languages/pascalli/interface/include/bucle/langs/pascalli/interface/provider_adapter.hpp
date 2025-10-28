// =============================================
// File: languages\pascalli\interface\include\bucle\langs\pascalli\interface\provider_adapter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP
#define BUCLE_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP

#pragma once
#include <memory>
#include <optional>
#include <string>
#include <bucle/lang/provider.hpp>

namespace bucle::langs::pascalli {

class PascalliHardcodedProvider final : public ::bucle::lang::Provider {
public:
  std::string language_key() const override { return "pascalli"; }

  const ::bucle::lex::LexerSpec& lexer_spec() const override;

  // Dynamic path not provided by the hardcoded provider; return nullptr.
  std::unique_ptr<::bucle::parser::CodeParser> make_parser() const override { return {}; }

  // Hardcoded path: delegate to your existing functions.
  bool parse_file(const std::string& path,
                  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const override;

  bool parse_file_with_spec(const std::string& path,
                            std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
                            const ::bucle::lex::LexerSpec& spec) const override;

  // AST registration; for now we call your existing registry (plain names).
  void register_ast_nodes(::bucle::ast::LangRegistrar& reg) const override;

private:
  // Cache keeps the spec alive for the returned reference.
  mutable std::unique_ptr<::bucle::lex::LexerSpec> cached_;
};

} // namespace bucle::langs::pascalli

#endif // BUCLE_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP