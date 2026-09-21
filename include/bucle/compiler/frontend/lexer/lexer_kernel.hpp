// =============================================
// File: include\bucle\lexer\lexer_kernel.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LEXER_KERNEL_HPP
#define BUCLE_LEXER_KERNEL_HPP

#include <cstdint>
#include <string>

namespace bucle::lex {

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
    // A single-character literal, delimited like a string but carrying exactly
    // one character. It is its own class rather than a flavour of TK_STRING
    // because a language that spells both needs the two to be distinguishable
    // at the token, which is the whole reason the class exists. How many bytes
    // "one character" is, and what an empty or over-long payload means, are the
    // owning language's semantics, not the lexer's.
    TK_CHARLIT    = 15,
};

enum class TokenKind : uint8_t {
    Terminal,
    Identifier,
    Keyword,
    Number,
    String,
    CharLiteral,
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

} // namespace bucle::lex

#endif // BUCLE_LEXER_KERNEL_HPP