// =============================================
// File: languages\pascalli\interface\include\bucle\langs\pascalli\interface\provider_adapter.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// PASCALLI’s Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP
#define BUCLE_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP

#pragma once
#include <memory>
#include <string>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::langs::pascalli {

/// Hardcoded (non-dynamic) Pascalli provider:
///  - exposes lexer spec
///  - parses a file into a Pascalli AST
///  - registers Pascalli AST node types via LangRegistrar
class PascalliHardcodedProvider final : public ::bucle::lang::Provider {
public:
  std::string language_key() const override { return "pascalli"; }

  /// Lazily builds and caches the lexer spec for Pascalli.
  const ::bucle::lex::LexerSpec& lexer_spec() const override;

  /// Dynamic path is not supported by this provider.
  std::unique_ptr<::bucle::parser::CodeParser> make_parser() const override { return {}; }

  /// Parse using a freshly created default Pascalli lexer spec.
  bool parse_file(const std::string& path,
                  std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot) const override;

  /// Parse using a provided lexer spec (used by callers that build their own spec).
  bool parse_file_with_spec(const std::string& path,
                            std::unique_ptr<::bucle::ast::BaseASTNode>& outRoot,
                            const ::bucle::lex::LexerSpec& spec) const override;

  /// Register Pascalli AST node types (names are registered under the `language_key()` prefix).
  void register_ast_nodes(::bucle::ast::LangRegistrar& reg) const override;

private:
  // Cache keeps the spec alive for the returned reference.
  mutable std::unique_ptr<::bucle::lex::LexerSpec> cached_;
};

} // namespace bucle::langs::pascalli

#endif // BUCLE_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP
