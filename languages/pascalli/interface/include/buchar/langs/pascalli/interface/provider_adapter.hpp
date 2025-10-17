// =============================================
// File: languages\pascalli\interface\include\buchar\langs\pascalli\interface\provider_adapter.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP
#define BUCHAR_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP

#pragma once
#include <memory>
#include <optional>
#include <string>
#include <buchar/lang/provider.hpp>

namespace buchar::langs::pascalli {

class PascalliHardcodedProvider final : public ::buchar::lang::Provider {
public:
  std::string language_key() const override { return "pascalli"; }

  const ::buchar::lex::LexerSpec& lexer_spec() const override;

  // Dynamic path not provided by the hardcoded provider; return nullptr.
  std::unique_ptr<::buchar::parser::CodeParser> make_parser() const override { return {}; }

  // Hardcoded path: delegate to your existing functions.
  bool parse_file(const std::string& path,
                  std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot) const override;

  bool parse_file_with_spec(const std::string& path,
                            std::unique_ptr<::buchar::ast::BaseASTNode>& outRoot,
                            const ::buchar::lex::LexerSpec& spec) const override;

  // AST registration; for now we call your existing registry (plain names).
  void register_ast_nodes(::buchar::ast::LangRegistrar& reg) const override;

private:
  // Cache keeps the spec alive for the returned reference.
  mutable std::unique_ptr<::buchar::lex::LexerSpec> cached_;
};

} // namespace buchar::langs::pascalli

#endif // BUCHAR_LANGUAGES_PASCALLI_PARSER_PROVIDER_ADAPTER_HPP