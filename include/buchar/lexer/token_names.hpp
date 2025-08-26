// =============================================
// File: include\buchar\lexer\token_names.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LEXER_TOKEN_NAMES_HPP
#define BUCHAR_LEXER_TOKEN_NAMES_HPP

#include <string_view>
#include <unordered_map>
#include <buchar/lexer/lexer_config.hpp>  // LexerSpec, TokenId, TokenKind

namespace buchar::lex {

// O(1) after construction. Safe as long as `spec` strings stay alive.
class TokenNameIndex {
public:
  explicit TokenNameIndex(const LexerSpec& spec);
  std::string_view get(TokenId id, TokenKind kind) const noexcept;
private:
  std::unordered_map<TokenId, std::string_view> table_;
};

// Convenience: O(n) scan (no cache). Useful for infrequent lookups.
std::string_view token_name_from_specs(const LexerSpec& spec,
                                       TokenId id,
                                       TokenKind kind) noexcept;

} // namespace buchar::lex

#endif // BUCHAR_LEXER_TOKEN_NAMES_HPP