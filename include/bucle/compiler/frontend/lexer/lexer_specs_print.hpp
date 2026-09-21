// =============================================
// File: include\bucle\lexer\lexer_specs_print.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LEXER_SPECS_PRINT_HPP
#define BUCLE_LEXER_SPECS_PRINT_HPP

#include <iosfwd>

namespace bucle { namespace lex {
  struct LexerSpec;
}}

namespace bucle::lex::print {

// Print a short summary (flags, counts, include paths)
void print_lexer_spec_summary(const bucle::lex::LexerSpec& spec, std::ostream& os);

// Print a table of terminals (Idx, Id, Name, Spelling, Keyword?, CaseSens?)
void print_lexer_spec_terminals(const bucle::lex::LexerSpec& spec, std::ostream& os);

// Print a table of delimiters (Idx, Id, Name, Open, Close, Comment?, Nesting?, IncludeDelims?, AllowEscapes?)
void print_lexer_spec_delimiters(const bucle::lex::LexerSpec& spec, std::ostream& os);

// Convenience: print all three sections
void print_lexer_spec_all(const bucle::lex::LexerSpec& spec, std::ostream& os);

} // namespace bucle::lex::print

#endif // BUCLE_LEXER_SPECS_PRINT_HPP