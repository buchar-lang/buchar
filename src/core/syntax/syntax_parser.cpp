// syntax_parser.cpp
// Define DEBUG_PRINT_LOG to print syntax token feed

#include <buchar/syntax/syntax_parser.hpp>
#include <buchar/syntax/syntax_specs.hpp>            // makeSyntaxSpec()
#include "buchar/syntax/terminal_catalog.hpp"
#include <buchar/lexer/lexer_kernel.hpp>
#include <buchar/lexer/lexer_engine.hpp>

namespace buchar::syntax {

using buchar::lex::LexerEngine;
using buchar::lex::LexerSpec;
using buchar::lex::Token;
using buchar::lex::TokenKind;
using buchar::lex::TokenId;

//------------------------------------------------------------------------------
// Private implementation
//------------------------------------------------------------------------------
struct SyntaxParser::Impl {
    LexerEngine L;
    TerminalCatalog* termSink = nullptr; 

    Impl() : L(makeSyntaxSpec()) {}

    void addIncludePath(std::string dir) {
        L.addIncludePath(std::move(dir));
    }

    // Debug-printing peek/consume wrappers that return by value
    Token peek() const {
        Token t = L.current();
        #ifdef DEBUG_PRINT_LOG
        std::cout << "peek():     ";
        printToken(t);
        #endif
        return t;
    }

    Token consume() {
        L.nextSymbol();
        Token t = L.current();
        #ifdef DEBUG_PRINT_LOG
        std::cout << "consume():  ";
        printToken(t);
        #endif
        return t;
    }

