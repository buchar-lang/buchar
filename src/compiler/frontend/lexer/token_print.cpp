// =============================================
// File: src\core\lexer\token_print.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/token_print.hpp>
#include <iostream>
#include <iomanip>

namespace bucle::lex {

std::string_view token_kind_name(TokenKind kind) noexcept {
  switch (kind) {
    case TokenKind::Terminal:   return "Terminal";
    case TokenKind::Identifier: return "Identifier";
    case TokenKind::Keyword:    return "Keyword";
    case TokenKind::Number:     return "Number";
    case TokenKind::String:     return "String";
    case TokenKind::BlockText:  return "BlockText";
    case TokenKind::Directive:  return "Directive";
    case TokenKind::NewLine:    return "NewLine";
    case TokenKind::EndOfFile:  return "EOF";
    case TokenKind::Error:      return "Error";
  }
  return "?";
}

std::string_view token_id_name(const TokenNameIndex& names,
                               TokenId id,
                               TokenKind kind) noexcept {
  switch (kind) {
    case TokenKind::EndOfFile:  return "TK_EOF";
    case TokenKind::Error:      return "TK_ERROR";
    case TokenKind::Identifier: return "TK_IDENTIFIER";
    case TokenKind::Number:     return "TK_NUMBER";
    case TokenKind::String:     return "TK_STRING";
    case TokenKind::CharLiteral: return "TK_CHARLIT";
    case TokenKind::BlockText:  return "TK_BLOCKTEXT";
    case TokenKind::Directive:  return "TK_DIRECTIVE";
    case TokenKind::NewLine:    return "TK_NEWLINE";
    case TokenKind::Keyword:
    case TokenKind::Terminal:
      // For things that actually come from the spec table
      break;
  }
  // Fall back to the spec-provided map only for terminals/keywords.
  return names.get(id, kind); // may be empty if unknown
}

static inline void print_escaped_lexeme(std::ostream& os, std::string_view lx) {
  os << '"';
  for (unsigned char c : lx) {
    if      (c == '\\') os << "\\\\";
    else if (c == '"')  os << "\\\"";
    else if (c == '\n') os << "\\n";
    else if (c == '\r') os << "\\r";
    else if (c == '\t') os << "\\t";
    else                os << c;
  }
  os << '"';
}

void print_token(const Token& t, const TokenNameIndex& names, std::ostream& os) {
  const auto kind = token_kind_name(t.kind);
  const auto idnm = token_id_name(names, t.id, t.kind);

  os << std::setw(4) << t.loc.fileId << ':'
     << std::setw(4) << t.loc.line   << ':'
     << std::setw(3) << t.loc.column << "  "
     << std::left << std::setw(10) << kind << std::right
     << "  id=" << t.id;

  if (!idnm.empty()) os << " (" << idnm << ')';

  if (!t.lexeme.empty()) {
    os << "  lexeme=";
    print_escaped_lexeme(os, t.lexeme);
  }
  os << '\n';
}

} // namespace bucle::lex
