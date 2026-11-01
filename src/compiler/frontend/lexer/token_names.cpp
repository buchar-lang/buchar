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

namespace {

struct BuiltinToken {
  std::string_view name;
  TokenId id;
};

// BUCHAR/1-38. A delimiter whose id was not named here was SKIPPED rather
// than refused, so a language that spelled a character literal simply had
// none in dynamic mode - and parity failed at the first source line that
// used one, in the lexer, where nothing pointed at this table. The readers of
// a lexer specification now refuse such an id (BUCLE/LEXER-1), and `bucle gen`
// spells a delimiter's token back through this same table.
constexpr BuiltinToken kBuiltinTokens[] = {
  {"TK_STRING",     TK_STRING},
  {"TK_BLOCKTEXT",  TK_BLOCKTEXT},
  {"TK_CHARLIT",    TK_CHARLIT},
  {"TK_IDENTIFIER", TK_IDENTIFIER},
  {"TK_NUMBER",     TK_NUMBER},
  {"TK_EOF",        TK_EOF},
  {"TK_INVALID",    TK_INVALID},
};

} // namespace

bool builtin_token_id_from_name(std::string_view s, TokenId& out) noexcept {
  for (const BuiltinToken& t : kBuiltinTokens) {
    if (t.name == s) { out = t.id; return true; }
  }
  return false;
}

std::string_view builtin_token_name(TokenId id) noexcept {
  for (const BuiltinToken& t : kBuiltinTokens) {
    if (t.id == id) return t.name;
  }
  return std::string_view{};
}

} // namespace bucle::lex
