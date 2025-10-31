// =============================================
// File: include\buchar\lexer\lexer_kernel.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LEXER_KERNEL_HPP
#define BUCHAR_LEXER_KERNEL_HPP

#include <cstdint>
#include <string>

namespace buchar::lex {

using TokenId = unsigned;

// Reserve a small, stable set of built-in IDs
// 0 is invalid; keep user terminals >= 1024 to avoid clashes if you like.
enum BuiltinTokenId : TokenId {
    TK_INVALID = 0,
    TK_EOF     = 1,
    TK_NEWLINE = 2,
    TK_ERROR   = 3,
    TK_IDENTIFIER = 10,
    TK_NUMBER     = 11,
    TK_STRING     = 12,
    TK_BLOCKTEXT  = 13,
    TK_DIRECTIVE  = 14,
};

enum class TokenKind : uint8_t {
    Terminal,
    Identifier,
    Keyword,
    Number,
    String,
    BlockText,
    Directive,
    NewLine,
    EndOfFile,
    Error
};

struct SourceLocation {
    uint32_t fileId = 0;            // 0 = unknown/virtual
    uint32_t line   = 1;
    uint32_t column = 1;            // 1-based
    uint32_t unitId = 0;            // include-instance id (0 for top/virtual). Lets us reconstruct include chains.
};

struct Token {
    TokenId       id = TK_INVALID;
    TokenKind     kind = TokenKind::Error;
    std::string   lexeme;           // empty for pure punctuators
    SourceLocation loc{};
    uint64_t seq{0};                // sequential index in the token stream
};

// Helper, ASCII-only for now (fast & predictable)
std::string to_lower_ascii(std::string s);
bool is_ident_start(unsigned char ch);
bool is_ident_continue(unsigned char ch);
bool is_decimal_digit(unsigned char ch);

} // namespace buchar::lex

#endif // BUCHAR_LEXER_KERNEL_HPP