    bool atEnd() const {
        return L.current().kind == TokenKind::EndOfFile;
    }
};

// -----------------------------------------------------------------------------
// SyntaxParser ctor/dtor/move
// -----------------------------------------------------------------------------
SyntaxParser::SyntaxParser()
    : P_(std::make_unique<Impl>())
    , isValid(false)
    , optLogVerbosity(0)
    , optPrintCode(false)
{
    listRule = nullptr;
    endRule  = nullptr;
    startRule = nullptr;
}

SyntaxParser::~SyntaxParser() = default;
SyntaxParser::SyntaxParser(SyntaxParser&&) noexcept = default;
SyntaxParser& SyntaxParser::operator=(SyntaxParser&&) noexcept = default;

//------------------------------------------------------------------------------
// Configuration
//------------------------------------------------------------------------------
void SyntaxParser::setTerminalCatalog(TerminalCatalog* tc) noexcept { P_->termSink = tc; }
void SyntaxParser::addIncludePath(std::string dir) { P_->addIncludePath(std::move(dir)); }
void SyntaxParser::setVerbosity(int verbosity)     { optLogVerbosity = verbosity; }
void SyntaxParser::setPrintCode(bool print)        { optPrintCode = print; }

// -----------------------------------------------------------------------------
// Centralized token API
// -----------------------------------------------------------------------------
Token SyntaxParser::peek() const          { return P_->peek(); }
Token SyntaxParser::consume()             { return P_->consume(); }
bool  SyntaxParser::atEnd() const         { return P_->atEnd(); }

bool SyntaxParser::match(TokenId id) {
    if (peek().id == id) { consume(); return true; }
    return false;
}
void SyntaxParser::expect(TokenId id, const char* msg) {
    if (!match(id)) Error(msg, /*errCode*/ 9001);
}

// -----------------------------------------------------------------------------
// Logging / Error
// -----------------------------------------------------------------------------
void SyntaxParser::Log(const std::string& message, int verbosity /*=1*/) {
    if (verbosity <= optLogVerbosity) {
        printf("%s\n", message.c_str());
    }
}

void SyntaxParser::Error(const std::string& message, int errorCode) {
    printf("Error #%d: Error in the syntax on the line %d, character %d: %s.\n",
           errorCode, P_->L.currentLine(), P_->L.currentColumn() - 1, message.c_str());
    error = errorCode;
    // Keep existing behavior (hard-exit). If you want non-fatal parsing, remove the next line.
    exit(666);
}

// -----------------------------------------------------------------------------
// Rule Finding
// -----------------------------------------------------------------------------
void SyntaxParser::FindRule(const std::string& S, PRule& currentRule) {
    PRule searchRule = listRule;
    endRule->ruleName = S;
    while (searchRule->ruleName != S) {
        searchRule = searchRule->nextRule;
    }
    if (searchRule == endRule) {
        endRule = std::make_shared<TRule>();
        searchRule->nextRule = endRule;
        searchRule->inputNode = nullptr;
    }
    currentRule = searchRule;
}

// -----------------------------------------------------------------------------
// Helpers
// -----------------------------------------------------------------------------
static inline bool isFactorStart(TokenId id) noexcept {
    switch (id) {
        case TK_NONTERM:
        case TK_TERMINAL:
        case TK_NUM_PLACEHOLDER:
        case TK_IDENT_PLACEHOLDER:
        case TK_LBRACK:
            return true;
        default:
            return false;
    }
}

void SyntaxParser::maybeAttachCode(PNode& node) {
    if (match(TK_COLON)) {
        if (peek().id != TK_CODEBLOCK) {
            Error("Expected code {...} after ':'", 2);
            return;
        } else {
            node->code = peek().lexeme;
        }
        consume(); // consume TK_CODEBLOCK
        // leave lookahead on next token
    }
}

// -----------------------------------------------------------------------------
// Factor Node
// Contract: consumes ≥1 token on success.
// Leaves lookahead at the first token NOT part of the factor (or right after the code block tail).
// -----------------------------------------------------------------------------
void SyntaxParser::FactorNode(PNode& startNode, PNode& endNode) {
    const Token t = peek();

    if (t.id == TK_NONTERM || t.id == TK_TERMINAL ||
        t.id == TK_NUM_PLACEHOLDER || t.id == TK_IDENT_PLACEHOLDER)
    {
        if (t.id == TK_NONTERM) {
            PRule currentRule;
            FindRule(t.lexeme, currentRule);
            consume(); // eat NONTERM
            startNode = std::make_shared<TNode>(currentRule, nullptr, nullptr);
        } else if (t.id == TK_TERMINAL) {
            startNode = std::make_shared<TNode>(t.lexeme, nullptr, nullptr);

            // terminalSymbols.insert(t.lexeme);

            // NEW: record the terminal spelling (first-seen order preserved by the catalog)
            if (P_->termSink) {
                // If you can obtain the current rule name here, pass it as the 2nd arg for diagnostics.
                // e.g., P_->termSink->note(t.lexeme, currentRuleName, /*forcedId*/ -1);
                P_->termSink->note(t.lexeme);
            }

            consume(); // eat TERMINAL
        } else { // placeholders
            startNode = std::make_shared<TNode>(t.id, nullptr, nullptr);
            consume(); // eat placeholder
        }

        endNode = startNode;
        maybeAttachCode(startNode);
        return;
    }

    if (t.id == TK_LBRACK) {
        consume(); // '['
        PNode aNode, lastInner;
        TermNode(startNode, aNode, lastInner);

        // path when optional is taken:
        lastInner->nextNode = startNode;

        // path when optional is skipped:
        PNode skip = std::make_shared<TNode>("", nullptr, nullptr); // epsilon
        aNode->altNode = skip;
        endNode = skip;

        if (!match(TK_RBRACK)) {
            Error("Expected ']' after '['", 3);
        }
        return;
    }

    Error("Expected non-terminal, terminal, identifier, number or '['", 4);
}

// -----------------------------------------------------------------------------
// Term Node
// Contract: parses one or more factors in sequence.
// Returns: startNode points to the first factor node; endNode to last;
// 'last' is an alias of endNode (kept for compatibility with your wiring).
// -----------------------------------------------------------------------------
void SyntaxParser::TermNode(PNode& startNode, PNode& endNode, PNode& last) {
    PNode a;
    FactorNode(startNode, a);
    endNode = a;

    while (isFactorStart(peek().id)) {
        PNode b;
        FactorNode(a->nextNode, b);
        a->altNode = nullptr;
        a = b;
    }

    maybeAttachCode(a);
    last = a;
}

// -----------------------------------------------------------------------------
// Expression Node
// Contract: parses a term and zero or more ", term" alternatives.
// -----------------------------------------------------------------------------
void SyntaxParser::ExpressionNode(PNode& startNode, PNode& endNode) {
    PNode a, last;
    TermNode(startNode, a, last);
    last->nextNode = nullptr;

    while (peek().id == TK_ALTERNATIVE) {
        consume(); // ','
        PNode b, lastB;
        TermNode(a->altNode, b, lastB);
        lastB->nextNode = nullptr;
        a = b;
    }
    endNode = a;
}

// -----------------------------------------------------------------------------
// Syntax Parsing
// -----------------------------------------------------------------------------
bool SyntaxParser::parseSyntaxFile(const std::string& fileName) {
    Log("Parsing syntax file: " + fileName, 0);

    if (!fileName.empty()) {
        if (!P_->L.setFileName(fileName)) {
            Error("Unable to open syntax file: " + fileName, 6);
            return false;
        }
        // --- PRIME THE LEXER: advance once to materialize the first token
        consume();
    }

    unsigned int rulesCount = 0;
    endRule  = std::make_shared<TRule>("\x01", nullptr, nullptr);
    listRule = endRule;
    FindRule("start", startRule);

    // Drive by lookahead only; no priming consume.
    while (!atEnd()) {
        if (peek().id != TK_NONTERM) {
            Error("Expected <NonTerminal> at rule start", 10);
            return false; // or panic-mode recovery if you prefer
        }

        PRule h;
        FindRule(peek().lexeme, h);
        consume();                 // eat rule name

        expect(TK_ASSIGN, "Expected '=' after rule name");

        ExpressionNode(h->inputNode, startNode);
        startNode->altNode = nullptr;
        rulesCount++;

        if (match(TK_DOT)) {
            // ended by '.'
        } else {
            expect(TK_SEMI, "Expected ';' after rule");
        }
    }

    // Undefined nonterminal check
    auto it = listRule;
    isValid = true;
    while (it != endRule) {
        if (it->inputNode == nullptr) {
            Error("Undefined symbol '" + it->ruleName + "'", 9);
            isValid = false;
        }
        it = it->nextRule;
    }
    if (!isValid) return false;

    Log("Compiled " + std::to_string(rulesCount) + " rules", 0);
    return true;
}

// -----------------------------------------------------------------------------
// Printing
// -----------------------------------------------------------------------------
void SyntaxParser::PrintNodes(const PNode printNode, const PNode stopNode, int depth) {
    if (!printNode) {
        std::cout << std::endl;
        return;
    }

    // Detect cycles through the recursion stack
    PNode testNode = stopNode;
    while (testNode) {
        if (testNode->altNode == printNode) {
            Log(" ... ", 2);
            return;
        }
        testNode = testNode->nextNode;
    }

    testNode = std::make_shared<TNode>("", stopNode, printNode);

    for (int i = 0; i < 1; ++i) std::cout << "  ";

    if (printNode->isTerminal) {
        printf("'%s' ", printNode->terminalLexeme.c_str());
    } else {
        printf("[%s]", printNode->nonterminalSymbol->ruleName.c_str());
    }
    if ((!printNode->code.empty()) && optPrintCode) {
        printf(": {%s}", printNode->code.c_str());
    }

    PrintNodes(printNode->nextNode, testNode, depth);

    if (printNode->altNode) {
        printf("  | ");
        PrintNodes(printNode->altNode, nullptr, 1);
    }
}

void SyntaxParser::PrintRules(const PRule printRule) {
    if (!printRule) return;

    printf("\n[%s] = \n", printRule->ruleName.c_str());

    if (printRule->inputNode) {
        PrintNodes(printRule->inputNode, nullptr);
    }

    if (printRule->nextRule) {
        PrintRules(printRule->nextRule);
    }
}

void SyntaxParser::printSyntax() {
    Log("Syntax rules:", 0);
    PrintRules(startRule);
}

// -----------------------------------------------------------------------------
// Accessors
// -----------------------------------------------------------------------------
const PRule& SyntaxParser::getStartRule() const noexcept { return startRule; }
const std::unordered_set<std::string>& SyntaxParser::getTerminals() const noexcept {
    return terminalSymbols;
}

const int SyntaxParser::getError() const noexcept {
    return error;
}

} // namespace buchar::syntax
