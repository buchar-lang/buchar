// =============================================
// File: src\core\syntax\syntax_specs.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/syntax_specs.hpp> // Include the Syntax Specification header
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp> // Include LexerSpec definition
#include <bucle/compiler/frontend/lexer/lexer_config.hpp> // Include LexerConfig definition

namespace bucle::syntax {

// --- Buchar Syntax Specification ------------------------------------------------------
bucle::lex::LexerSpec makeSyntaxSpec() {
    bucle::lex::LexerSpec spec;
    spec.identifiersCaseSensitive = false;
    spec.skipCommentsToWhitespace = true;   // remove comments as trivia
    spec.handleDirectives = true;          // not needed in syntax files

    // --- Delimiters (scanned before terminals) ---
    // <NonTerminal>
    spec.delimiters.push_back(bucle::lex::DelimiterDef{
        "<", ">", "TK_NONTERM", TK_NONTERM,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // 'terminal'
    spec.delimiters.push_back(bucle::lex::DelimiterDef{
        "'", "'", "TK_TERMINAL", TK_TERMINAL,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });
    spec.delimiters.push_back(bucle::lex::DelimiterDef{
        "\"", "\"", "TK_TERMINAL", TK_TERMINAL,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // { code block }
    spec.delimiters.push_back(bucle::lex::DelimiterDef{
        "{", "}", "TK_CODEBLOCK", TK_CODEBLOCK,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // // line comment (skipped as trivia)
    spec.delimiters.push_back(bucle::lex::DelimiterDef{
        "//", "\n", "TK_LINE_COMMENT", /*id*/0,     // id is unused because it's trivia
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/true
    });

    // /* block comment (skipped as trivia) */
    spec.delimiters.push_back(bucle::lex::DelimiterDef{
        "/*", "*/", "TK_BLOCK_COMMENT", /*id*/0,     // id is unused because it's trivia
        /*allowNesting*/true, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/true
    });

    // --- Single-char terminals / placeholders ---
    auto op = [&](std::string s, std::string name, bucle::lex::TokenId id) {
        spec.terminals.push_back(bucle::lex::TerminalDef{ s, name, id, /*caseSensitive*/true, /*isKeyword*/false });
    };

    op(",", "TK_ALTERNATIVE", TK_ALTERNATIVE);
    op(";", "TK_SEMI", TK_SEMI);
    op(":", "TK_COLON", TK_COLON);
    op(".", "TK_DOT", TK_DOT);
    op("=", "TK_ASSIGN", TK_ASSIGN);
    op("[", "TK_LBRACK", TK_LBRACK);
    op("]", "TK_RBRACK", TK_RBRACK);
    op("#", "TK_NUM_PLACEHOLDER", TK_NUM_PLACEHOLDER);          // legacy: emit <number>
    op("$", "TK_IDENT_PLACEHOLDER", TK_IDENT_PLACEHOLDER);      // legacy: emit <identifier>
    op("@", "TK_STRING_PLACEHOLDER", TK_STRING_PLACEHOLDER);    // legacy: emit <string>
    op("&", "TK_CHAR_PLACEHOLDER", TK_CHAR_PLACEHOLDER);        // emit <char>
    op("*", "TK_STAR", TK_STAR);
    op("+", "TK_PLUS", TK_PLUS);
    op("?", "TK_QMARK", TK_QMARK);
    op("empty", "TK_EMPTY_KW", TK_EMPTY_KW);
    op("nl", "TK_NEWLINE_KW", TK_NEWLINE_KW);                   // newline terminal node
    op("cut", "TK_CUT_KW", TK_CUT_KW);                         // commit point (SYNERR-2)
    op("recover", "TK_RECOVER_KW", TK_RECOVER_KW);             // recovery boundary (SYNERR-3)
    op("(", "TK_LPAREN", TK_LPAREN);                           // opens recover(...) sync set (SYNERR-3)
    op(")", "TK_RPAREN", TK_RPAREN);                           // closes recover(...) sync set (SYNERR-3)
    op("predict", "TK_PREDICT_KW", TK_PREDICT_KW);            // predictive dispatch marker (SYNERR-4)
    op("!", "TK_BANG", TK_BANG);                              // `predict!` mandatory-fork suffix (SYNERR-4b)

    return spec;
}

} // namespace bucle::syntax
