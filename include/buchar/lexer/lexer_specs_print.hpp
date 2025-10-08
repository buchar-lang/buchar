// =============================================
// File: include\buchar\lexer\lexer_specs_print.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LEXER_SPECS_PRINT_HPP
#define BUCHAR_LEXER_SPECS_PRINT_HPP

#include <iosfwd>

namespace buchar { namespace lex {
  struct LexerSpec;
}}

namespace buchar::lex::print {

// Print a short summary (flags, counts, include paths)
void print_lexer_spec_summary(const buchar::lex::LexerSpec& spec, std::ostream& os);

// Print a table of terminals (Idx, Id, Name, Spelling, Keyword?, CaseSens?)
void print_lexer_spec_terminals(const buchar::lex::LexerSpec& spec, std::ostream& os);

// Print a table of delimiters (Idx, Id, Name, Open, Close, Comment?, Nesting?, IncludeDelims?, AllowEscapes?)
void print_lexer_spec_delimiters(const buchar::lex::LexerSpec& spec, std::ostream& os);

// Convenience: print all three sections
void print_lexer_spec_all(const buchar::lex::LexerSpec& spec, std::ostream& os);

} // namespace buchar::lex::print

#endif // BUCHAR_LEXER_SPECS_PRINT_HPP