// =============================================
// File: source/core/lexer/lexer_config.hpp
// =============================================
#ifndef BUCHAR_LEXER_CONFIG_HPP
#define BUCHAR_LEXER_CONFIG_HPP

#include <string>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include "lexer_kernel.hpp"

namespace buchar::lex {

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
};

struct LexerSpec {
    std::vector<TerminalDef>  terminals;   // operators/punctuators/keywords
    std::vector<DelimiterDef> delimiters;  // quotes, comments, block texts
    std::vector<std::string>  includePaths;

    bool identifiersCaseSensitive = true;
    bool skipCommentsToWhitespace = true;
    bool handleDirectives = true; // #include
};

} // namespace buchar::lex

#endif // BUCHAR_LEXER_CONFIG_HPP