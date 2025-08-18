//syntax_specs.cpp

#include "syntax_specs.hpp" // Include the Syntax Specification header
#include "lexer/lexer_kernel.hpp" // Include LexerSpec definition
#include "lexer/lexer_config.hpp" // Include LexerConfig definition

namespace buchar::syntax {

// --- Buchar Syntax Specification ------------------------------------------------------
buchar::lex::LexerSpec makeSyntaxSpec() {
    buchar::lex::LexerSpec spec;
    spec.identifiersCaseSensitive = false;
    spec.skipCommentsToWhitespace = true;   // remove comments as trivia
    spec.handleDirectives = false;          // not needed in syntax files

    // --- Delimiters (scanned before terminals) ---
    // <NonTerminal>
    spec.delimiters.push_back(buchar::lex::DelimiterDef{
        "<", ">", TK_NONTERM,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // 'terminal'
    spec.delimiters.push_back(buchar::lex::DelimiterDef{
        "'", "'", TK_TERMINAL,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // { code block }
    spec.delimiters.push_back(buchar::lex::DelimiterDef{
        "{", "}", TK_CODEBLOCK,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // // line comment (skipped as trivia)
    spec.delimiters.push_back(buchar::lex::DelimiterDef{
        "//", "\n", /*id*/0,     // id is unused because it's trivia
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/true
    });

    // /* block comment (skipped as trivia) */
    spec.delimiters.push_back(buchar::lex::DelimiterDef{
        "/*", "*/", /*id*/0,     // id is unused because it's trivia
        /*allowNesting*/true, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/true
    });

    // --- Single-char terminals / placeholders ---
    auto op = [&](std::string s, buchar::lex::TokenId id) {
        spec.terminals.push_back(buchar::lex::TerminalDef{ s, id, /*caseSensitive*/true, /*isKeyword*/false });
    };

    op(",", TK_ALTERNATIVE);
    op(";", TK_SEMI);
    op(":", TK_COLON);
    op(".", TK_DOT);
    op("=", TK_ASSIGN);
    op("[", TK_LBRACK);
    op("]", TK_RBRACK);
    op("#", TK_NUM_PLACEHOLDER);     // legacy: emit <number>
    op("$", TK_IDENT_PLACEHOLDER);   // legacy: emit <identifier>

    return spec;
}

} // namespace buchar::syntax
