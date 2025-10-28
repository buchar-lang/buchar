// =============================================
// File: include\bucle\lexer\token_print.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCLE_LEXER_TOKEN_PRINT_HPP
#define BUCLE_LEXER_TOKEN_PRINT_HPP    

#include <iosfwd>
#include <iostream>
#include <string_view>
#include <bucle/lexer/lexer_config.hpp>   // TokenId, TokenKind
#include <bucle/lexer/lexer_kernel.hpp>   // Token
#include <bucle/lexer/token_names.hpp>    // TokenNameIndex

namespace bucle::lex {

// Stable string-literals for kinds (no allocation)
std::string_view token_kind_name(TokenKind kind) noexcept;

// Looks up TerminalDef/DelimiterDef .name via cache; "symEndOfFile" for EOF; empty if unknown
std::string_view token_id_name(const TokenNameIndex& names,
                               TokenId id,
                               TokenKind kind) noexcept;

// Pretty-print a token (location, kind, id, optional spec name, escaped lexeme)
void print_token(const Token& t,
                 const TokenNameIndex& names,
                 std::ostream& os = std::cout);

} // namespace bucle::lex

#endif // BUCLE_LEXER_TOKEN_PRINT_HPP