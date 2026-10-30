// =============================================
// File: src\core\lexer\token_names.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <utility>

namespace bucle::lex {

TokenNameIndex::TokenNameIndex(const LexerSpec& spec) {
  table_.reserve(spec.terminals.size() + spec.delimiters.size() + 1);
  // Prefer terminals; then add delimiters if their id isn't taken.
  for (const auto& t : spec.terminals) {
    if (!t.name.empty()) table_.emplace(t.id, t.name);
  }
  for (const auto& d : spec.delimiters) {
    if (!d.name.empty()) table_.emplace(d.id, d.name);
  }
}

std::string_view TokenNameIndex::get(TokenId id, TokenKind kind) const noexcept {
  if (kind == TokenKind::EndOfFile) return std::string_view{"TK_EOF"};
  if (auto it = table_.find(id); it != table_.end()) return std::string_view{it->second};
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

bool builtin_token_id_from_name(std::string_view s, TokenId& out) noexcept {
  if (s == "TK_STRING")    { out = TK_STRING;    return true; }
  if (s == "TK_BLOCKTEXT") { out = TK_BLOCKTEXT; return true; }
  // BUCHAR/1-38. A delimiter whose id is not named here is SKIPPED rather
  // than refused, so a language that spells a character literal simply had
  // none in dynamic mode - and parity failed at the first source line that
  // used one, in the lexer, where nothing points at this table.
  if (s == "TK_CHARLIT")   { out = TK_CHARLIT;   return true; }
  if (s == "TK_IDENTIFIER"){ out = TK_IDENTIFIER;return true; }
  if (s == "TK_NUMBER")    { out = TK_NUMBER;    return true; }
  if (s == "TK_EOF")       { out = TK_EOF;       return true; }
  if (s == "TK_INVALID")   { out = TK_INVALID;   return true; }
  return false;
}

} // namespace bucle::lex
