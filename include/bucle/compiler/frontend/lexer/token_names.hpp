// =============================================
// File: include\bucle\lexer\token_names.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LEXER_TOKEN_NAMES_HPP
#define BUCLE_LEXER_TOKEN_NAMES_HPP

#include <string_view>
#include <unordered_map>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>  // LexerSpec, TokenId, TokenKind

namespace bucle::lex {

// O(1) after construction. Safe as long as `spec` strings stay alive.
class TokenNameIndex {
public:
  explicit TokenNameIndex(const LexerSpec& spec);
  std::string_view get(TokenId id, TokenKind kind) const noexcept;
private:
  std::unordered_map<TokenId, std::string> table_;
};

// Convenience: O(n) scan (no cache). Useful for infrequent lookups.
std::string_view token_name_from_specs(const LexerSpec& spec,
                                       TokenId id,
                                       TokenKind kind) noexcept;

// The builtin token a lexer specification may name by spelling - a manifest's
// `generator.lexer.spec` delimiter `"id": "TK_STRING"`, or a grammar's
// `#lexer` line. One table, so the readers of either cannot disagree on which
// names exist. False for any other spelling.
bool builtin_token_id_from_name(std::string_view name, TokenId& out) noexcept;

// The spelling of a builtin token, from the same table; empty for any other id.
std::string_view builtin_token_name(TokenId id) noexcept;

} // namespace bucle::lex

#endif // BUCLE_LEXER_TOKEN_NAMES_HPP