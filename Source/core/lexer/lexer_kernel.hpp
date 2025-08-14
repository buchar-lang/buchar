// =============================================
// File: source/core/lexer/lexer_kernel.hpp
// =============================================
#ifndef BUCHAR_LEXER_KERNEL_HPP
#define BUCHAR_LEXER_KERNEL_HPP

#include <cstdint>
#include <string>

namespace buchar::lex {

using TokenId = unsigned;

// Reserve a small, stable set of built-in IDs
// 0 is invalid; keep user terminals >= 1024 to avoid clashes if you like.
enum BuiltinTokenId : TokenId {
    T_INVALID = 0,
    T_EOF     = 1,
    T_NEWLINE = 2,
    T_ERROR   = 3,
    T_IDENTIFIER = 10,
    T_NUMBER     = 11,
    T_STRING     = 12,
    T_BLOCKTEXT  = 13,
    T_DIRECTIVE  = 14,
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
    uint32_t fileId = 0; // 0 = unknown/virtual
    uint32_t line   = 1;
    uint32_t column = 1; // 1-based
};

struct Token {
    TokenId       id = T_INVALID;
    TokenKind     kind = TokenKind::Error;
    std::string   lexeme;   // empty for pure punctuators
    SourceLocation loc{};
};

// Helper, ASCII-only for now (fast & predictable)
std::string to_lower_ascii(std::string s);
bool is_ident_start(unsigned char ch);
bool is_ident_continue(unsigned char ch);
bool is_decimal_digit(unsigned char ch);

} // namespace buchar::lex

#endif // BUCHAR_LEXER_KERNEL_HPP