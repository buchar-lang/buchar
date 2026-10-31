// =============================================
// File: include\bucle\lang\provider.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LANG_PROVIDER_HPP
#define BUCLE_LANG_PROVIDER_HPP

#include <memory>
#include <optional>
#include <string>
#include <string_view>

#include <bucle/util/json_wrapper.hpp>  // <- wrapper around nlohmann::json
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/syntax/snippet_site.hpp>
#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>
#include <bucle/compiler/frontend/parser/code_parser.hpp>
#include <bucle/compiler/frontend/ast/lang_scoped.hpp>

namespace bucle::lang {

struct Provider {
  virtual ~Provider() = default;

  // Short stable key, e.g. "buchar".
  virtual std::string language_key() const = 0;

  // Optional manifest (dynamic providers can override).
  // Uses the project JSON wrapper type to avoid direct dependency on nlohmann in this header.
  virtual std::optional<bucle::util::json::Json> manifest() const;

  // A reference to a live LexerSpec. Keep storage alive in the provider.
  virtual const bucle::lex::LexerSpec& lexer_spec() const = 0;

  // Dynamic parser path (DK): return a CodeParser instance if supported, otherwise nullptr.
  // It's OK for hardcoded-only providers to return nullptr.
  virtual std::unique_ptr<bucle::parser::CodeParser> make_parser() const;

  // Hardcoded parser path (single-language CLIs). Default = unsupported (false).
  virtual bool parse_file(const std::string& /*path*/,
                          std::unique_ptr<bucle::ast::BaseASTNode>& /*outRoot*/) const;

  // Optional variant using the exact LexerSpec (when the hardcoded parser supports it).
  virtual bool parse_file_with_spec(const std::string& path,
                                    std::unique_ptr<bucle::ast::BaseASTNode>& outRoot,
                                    const bucle::lex::LexerSpec& spec) const;

  // The same parse, announcing each snippet's grammar site to `onSnippet`
  // before it runs, as the dynamic CodeParser does (CLI/BUCLE-LAB-4). Every
  // compiled-in provider implements it; the default reports it unsupported.
  virtual bool parse_file_observed(const std::string& path,
                                   std::unique_ptr<bucle::ast::BaseASTNode>& outRoot,
                                   const bucle::lex::LexerSpec& spec,
                                   const bucle::syntax::SnippetObserver& onSnippet) const;

  // Register language-specific AST nodes (prefer names "<lang>::LocalName").
  virtual void register_ast_nodes(bucle::ast::LangRegistrar& reg) const = 0;

  // Optional: allow a provider to perform pipeline wiring for its language
  // (e.g., register AST -> BIR lowerer, pass aliases/default plans).
  // Default: no-op. Control panel can either call this or register via the
  // LanguageInit registry. This hook is used as a fallback by initLanguage().
  virtual void init_language() const {}

};

} // namespace bucle::lang

#endif // BUCLE_LANG_PROVIDER_HPP