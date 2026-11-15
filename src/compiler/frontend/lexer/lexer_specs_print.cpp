// =============================================
// File: src\core\lexer\lexer_specs_print.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/lexer_specs_print.hpp>

#include <bucle/compiler/frontend/lexer/lexer_config.hpp>  // LexerSpec, TerminalDef, DelimiterDef
#include <iomanip>
#include <iostream>
#include <sstream>
#include <string>
#include <string_view>
#include <vector>
#include <algorithm>
#include <cstdio>

namespace bucle::lex::print {

// ---------- small table helper ----------

static void print_table(std::ostream& os,
                        const std::vector<std::string>& headers,
                        const std::vector<std::vector<std::string>>& rows)
{
  if (headers.empty()) return;

  const std::size_t cols = headers.size();
  std::vector<std::size_t> widths(cols, 0);

  auto widen = [&](std::size_t c, std::string_view s){
    widths[c] = std::max<std::size_t>(widths[c], s.size());
  };

  for (std::size_t c = 0; c < cols; ++c) widen(c, headers[c]);
  for (const auto& r : rows) {
    for (std::size_t c = 0; c < std::min<std::size_t>(cols, r.size()); ++c)
      widen(c, r[c]);
  }

  auto sep = [&](){
    os << '+';
    for (std::size_t c = 0; c < cols; ++c) {
      os << std::string(widths[c] + 1, '-') << '+';
    }
    os << '\n';
  };

  auto row = [&](const std::vector<std::string>& r){
    os << '|';
    for (std::size_t c = 0; c < cols; ++c) {
      std::string cell = (c < r.size() ? r[c] : "");
      os << ' ' << std::left << std::setw(static_cast<int>(widths[c])) << cell << '|' ;
    }
    os << '\n';
  };

  sep();
  row(headers);
  sep();
  for (const auto& r : rows) row(r);
  sep();
}

static inline std::string yn(bool v) { return v ? "yes" : "no"; }

// Render control characters visibly so they don't break tables
// e.g. '\n' -> "\\n", '\t' -> "\\t", other C0 -> "\\xNN"
static std::string vis(std::string_view s) {
    std::string out;
    out.reserve(s.size());
    for (unsigned char ch : s) {
        switch (ch) {
        case '\n': out += "\\n"; break;
        case '\r': out += "\\r"; break;
        case '\t': out += "\\t"; break;
        case '\\': out += "\\\\"; break;
        case '\0': out += "\\0"; break;
        default:
            if (ch < 32) { char buf[5]; std::snprintf(buf, sizeof(buf), "\\x%02X", ch); out += buf; }
            else out += static_cast<char>(ch);
        }
    }
    return out;
}

// ---------- public printers ----------

void print_lexer_spec_summary(const bucle::lex::LexerSpec& spec, std::ostream& os) {
  os << "\n[ LexerSpec Summary ]\n";

  // Flags & counts
  {
    std::vector<std::string> headers = {"Property", "Value"};
    std::vector<std::vector<std::string>> rows;

    rows.push_back({"identifiersCaseSensitive", yn(spec.identifiersCaseSensitive)});
    rows.push_back({"skipCommentsToWhitespace", yn(spec.skipCommentsToWhitespace)});
    rows.push_back({"handleDirectives",         yn(spec.handleDirectives)});
    rows.push_back({"emitNewline",              yn(spec.emitNewline)});

    rows.push_back({"terminals.count",   std::to_string(spec.terminals.size())});
    rows.push_back({"delimiters.count",  std::to_string(spec.delimiters.size())});
    rows.push_back({"includePaths.count",std::to_string(spec.includePaths.size())});

    print_table(os, headers, rows);
  }

  // include paths
  if (!spec.includePaths.empty()) {
    std::vector<std::string> headers = {"#", "Include Path"};
    std::vector<std::vector<std::string>> rows;
    for (std::size_t i = 0; i < spec.includePaths.size(); ++i) {
      rows.push_back({std::to_string(i), spec.includePaths[i]});
    }
    print_table(os, headers, rows);
  }
}

void print_lexer_spec_terminals(const bucle::lex::LexerSpec& spec, std::ostream& os) {
  os << "\n[ Terminals ]\n";
  std::vector<std::string> headers = {"Idx", "Id", "Name", "Spelling", "Keyword?", "CaseSens?"};
  std::vector<std::vector<std::string>> rows;
  rows.reserve(spec.terminals.size());

  for (std::size_t i = 0; i < spec.terminals.size(); ++i) {
    const auto& t = spec.terminals[i];
    rows.push_back({
      std::to_string(i),
      std::to_string(static_cast<int>(t.id)),
      t.name,
      vis(t.spelling),
      yn(t.isKeyword),
      yn(t.caseSensitive)
    });
  }

  print_table(os, headers, rows);
}

void print_lexer_spec_delimiters(const bucle::lex::LexerSpec& spec, std::ostream& os) {
  os << "\n[ Delimiters ]\n";
  std::vector<std::string> headers = {
    "Idx","Id","Name","Open","Close","Comment?","Nesting?","IncludeDelims?","AllowEscapes?","SingleLine?"
  };
  std::vector<std::vector<std::string>> rows;
  rows.reserve(spec.delimiters.size());

  for (std::size_t i = 0; i < spec.delimiters.size(); ++i) {
    const auto& d = spec.delimiters[i];
    rows.push_back({
      std::to_string(i),
      std::to_string(static_cast<int>(d.id)),
      d.name,
      vis(d.open),
      vis(d.close),
      yn(d.isComment),
      yn(d.allowNesting),
      yn(d.includeDelims),
      yn(d.allowEscapes),
      yn(d.singleLine)
    });
  }

  print_table(os, headers, rows);
}

void print_lexer_spec_all(const bucle::lex::LexerSpec& spec, std::ostream& os) {
  print_lexer_spec_summary(spec, os);
  print_lexer_spec_terminals(spec, os);
  print_lexer_spec_delimiters(spec, os);
  os << '\n';
}

} // namespace bucle::lex::print
