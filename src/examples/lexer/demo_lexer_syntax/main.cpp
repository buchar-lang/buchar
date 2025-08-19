// demo_lexer_syntax.cpp
// Demo: configure Buchar's LexerEngine to mimic the legacy SyntaxParser::GetSyntaxSym()
// and print the resulting token stream for a syntax-definition file.

#include <iostream>
#include <iomanip>
#include <string>
#include <vector>

#include <buchar/lexer/lexer_kernel.hpp>
#include <buchar/lexer/lexer_config.hpp>
#include <buchar/lexer/lexer_engine.hpp>

using namespace buchar::lex;

// --- Custom TokenIds used only for this "syntax" mode ---
enum : TokenId {
    TK_NONTERM = 1000,          // <NonTerminal>
    TK_TERMINAL,                // 'terminal'
    TK_NUM_PLACEHOLDER,         // #
    TK_IDENT_PLACEHOLDER,       // $
    TK_CODEBLOCK,               // { ... }
    TK_ALTERNATIVE,             // ,
    TK_SEMI,                    // ;
    TK_COLON,                   // :
    TK_DOT,                     // .
    TK_ASSIGN,                  // =
    TK_LBRACK,                  // [
    TK_RBRACK                   // ]
};

// --- Buchar Syntax Specification ------------------------------------------------------
static LexerSpec makeSyntaxSpec() {
    LexerSpec spec;
    spec.identifiersCaseSensitive = false;
    spec.skipCommentsToWhitespace = true;   // remove comments as trivia
    spec.handleDirectives = false;          // not needed in syntax files

    // --- Delimiters (scanned before terminals) ---
    // <NonTerminal>
    spec.delimiters.push_back(DelimiterDef{
        "<", ">", TK_NONTERM,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // 'terminal'
    spec.delimiters.push_back(DelimiterDef{
        "'", "'", TK_TERMINAL,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // { code block }
    spec.delimiters.push_back(DelimiterDef{
        "{", "}", TK_CODEBLOCK,
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/false
    });

    // // line comment (skipped as trivia)
    spec.delimiters.push_back(DelimiterDef{
        "//", "\n", /*id*/TK_BLOCKTEXT,     // id is unused because it's trivia
        /*allowNesting*/false, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/true
    });

    // /* block comment (skipped as trivia) */
    spec.delimiters.push_back(DelimiterDef{
        "/*", "*/", /*id*/TK_BLOCKTEXT,     // id is unused because it's trivia
        /*allowNesting*/true, /*allowEscapes*/false,
        /*includeDelims*/false, /*isComment*/true
    });

    // --- Single-char terminals / placeholders ---
    auto op = [&](std::string s, TokenId id) {
        spec.terminals.push_back(TerminalDef{ s, id, /*caseSensitive*/true, /*isKeyword*/false });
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

    // Include paths: current directory by default
    spec.includePaths.push_back(".");

    return spec;
}

// --- Pretty printing helpers -------------------------------------------------
static const char* kindName(TokenKind k) {
    switch (k) {
        case TokenKind::Terminal:   return "Terminal";
        case TokenKind::Identifier: return "Identifier";
        case TokenKind::Keyword:    return "Keyword";
        case TokenKind::Number:     return "Number";
        case TokenKind::String:     return "String";
        case TokenKind::BlockText:  return "BlockText";
        case TokenKind::Directive:  return "Directive";
        case TokenKind::NewLine:    return "NewLine";
        case TokenKind::EndOfFile:  return "EOF";
        case TokenKind::Error:      return "Error";
    }
    return "?";
}


// Pretty-print in the legacy "TSymbolType" style
static const char* toIdNameAndLegacySymName(TokenId id, TokenKind kind) {
    if (kind == TokenKind::EndOfFile) return "symEndOfFile";
    switch (id) {
        case TK_NONTERM:           return "TK_NONTERM (symNonTerminal)";
        case TK_TERMINAL:          return "TK_TERMINAL (symTerminal)";
        case TK_NUM_PLACEHOLDER:   return "TK_NUM_PLACEHOLDER (symNumber)";
        case TK_IDENT_PLACEHOLDER: return "TK_IDENT_PLACEHOLDER (symIdentifier)";
        case TK_CODEBLOCK:         return "TK_CODEBLOCK (symCode)";
        case TK_ALTERNATIVE:      return "TK_ALTERNATIVE (symAlternative)";
        case TK_SEMI:              return "TK_SEMI (symSmCol)";
        case TK_COLON:             return "TK_COLON (symDblDot)";
        case TK_DOT:               return "TK_DOT (symDot)";
        case TK_ASSIGN:            return "TK_ASSIGN (symAssig)";
        case TK_LBRACK:            return "TK_LBRACK (symBra)";
        case TK_RBRACK:            return "TK_RBRACK (symKet)";
        default:                   return nullptr;
    }
}

static void printToken(const Token& t) {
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


int main(int argc, char** argv) {
    std::cout << "Buchar Demo - Lexer Engine for Buchar Syntax (c) 1995-2025 North Bohemian Computing Factory\n";
    std::cout << "Buchar's Universal Computational Hammer for Analysis and Research\n";

    std::vector<std::string> includeDirs;
    std::string filename;

    // very light arg parsing: demo_lexer_text [-I dir]* [--string] [file]
    for (int i=1; i<argc; ++i) {
        std::string a = argv[i];
        if (a == "-I" && i+1 < argc) { includeDirs.push_back(argv[++i]); continue; }
        if (a.rfind("-I",0)==0 && a.size()>2) { includeDirs.push_back(a.substr(2)); continue; }
        if (a == "--help" || a == "-h") {
            std::cout << "Usage: demo_lexer_text [-I dir]* [file]\n";
            return 0;
        }
        // assume filename
        filename = a;
    }

    LexerSpec specSyntax = makeSyntaxSpec();
    LexerEngine lexerSyntax(specSyntax);
    for (auto& dir : includeDirs) lexerSyntax.addIncludePath(dir);

    if (!filename.empty()) {
        if (!lexerSyntax.setFileName(filename)) {
            std::cerr << "Cannot open file: " << filename << "\n";
            return 1;
        }
    } 

    // Tokenize until EOF
    while (true) {
        lexerSyntax.nextSymbol();
        const Token& t = lexerSyntax.current();
        printToken(t);
        if (t.kind == TokenKind::EndOfFile) break;
    }

    std::cout << "All done.\n\n";
    return 0;
}
