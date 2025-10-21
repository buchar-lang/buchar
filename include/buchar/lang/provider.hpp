// =============================================
// File: include\buchar\lang\provider.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LANG_PROVIDER_HPP
#define BUCHAR_LANG_PROVIDER_HPP

#include <memory>
#include <optional>
#include <string>
#include <string_view>

#include <buchar/util/buchar_json_wrapper.hpp>  // <- wrapper around nlohmann::json
#include <buchar/lexer/lexer_config.hpp>
#include <buchar/syntax/syntax_kernel.hpp>
#include <buchar/parser/code_parser.hpp>
#include <buchar/ast/lang_scoped.hpp>

namespace buchar::lang {

struct Provider {
  virtual ~Provider() = default;

  // Short stable key, e.g. "buchar".
  virtual std::string language_key() const = 0;

  // Optional manifest (dynamic providers can override).
  // Uses the project JSON wrapper type to avoid direct dependency on nlohmann in this header.
  virtual std::optional<buchar::util::json::Json> manifest() const { return std::nullopt; }

  // A reference to a live LexerSpec. Keep storage alive in the provider.
  virtual const buchar::lex::LexerSpec& lexer_spec() const = 0;

  // Dynamic parser path (DK): return a CodeParser instance if supported, otherwise nullptr.
  // It's OK for hardcoded-only providers to return nullptr.
  virtual std::unique_ptr<buchar::parser::CodeParser> make_parser() const { return {}; }

  // Hardcoded parser path (single-language CLIs). Default = unsupported (false).
  virtual bool parse_file(const std::string& /*path*/,
                          std::unique_ptr<buchar::ast::BaseASTNode>& /*outRoot*/) const
  { return false; }

  // Optional variant using the exact LexerSpec (when the hardcoded parser supports it).
  virtual bool parse_file_with_spec(const std::string& path,
                                    std::unique_ptr<buchar::ast::BaseASTNode>& outRoot,
                                    const buchar::lex::LexerSpec& spec) const
  { return parse_file(path, outRoot); }

  // Register language-specific AST nodes (prefer names "<lang>::LocalName").
  virtual void register_ast_nodes(buchar::ast::LangRegistrar& reg) const = 0;

};

} // namespace buchar::lang

#endif // BUCHAR_LANG_PROVIDER_HPP