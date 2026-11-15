// =============================================
// File: include\bucle\lexer\lexer_specs_ini.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CORE_LEXER_LEXER_SPECS_INI_HPP
#define BUCLE_CORE_LEXER_LEXER_SPECS_INI_HPP

#include <string>
#include <vector>
#include <optional>

namespace bucle::lex {

struct TerminalDTO {
  std::string spelling;
  int         id = 0;
  std::string name;        // e.g., TK_COLON
  bool        caseSensitive = true;
  bool        isKeyword     = false;
};

struct DelimiterDTO {
  std::string open, close;
  int         id = 0;
  bool        allowNesting  = false;
  bool        allowEscapes  = false;
  bool        includeDelims = false;
  bool        isComment     = false;
  bool        singleLine    = false;
};

struct LexerSpecsDTO {
  std::optional<std::string> name;
  std::optional<std::string> description;
  bool identifiersCaseSensitive   = false;
  bool skipCommentsToWhitespace   = true;
  bool handleDirectives           = true;
  std::vector<TerminalDTO>  terminals;
  std::vector<DelimiterDTO> delimiters;
  std::vector<std::string>  includePaths;
};

// INI I/O using the exact hierarchy you specified
bool readLexerSpecsIni (const std::string& filename, LexerSpecsDTO& out, std::string* err = nullptr);
bool writeLexerSpecsIni(const std::string& filename, const LexerSpecsDTO& spec, std::string* err = nullptr);

// ---- Optional adapters to your internal types (edit if names differ)
struct LexerSpec;      // from lexer_config.hpp
struct TerminalDef;
struct DelimiterDef;

bool dtoFromLexerSpec(const LexerSpec& in, LexerSpecsDTO& out);
bool dtoToLexerSpec(const LexerSpecsDTO& in, LexerSpec& out);

} // namespace bucle::lex

#endif // BUCLE_CORE_LEXER_LEXER_SPECS_INI_HPP