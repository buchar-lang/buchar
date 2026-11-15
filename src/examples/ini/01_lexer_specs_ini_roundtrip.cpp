// =============================================
// File: src\examples\ini\01_lexer_specs_ini_roundtrip.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <iostream>
#include <string>
#include <vector>
#include <optional>
#include <cstdlib>

#include <bucle/compiler/frontend/lexer/lexer_specs_ini.hpp>   // readLexerSpecsIni / writeLexerSpecsIni
// (No need to include the raw INI helper; it’s used inside the module)

using namespace bucle::lex;

// -------- helpers to compare DTOs --------
static bool eq(const std::optional<std::string>& a, const std::optional<std::string>& b) {
  if (a.has_value() != b.has_value()) return false;
  return !a.has_value() || *a == *b;
}

static bool equalSpecs(const LexerSpecsDTO& A, const LexerSpecsDTO& B, std::string* diff)
{
  auto push = [&](const std::string& s){ if (diff) *diff += s + "\n"; };

  bool ok = true;
  if (!eq(A.name, B.name)) { ok=false; push("name differs"); }
  if (!eq(A.description, B.description)) { ok=false; push("description differs"); }
  if (A.identifiersCaseSensitive != B.identifiersCaseSensitive) { ok=false; push("IdentifiersCaseSensitive differs"); }
  if (A.skipCommentsToWhitespace != B.skipCommentsToWhitespace) { ok=false; push("SkipCommentsToWhitespace differs"); }
  if (A.handleDirectives != B.handleDirectives) { ok=false; push("HandleDirectives differs"); }

  if (A.includePaths.size() != B.includePaths.size()) { ok=false; push("IncludePathsCount differs"); }
  else {
    for (size_t i=0;i<A.includePaths.size();++i) {
      if (A.includePaths[i] != B.includePaths[i]) { ok=false; push("IncludePath["+std::to_string(i)+"] differs"); }
    }
  }

  if (A.terminals.size() != B.terminals.size()) { ok=false; push("TerminalsCount differs"); }
  else {
    for (size_t i=0;i<A.terminals.size();++i) {
      const auto& x = A.terminals[i]; const auto& y = B.terminals[i];
      if (x.spelling      != y.spelling)      { ok=false; push("Terminal."+std::to_string(i+1)+".Spelling differs"); }
      if (x.id            != y.id)            { ok=false; push("Terminal."+std::to_string(i+1)+".id differs"); }
      if (x.name          != y.name)          { ok=false; push("Terminal."+std::to_string(i+1)+".name differs"); }
      if (x.caseSensitive != y.caseSensitive) { ok=false; push("Terminal."+std::to_string(i+1)+".caseSensitive differs"); }
      if (x.isKeyword     != y.isKeyword)     { ok=false; push("Terminal."+std::to_string(i+1)+".isKeyword differs"); }
    }
  }

  if (A.delimiters.size() != B.delimiters.size()) { ok=false; push("DelimitersCount differs"); }
  else {
    for (size_t i=0;i<A.delimiters.size();++i) {
      const auto& x = A.delimiters[i]; const auto& y = B.delimiters[i];
      if (x.open          != y.open)          { ok=false; push("Delimiter."+std::to_string(i+1)+".open differs"); }
      if (x.close         != y.close)         { ok=false; push("Delimiter."+std::to_string(i+1)+".close differs"); }
      if (x.id            != y.id)            { ok=false; push("Delimiter."+std::to_string(i+1)+".id differs"); }
      if (x.allowNesting  != y.allowNesting)  { ok=false; push("Delimiter."+std::to_string(i+1)+".allowNesting differs"); }
      if (x.allowEscapes  != y.allowEscapes)  { ok=false; push("Delimiter."+std::to_string(i+1)+".allowEscapes differs"); }
      if (x.singleLine    != y.singleLine)    { ok=false; push("Delimiter."+std::to_string(i+1)+".singleLine differs"); }
      if (x.includeDelims != y.includeDelims) { ok=false; push("Delimiter."+std::to_string(i+1)+".includeDelims differs"); }
      if (x.isComment     != y.isComment)     { ok=false; push("Delimiter."+std::to_string(i+1)+".isComment differs"); }
    }
  }
  return ok;
}

