#include <iostream>
#include <iomanip>
#include <string>
#include <vector>
#include <cstdlib>
#include <cstring>

// Pull in the lexer public surface
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/lexer_config.hpp>
#include <buchar/lexer/lexer_kernel.hpp>

using namespace buchar::lex;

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

static const char* builtinIdName(TokenId id) {
    switch (id) {
        case TK_INVALID:    return "TK_INVALID";
        case TK_EOF:        return "TK_EOF";
        case TK_NEWLINE:    return "TK_NEWLINE";
        case TK_ERROR:      return "TK_ERROR";
        case TK_IDENTIFIER: return "TK_IDENTIFIER";
        case TK_NUMBER:     return "TK_NUMBER";
        case TK_STRING:     return "TK_STRING";
        case TK_BLOCKTEXT:  return "TK_BLOCKTEXT";
        case TK_DIRECTIVE:  return "TK_DIRECTIVE";
        default: return nullptr; // user-defined terminals
    }
}

static const char* userIdName(TokenId id) {
    switch (id) {
        case 1001:      return "TK_EQ";
        case 1002:    return "TK_EQEQ";
        case 1003:  return "TK_EQEQEQ";
        case 1004:      return "TK_GT";
        case 1005:     return "TK_GTE";
        case 1006:      return "TK_NE";
        case 1007:      return "TK_LT";
        case 1008:    return "TK_PLUS";
        case 1009:   return "TK_MINUS";
        case 1010:    return "TK_STAR";
        case 1011:   return "TK_SLASH";
        case 1012:  return "TK_LPAREN";
        case 1013:  return "TK_RPAREN";
        case 1014:  return "TK_LBRACE";
        case 1015:  return "TK_RBRACE";
        case 1016:    return "TK_SEMI";
        case 1017:   return "TK_COMMA";
        case 1018:   return "TK_QMARK";
        case 1019:   return "TK_COLON";
        case 1020:   return "TK_CARET";
        case 1021:   return "TK_DOT";
        default: return nullptr; // user-defined terminals
    }
}

static void printToken(const Token& t) {
    const char* idname = builtinIdName(t.id);
    if (!idname) {
        idname = userIdName(t.id); 
    }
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

// --- Demo specification ------------------------------------------------------
static LexerSpec makeDemoSpec(bool identCaseSensitive=true) {
    LexerSpec spec;
    spec.identifiersCaseSensitive = identCaseSensitive;
    spec.skipCommentsToWhitespace = true;
    spec.handleDirectives = true; // enable #include

    // Keywords (case-insensitive demo)
    auto kw = [&](std::string s, TokenId id){
        TerminalDef t; t.spelling = std::move(s); t.id = id; t.isKeyword = true; t.caseSensitive = false; spec.terminals.push_back(std::move(t));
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
    auto op = [&](const char* s, TokenId id){ TerminalDef t; t.spelling=s; t.id=id; t.isKeyword=false; spec.terminals.push_back(t); };
    op("===", TK_EQEQEQ);
    op("==",  TK_EQEQ);
    op("=",   TK_EQ);
    op(">=",  TK_GTE);
    op(">",   TK_GT);
    op("<>",  TK_NE);
    op("<",   TK_LT);
    op("+",   TK_PLUS);
    op("-",   TK_MINUS);
    op("*",   TK_STAR);
    op("/",   TK_SLASH);
    op("(",   TK_LPAREN);
    op(")",   TK_RPAREN);
    op("{",   TK_LBRACE);
    op("}",   TK_RBRACE);
    op(";",   TK_SEMI);
    op(",",   TK_COMMA);
    op("?",   TK_QMARK);
    op(":",   TK_COLON);
    op("^",   TK_CARET);
    op(".",   TK_DOT);

    // Keywords
    kw("mod",   2001);
    kw("div",   2002);
    kw("model", 2003);
    kw("end",   2004);
    kw("needs", 2005);

    // Delimiters: strings and comments
    DelimiterDef dq; dq.open="\""; dq.close="\""; dq.id=TK_STRING; dq.allowEscapes=true; dq.includeDelims=false; spec.delimiters.push_back(dq);
    DelimiterDef sq; sq.open="'";   sq.close="'";   sq.id=TK_STRING; sq.allowEscapes=true; sq.includeDelims=false; spec.delimiters.push_back(sq);

    // Block comment /* ... */
    DelimiterDef bc; bc.open="/*"; bc.close="*/"; bc.id=TK_BLOCKTEXT; bc.isComment=true; bc.allowNesting=true; spec.delimiters.push_back(bc);
    // Line comment // ... \n (we treat end-of-line as the close token)
    DelimiterDef lc; lc.open="//"; lc.close="\n"; lc.id=TK_BLOCKTEXT; lc.isComment=true; lc.allowNesting=false; lc.includeDelims=false; spec.delimiters.push_back(lc);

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
    std::cout << "Buchar Demo - Lexer Engine (c) 1995-2025 North Bohemian Computing Factory\n";
    std::cout << "Buchar's Universal Computational Hammer for Analysis and Research\n";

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
        printToken(t);
        if (t.kind == TokenKind::EndOfFile) break;
    }

    std::cout << "All done.\n\n";
    return 0;
}
