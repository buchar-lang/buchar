// =============================================
// File: src\tools\bulab\lab\source_text.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include "source_text.hpp"

#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>

#include <algorithm>
#include <fstream>
#include <iterator>

namespace bulab {
namespace {

// Columns count bytes: the lexer reads its file in binary mode.
std::size_t offset_of(const SourceText& s, unsigned line, unsigned column) {
  if (line == 0 || line > s.lineStarts.size()) return s.text.size();
  const std::size_t at = s.lineStarts[line - 1] + (column ? column - 1 : 0);
  return std::min(at, s.text.size());
}

} // namespace

int SourceText::tokenAt(unsigned line, unsigned column, bool eof) const {
  if (eof) {
    if (tokens.empty() || !tokens.back().eof) return -1;
    const TokenExtent& t = tokens.back();
    return t.line == line && t.column == column ? static_cast<int>(tokens.size()) - 1 : -1;
  }
  const auto it = std::lower_bound(
      tokens.begin(), tokens.end(), std::make_pair(line, column),
      [](const TokenExtent& t, const std::pair<unsigned, unsigned>& p) {
        return std::make_pair(t.line, t.column) < p;
      });
  if (it == tokens.end() || it->line != line || it->column != column) return -1;
  return static_cast<int>(it - tokens.begin());
}

std::pair<unsigned, unsigned> SourceText::positionOf(std::size_t offset) const {
  const auto it = std::upper_bound(lineStarts.begin(), lineStarts.end(), offset);
  const std::size_t line = static_cast<std::size_t>(it - lineStarts.begin());
  return {static_cast<unsigned>(line),
          static_cast<unsigned>(offset - lineStarts[line - 1] + 1)};
}

bool load_source_text(const std::string& path, const bucle::lex::LexerSpec& spec,
                      SourceText& out, std::string* error) {
  std::ifstream in(path, std::ios::in | std::ios::binary);
  if (!in) {
    if (error) *error = "cannot read '" + path + "'";
    return false;
  }
  out.text.assign(std::istreambuf_iterator<char>(in), std::istreambuf_iterator<char>());
  // The lexer drops a UTF-8 byte-order mark before it counts line 1's
  // columns, so the text it read starts after the mark (BUCLE/LEXER-1).
  if (out.text.compare(0, 3, "\xEF\xBB\xBF") == 0) out.text.erase(0, 3);
  out.lineStarts.assign(1, 0);
  for (std::size_t i = 0; i < out.text.size(); ++i)
    if (out.text[i] == '\n') out.lineStarts.push_back(i + 1);

  bucle::lex::LexerEngine lexer(spec);
  if (!lexer.setFileName(path)) {
    if (error) *error = "cannot read '" + path + "'";
    return false;
  }
  const unsigned mainFile = lexer.currentFileName();

  out.tokens.clear();
  for (;;) {
    lexer.nextSymbol();
    const bucle::lex::Token& t = lexer.current();
    if (t.kind == bucle::lex::TokenKind::EndOfFile) {
      const std::size_t at = out.text.size();
      out.tokens.push_back({t.loc.line, t.loc.column, at, at, true});
      break;
    }
    // An included file's tokens have no place in this text.
    if (t.loc.fileId != mainFile || t.kind == bucle::lex::TokenKind::Error) continue;
    TokenExtent e;
    e.line = t.loc.line;
    e.column = t.loc.column;
    e.begin = offset_of(out, t.loc.line, t.loc.column);
    e.end = std::max(e.begin, offset_of(out, lexer.currentLine(), lexer.currentColumn()));
    out.tokens.push_back(e);
  }
  return true;
}

} // namespace bulab
