// =============================================
// File: src\examples\lexer\demo_lexer_syntax\main.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

// Demo: configure Buchar's LexerEngine to mimic the legacy SyntaxParser::GetSyntaxSym()
// and print the resulting token stream for a syntax-definition file.

#include <iostream>
#include <iomanip>
#include <string>
#include <string_view>
#include <vector>

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <bucle/compiler/frontend/lexer/token_print.hpp>    // print_token(...)
#include <bucle/compiler/frontend/syntax/syntax_specs.hpp>  // bucle::syntax::makeSyntaxSpec()

int main(int argc, char** argv) {
  using namespace bucle::lex;

  std::cout << "Buchar Demo - Lexer Engine for Buchar Syntax (c) 2025-2026 Pavel Mokry\n";
  std::cout << "Bucle's Unified Chassis for Language Engineering\n";

  std::vector<std::string> includeDirs;
  std::string filename;

  // very light arg parsing: demo_lexer_syntax [-I dir]* [file]
  for (int i = 1; i < argc; ++i) {
    std::string a = argv[i];
    if (a == "-I" && i + 1 < argc) { includeDirs.push_back(argv[++i]); continue; }
    if (a.rfind("-I", 0) == 0 && a.size() > 2) { includeDirs.push_back(a.substr(2)); continue; }
    if (a == "--help" || a == "-h") {
      std::cout << "Usage: demo_lexer_syntax [-I dir]* [file]\n";
      return 0;
    }
    // assume filename
    filename = a;
  }

  // Build the syntax lexer spec and engine
  LexerSpec specSyntax = bucle::syntax::makeSyntaxSpec();
  LexerEngine lexerSyntax(specSyntax);

  // Cached token-name lookup (TerminalDef.name / DelimiterDef.name)
  TokenNameIndex names(specSyntax);

  for (const auto& dir : includeDirs) {
    lexerSyntax.addIncludePath(dir);
  }

  if (!filename.empty()) {
    if (!lexerSyntax.setFileName(filename)) {
      std::cerr << "Cannot open file: " << filename << "\n";
      return 1;
    }
  }

  // Tokenize until EOF
  while (true) {
    lexerSyntax.nextSymbol();
    const Token& t = lexerSyntax.current();

    // Generic pretty-print (location, kind, id, spec name (if any), escaped lexeme)
    print_token(t, names);  // defaults to std::cout

    if (t.kind == TokenKind::EndOfFile) break;
  }

  std::cout << "All done.\n\n";
  return 0;
}