// -------- sample DTO builder (matches your schema semantics) --------
static LexerSpecsDTO makeSample()
{
  LexerSpecsDTO s;
  s.name        = std::string("Sample Buchar Lexer");
  s.description = std::string("Minimal spec to test INI roundtrip");

  s.identifiersCaseSensitive = false;   // IdentifiersCaseSensitive=0
  s.skipCommentsToWhitespace = true;    // SkipCommentsToWhitespace=1
  s.handleDirectives         = true;    // HandleDirectives=1

  // Terminals (use your id ranges just as an example)
  {
    TerminalDTO t;
    t.spelling      = "";            // INVALID
    t.id            = 0;
    t.name          = "TK_INVALID";
    t.caseSensitive = true;
    t.isKeyword     = false;
    s.terminals.push_back(t);
  }
  {
    TerminalDTO t;
    t.spelling      = ":";           // colon
    t.id            = 1000;
    t.name          = "TK_COLON";
    t.caseSensitive = true;
    t.isKeyword     = false;
    s.terminals.push_back(t);
  }
  {
    TerminalDTO t;
    t.spelling      = "mod";         // keyword, case-insensitive
    t.id            = 1002;
    t.name          = "TK_MOD";
    t.caseSensitive = false;
    t.isKeyword     = true;
    s.terminals.push_back(t);
  }

  // Delimiters
  {
    DelimiterDTO d;
    d.open          = "\"";          // quote-delimited strings
    d.close         = "\"";
    d.id            = 1500;
    d.allowNesting  = false;
    d.allowEscapes  = false;
    d.includeDelims = false;
    d.isComment     = false;
    d.singleLine    = true;
    s.delimiters.push_back(d);
  }
  {
    DelimiterDTO d;
    d.open          = "/*";          // block comment
    d.close         = "*/";
    d.id            = 1504;
    d.allowNesting  = true;
    d.allowEscapes  = false;
    d.includeDelims = false;
    d.isComment     = true;
    s.delimiters.push_back(d);
  }

  // Include paths
  s.includePaths.push_back("buchar/grammar/includes_shared");
  s.includePaths.push_back("buchar/grammar/includes_local");

  return s;
}

int main(int argc, char** argv)
{
  std::string err;

  // Mode A: roundtrip an in-memory DTO (default)
  if (argc == 1) {
    auto dto1 = makeSample();

    const std::string path = "example_lexer_specs_ini_roundtrip_out_specs.ini";
    if (!writeLexerSpecsIni(path, dto1, &err)) {
      std::cerr << "WRITE failed: " << err << "\n"; return 2;
    }

    LexerSpecsDTO dto2;
    if (!readLexerSpecsIni(path, dto2, &err)) {
      std::cerr << "READ failed: " << err << "\n"; return 2;
    }

    std::string diff;
    if (!equalSpecs(dto1, dto2, &diff)) {
      std::cerr << "ROUNDTRIP MISMATCH:\n" << diff;
      return 1;
    }

    std::cout << "Roundtrip OK. Wrote and verified: " << path << "\n";
    return 0;
  }

  // Mode B: validate an existing INI and re-export normalized copy
  // Usage: example_lexer_specs_ini_roundtrip --read path/to/spec.ini
  if (argc == 3 && std::string(argv[1]) == "--read") {
    const std::string inPath = argv[2];

    LexerSpecsDTO dtoIn;
    if (!readLexerSpecsIni(inPath, dtoIn, &err)) {
      std::cerr << "READ failed: " << err << "\n"; return 2;
    }

    const std::string outPath = "example_lexer_specs_ini_roundtrip_normalized_specs.ini";
    if (!writeLexerSpecsIni(outPath, dtoIn, &err)) {
      std::cerr << "WRITE failed: " << err << "\n"; return 2;
    }

    LexerSpecsDTO dtoChk;
    if (!readLexerSpecsIni(outPath, dtoChk, &err)) {
      std::cerr << "RE-READ failed: " << err << "\n"; return 2;
    }

    std::string diff;
    if (!equalSpecs(dtoIn, dtoChk, &diff)) {
      std::cerr << "NORMALIZATION MISMATCH:\n" << diff;
      return 1;
    }

    std::cout << "Validated & normalized: " << inPath << " -> " << outPath << "\n";
    return 0;
  }

  std::cerr << "Usage:\n"
               "  example_lexer_specs_ini_roundtrip          # build sample, roundtrip test\n"
               "  example_lexer_specs_ini_roundtrip --read <file.ini>\n";
  return 0;
}
