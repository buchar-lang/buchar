// =============================================
// File: src\core\lexer\token_names.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/lexer/token_names.hpp>
#include <utility>

namespace buchar::lex {

TokenNameIndex::TokenNameIndex(const LexerSpec& spec) {
  table_.reserve(spec.terminals.size() + spec.delimiters.size() + 1);
  // Prefer terminals; then add delimiters if their id isn't taken.
  for (const auto& t : spec.terminals) {
    if (!t.name.empty()) table_.emplace(t.id, std::string_view{t.name});
  }
  for (const auto& d : spec.delimiters) {
    if (!d.name.empty()) table_.emplace(d.id, std::string_view{d.name});
  }
}

std::string_view TokenNameIndex::get(TokenId id, TokenKind kind) const noexcept {
  if (kind == TokenKind::EndOfFile) return std::string_view{"TK_EOF"};
  if (auto it = table_.find(id); it != table_.end()) return it->second;
  return std::string_view{}; // unknown
}

std::string_view token_name_from_specs(const LexerSpec& spec,
                                       TokenId id,
                                       TokenKind kind) noexcept {
  if (kind == TokenKind::EndOfFile) return std::string_view{"TK_EOF"};
  for (const auto& t : spec.terminals)
    if (t.id == id && !t.name.empty()) return std::string_view{t.name};
  for (const auto& d : spec.delimiters)
    if (d.id == id && !d.name.empty()) return std::string_view{d.name};
  return std::string_view{}; // unknown
}

} // namespace buchar::lex
