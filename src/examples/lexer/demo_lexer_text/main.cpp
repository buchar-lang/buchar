// =============================================
// File: src\examples\lexer\demo_lexer_text\main.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <iostream>
#include <iomanip>
#include <string>
#include <vector>
#include <cstdlib>
#include <cstring>

// Pull in the lexer public surface
#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp>
#include <bucle/compiler/frontend/lexer/token_print.hpp>    // print_token(...)

using namespace bucle::lex;

// --- Demo specification ------------------------------------------------------
static LexerSpec makeDemoSpec(bool identCaseSensitive=true) {
    LexerSpec spec;
    spec.identifiersCaseSensitive = identCaseSensitive;
    spec.skipCommentsToWhitespace = true;
    spec.handleDirectives = true; // enable #include

    // Keywords (case-insensitive demo)
    auto kw = [&](std::string s, std::string name, TokenId id){
        TerminalDef t; t.spelling = std::move(s); t.id = id; t.name = std::move(name); t.isKeyword = true; t.caseSensitive = false; spec.terminals.push_back(std::move(t));
    };

    // User terminal id block (1000+ just to keep them away from builtins)
    enum : TokenId {
        TK_EQ=1001, 
        TK_EQEQ=1002, 
        TK_EQEQEQ=1003,
        TK_GT=1004, 
        TK_GTE=1005, 
        TK_NE=1006, 
        TK_LT=1007,
        TK_PLUS=1008, 
        TK_MINUS=1009, 
        TK_STAR=1010, 
        TK_SLASH=1011,
        TK_LPAREN=1012, 
        TK_RPAREN=1013,
        TK_LBRACE=1014, 
        TK_RBRACE=1015,
        TK_SEMI=1016, 
        TK_COMMA=1017,
        TK_QMARK=1018, 
        TK_COLON=1019,
        TK_CARET=1020, 
        TK_DOT=1021
    };

    // Operators / punctuators
    auto op = [&](const char* s, const char* name, TokenId id){ TerminalDef t; t.spelling=s; t.id=id; t.name=name; t.isKeyword=false; spec.terminals.push_back(t); };
    op("===", "TK_EQEQEQ", TK_EQEQEQ);
    op("==",  "TK_EQEQ",  TK_EQEQ);
    op("=",   "TK_EQ",   TK_EQ);
    op(">=",  "TK_GTE",  TK_GTE);
    op(">",   "TK_GT",   TK_GT);
    op("<>",  "TK_NE",   TK_NE);
    op("<",   "TK_LT",   TK_LT);
    op("+",   "TK_PLUS", TK_PLUS);
    op("-",   "TK_MINUS",TK_MINUS);
    op("*",   "TK_STAR", TK_STAR);
    op("/",   "TK_SLASH", TK_SLASH);
    op("(",   "TK_LPAREN", TK_LPAREN);
    op(")",   "TK_RPAREN", TK_RPAREN);
    op("{",   "TK_LBRACE", TK_LBRACE);
    op("}",   "TK_RBRACE", TK_RBRACE);
    op(";",   "TK_SEMI", TK_SEMI);
    op(",",   "TK_COMMA", TK_COMMA);
    op("?",   "TK_QMARK", TK_QMARK);
    op(":",   "TK_COLON", TK_COLON);
    op("^",   "TK_CARET", TK_CARET);
    op(".",   "TK_DOT", TK_DOT);

    // Keywords
    kw("mod",   "TK_MOD", 2001);
    kw("div",   "TK_DIV", 2002);
    kw("model", "TK_MODEL", 2003);
    kw("end",   "TK_END", 2004);
    kw("needs", "TK_NEEDS", 2005);

    // Delimiters: strings and comments
    DelimiterDef dq; dq.open="\""; dq.close="\""; dq.id=TK_STRING; dq.name="TK_STRING"; dq.allowEscapes=true; dq.includeDelims=false; spec.delimiters.push_back(dq);
    DelimiterDef sq; sq.open="'";   sq.close="'";   sq.id=TK_STRING; sq.name="TK_STRING"; sq.allowEscapes=true; sq.includeDelims=false; spec.delimiters.push_back(sq);

    // Block comment /* ... */
    DelimiterDef bc; bc.open="/*"; bc.close="*/"; bc.id=TK_BLOCKTEXT; bc.name="TK_BLOCKCOMMENT"; bc.isComment=true; bc.allowNesting=true; spec.delimiters.push_back(bc);
    // Line comment // ... \n (we treat end-of-line as the close token)
    DelimiterDef lc; lc.open="//"; lc.close="\n"; lc.id=TK_BLOCKTEXT; lc.name="TK_LINECOMMENT"; lc.isComment=true; lc.allowNesting=false; lc.includeDelims=false; spec.delimiters.push_back(lc);

    // Example: if you want <...> blocks, uncomment the following. WARNING: this
    // will consume any '<' start as a block, before terminals. Only enable if that is intended.
    // DelimiterDef angle; angle.open="<"; angle.close=">"; angle.id=T_BLOCKTEXT; angle.allowNesting=false; spec.delimiters.push_back(angle);

    // Include paths: current directory by default
    spec.includePaths.push_back(".");

    return spec;
}

// --- Main --------------------------------------------------------------------
int main(int argc, char** argv) {
    std::ios::sync_with_stdio(false);
    std::cout << "Buchar Demo - Lexer Engine (c) 2025-2026 Pavel Mokry\n";
    std::cout << "Bucle's Unified Chassis for Language Engineering\n";

    std::vector<std::string> includeDirs;
    std::string filename;
    bool useString = false;
    bool identCaseSensitive = true;

    // very light arg parsing: demo_lexer_text [-I dir]* [--string] [file]
    for (int i=1; i<argc; ++i) {
        std::string a = argv[i];
        if (a == "-I" && i+1 < argc) { includeDirs.push_back(argv[++i]); continue; }
        if (a.rfind("-I",0)==0 && a.size()>2) { includeDirs.push_back(a.substr(2)); continue; }
        if (a == "--string") { useString = true; continue; }
        if (a == "--ident-ci") { identCaseSensitive = false; continue; }
        if (a == "--help" || a == "-h") {
            std::cout << "Usage: demo_lexer_text [-I dir]* [--ident-ci] [--string] [file]\n";
            return 0;
        }
        // assume filename
        filename = a;
    }

    LexerSpec spec = makeDemoSpec(identCaseSensitive);
    LexerEngine L(spec);
    for (auto& dir : includeDirs) L.addIncludePath(dir);

    // Cached token-name lookup (TerminalDef.name / DelimiterDef.name)
    TokenNameIndex names(spec);

    std::string demo =
R"(//Demo program for Buchar lexer
#include "missing_file.xyz"
model MyModel {
    a = 1;
    b = 2.5e-3;
    // this is a line comment
    c = a == b ? 0 : 1;
    text = "Hello \"world\"";
    /* block comment with { braces } inside */
    needs math.units;
    mod div modelName divisionTitle
}
)";

    if (!useString && !filename.empty()) {
        if (!L.setFileName(filename)) {
            std::cerr << "Cannot open file: " << filename << "\n";
            return 1;
        }
    } else {
        L.setString("<demo>", demo);
    }

    // Tokenize until EOF
    while (true) {
        L.nextSymbol();
        const Token& t = L.current();
        print_token(t, names);
        if (t.kind == TokenKind::EndOfFile) break;
    }

    std::cout << "All done.\n\n";
    return 0;
}
