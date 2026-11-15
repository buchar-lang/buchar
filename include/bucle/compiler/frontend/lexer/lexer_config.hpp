// =============================================
// File: include\bucle\lexer\lexer_config.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LEXER_CONFIG_HPP
#define BUCLE_LEXER_CONFIG_HPP

#include <string>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include "lexer_kernel.hpp"

namespace bucle::lex {

struct TerminalDef {
    std::string spelling; // e.g. "==", ">=", "mod"
    std::string name;      // e.g. "TK_EQ", "TK_GE", "TK_MOD"
    TokenId     id = TK_INVALID;
    bool        caseSensitive = true;
    bool        isKeyword     = false; // textual terminals that should classify as keywords
};

struct DelimiterDef {
    std::string open;            // e.g. "\"", "'", "/*", "{", "<"
    std::string close;           // e.g. "\"", "'", "*/", "}", ">"
    std::string name;            // e.g. "TK_STRING", "TK_COMMENT", "TK_BLOCK"
    TokenId     id = TK_STRING;   // default to string-like
    bool        allowNesting = false;
    bool        allowEscapes = false;
    bool        includeDelims = false; // whether to include open/close in lexeme
    bool        isComment = false;     // if true and skipCommentsToWhitespace, they vanish
    bool        singleLine = false;    // if true, a line end before the close is an error at the opener
};

struct LexerSpec {
    std::vector<TerminalDef>  terminals;   // operators/punctuators/keywords
    std::vector<DelimiterDef> delimiters;  // quotes, comments, block texts
    std::vector<std::string>  includePaths;

    bool identifiersCaseSensitive = true;
    bool skipCommentsToWhitespace = true;
    bool handleDirectives = true; // #include
    bool emitNewline = false;     // when true: '\n' is emitted as TK_NEWLINE instead of being skipped
};

} // namespace bucle::lex

#endif // BUCLE_LEXER_CONFIG_HPP