// =============================================
// File: include\buchar\syntax\syntax_specs.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_SYNTAX_SPECS_HPP
#define BUCHAR_SYNTAX_SPECS_HPP

#include <buchar/lexer/lexer_kernel.hpp> // Include LexerSpec definition
#include <buchar/lexer/lexer_config.hpp> // Include LexerConfig definition

namespace buchar::syntax {

// --- Custom TokenIds for Buchar Syntax Specification ---
enum : buchar::lex::TokenId {
    TK_EMPTY = 1000,            // empty token
    TK_NONTERM,                 // <NonTerminal>
    TK_TERMINAL,                // 'terminal'
    TK_NUM_PLACEHOLDER,         // #
    TK_IDENT_PLACEHOLDER,       // $
    TK_STRING_PLACEHOLDER,      // &
    TK_CODEBLOCK,               // { ... }
    TK_ALTERNATIVE,             // ,
    TK_SEMI,                    // ;
    TK_COLON,                   // :
    TK_DOT,                     // .
    TK_ASSIGN,                  // =
    TK_LBRACK,                  // [
    TK_RBRACK,                  // ]
    TK_STAR,                    // '*'
    TK_PLUS,                    // '+'
    TK_QMARK,                   // '?'
    TK_EMPTY_KW                 // keyword: empty
};

// --- Buchar Syntax Specification ------------------------------------------------------
buchar::lex::LexerSpec makeSyntaxSpec();

} // namespace buchar::syntax

#endif
