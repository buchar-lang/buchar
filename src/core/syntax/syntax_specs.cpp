//syntax_specs.cpp

#include <iostream>
#include <iomanip>

#include <buchar/syntax/syntax_specs.hpp> // Include the Syntax Specification header
#include <buchar/lexer/lexer_kernel.hpp> // Include LexerSpec definition
#include <buchar/lexer/lexer_config.hpp> // Include LexerConfig definition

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

const char* kindName(buchar::lex::TokenKind kind) {
    switch (kind) {
        case buchar::lex::TokenKind::Terminal:   return "Terminal";
        case buchar::lex::TokenKind::Identifier: return "Identifier";
        case buchar::lex::TokenKind::Keyword:    return "Keyword";
        case buchar::lex::TokenKind::Number:     return "Number";
        case buchar::lex::TokenKind::String:     return "String";
        case buchar::lex::TokenKind::BlockText:  return "BlockText";
        case buchar::lex::TokenKind::Directive:  return "Directive";
        case buchar::lex::TokenKind::NewLine:    return "NewLine";
        case buchar::lex::TokenKind::EndOfFile:  return "EOF";
        case buchar::lex::TokenKind::Error:      return "Error";
    }
    return "?";
}

const char* toIdNameAndLegacySymName(buchar::lex::TokenId id, buchar::lex::TokenKind kind) {
    if (kind == buchar::lex::TokenKind::EndOfFile) return "symEndOfFile";
    switch (id) {
        case TK_EMPTY:             return "TK_EMPTY (symEmpty)";
        case TK_NONTERM:           return "TK_NONTERM (symNonTerminal)";
        case TK_TERMINAL:          return "TK_TERMINAL (symTerminal)";
        case TK_NUM_PLACEHOLDER:   return "TK_NUM_PLACEHOLDER (symNumber)";
        case TK_IDENT_PLACEHOLDER: return "TK_IDENT_PLACEHOLDER (symIdentifier)";
        case TK_CODEBLOCK:         return "TK_CODEBLOCK (symCode)";
        case TK_ALTERNATIVE:       return "TK_ALTERNATIVE (symAlternative)";
        case TK_SEMI:              return "TK_SEMI (symSmCol)";
        case TK_COLON:             return "TK_COLON (symDblDot)";
        case TK_DOT:               return "TK_DOT (symDot)";
        case TK_ASSIGN:            return "TK_ASSIGN (symAssig)";
        case TK_LBRACK:            return "TK_LBRACK (symBra)";
        case TK_RBRACK:            return "TK_RBRACK (symKet)";
        default:                   return nullptr;
    }
}

void printToken(const buchar::lex::Token& t) {
    const char* idname = toIdNameAndLegacySymName(t.id, t.kind);
    std::cout << std::setw(4) << t.loc.fileId << ':'
              << std::setw(4) << t.loc.line   << ':'
              << std::setw(3) << t.loc.column << "  "
              << std::left << std::setw(10) << kindName(t.kind) << std::right
              << "  id=" << t.id;
    if (idname) std::cout << " (" << idname << ")";

    // Show lexeme for non-punctuators or when present
    if (!t.lexeme.empty()) {
        std::cout << "  lexeme=\"";
        for (unsigned char c : t.lexeme) {
            if (c == '\\')      std::cout << "\\\\";
            else if (c == '"')   std::cout << "\\\"";
            else if (c == '\n')  std::cout << "\\n";
            else if (c == '\r')  std::cout << "\\r";
            else if (c == '\t')  std::cout << "\\t";
            else                  std::cout << c;
        }
        std::cout << '"';
    }
    std::cout << '\n';
}


} // namespace buchar::syntax
