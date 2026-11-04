// =============================================
// File: include\bucle\syntax\syntax_specs.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_SPECS_HPP
#define BUCLE_SYNTAX_SPECS_HPP

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp> // Include LexerSpec definition
#include <bucle/compiler/frontend/lexer/lexer_config.hpp> // Include LexerConfig definition

namespace bucle::syntax {

// --- Custom TokenIds for Buchar Syntax Specification ---
enum : bucle::lex::TokenId {
    TK_EMPTY = 1000,            // empty token
    TK_NONTERM,                 // <NonTerminal>
    TK_TERMINAL,                // 'terminal'
    TK_NUM_PLACEHOLDER,         // #
    TK_IDENT_PLACEHOLDER,       // $
    TK_STRING_PLACEHOLDER,      // @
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
    TK_EMPTY_KW,                // keyword: empty
    TK_NEWLINE_KW,              // keyword: nl  — creates a TK_NEWLINE terminal node
    TK_CUT_KW,                  // keyword: cut — commit point (SYNERR-2)
    TK_CUT,                     // sentinel: cut node (epsilon-like; sets the per-rule committed flag)
    TK_RECOVER_KW,              // keyword: recover — panic-mode recovery boundary (SYNERR-3)
    TK_RECOVER,                 // sentinel: recover node (epsilon-like; installs a per-rule sync set)
    TK_LPAREN,                  // ( — opens a recover(...) sync-set list (SYNERR-3)
    TK_RPAREN,                  // ) — closes a recover(...) sync-set list (SYNERR-3)
    TK_PREDICT_KW,              // keyword: predict — FIRST-set dispatch marker (SYNERR-4)
    TK_PREDICT,                 // sentinel: predict node (epsilon-like; marks a predictive fork)
    TK_BANG,                    // ! — `predict!` suffix marking a mandatory fork (SYNERR-4b)
    // & — one character literal, mapping onto bucle::lex::TK_CHARLIT.
    //
    // APPENDED, not filed beside the other placeholders, and that placement is
    // the point: a generated parser table stores these ids as raw numbers
    // (1003 for `#`, 1005 for `@`), so inserting a value mid-enum silently
    // renumbers every id after it in three languages' committed parser
    // products. Appending costs only the loss of adjacency in this listing.
    TK_CHAR_PLACEHOLDER,
    // sentinel: Fork node (BUCLE/PARSER-2) - a choice the rule graph cannot
    // express as an alt chain, decided by the next token. Appended for the
    // reason TK_CHAR_PLACEHOLDER is.
    TK_FORK
};

// --- Buchar Syntax Specification ------------------------------------------------------
bucle::lex::LexerSpec makeSyntaxSpec();

} // namespace bucle::syntax

#endif
