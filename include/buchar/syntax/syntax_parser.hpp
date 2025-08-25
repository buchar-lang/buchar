// =============================================
// File: syntax_parser.hpp (revised)
// =============================================
// This file is part of the Buchar project, which implements a syntax parser
// using a syntax-rules-driven approach. The parser is designed to analyze and
// validate syntax based on predefined rules, and it is capable of handling
// various programming constructs.

#ifndef BUCHAR_SYNTAX_PARSER_HPP
#define BUCHAR_SYNTAX_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <fstream>
#include <initializer_list>

#include <buchar/syntax/syntax_kernel.hpp>
#include <buchar/lexer/lexer_kernel.hpp> // Token, TokenId, TokenKind

namespace buchar {
    namespace lex {
        class LexerEngine;
        struct LexerSpec;
        struct Token;
        enum class TokenKind : uint8_t;
        using TokenId = unsigned;
    }
}

namespace buchar::syntax {

class TerminalCatalog; 

// -----------------------------------------------------------------------------
// SyntaxParser: syntax-rules-driven parser building an NFA-like rule graph
// -----------------------------------------------------------------------------
class SyntaxParser {
public:
    explicit SyntaxParser();
    ~SyntaxParser();

    SyntaxParser(SyntaxParser&&) noexcept;
    SyntaxParser& operator=(SyntaxParser&&) noexcept;

    SyntaxParser(const SyntaxParser&) = delete;
    SyntaxParser& operator=(const SyntaxParser&) = delete;

    // Configuration
    void setTerminalCatalog(TerminalCatalog* tc) noexcept;
    void setVerbosity(int verbosity);
    void setPrintCode(bool print);
    void addIncludePath(std::string dir);

    // Accessors
    const PRule& getStartRule() const noexcept;
    const int getError() const noexcept;

    // Entrypoints
    bool parseSyntaxFile(const std::string& fileName);
    //bool parseSyntaxString(const std::string& virtualName, const std::string& text);

    // Debug print
    void printSyntax();

private:
    struct Impl;                       // hidden implementation
    std::unique_ptr<Impl> P_;          // compilation firewall

    PRule listRule{}, endRule{}, startRule{};
    PNode startNode{}, endNode{};
    bool isValid{false};
    int  optLogVerbosity{0};
    bool optPrintCode{false};
    int  error{0};

    // Track current rule (root → current) for consistent error messages.
    std::vector<std::string> ruleStack_;

    struct RuleScope {
        SyntaxParser* self;
        bool active{true};
        explicit RuleScope(SyntaxParser* s, const std::string& name) : self(s) {
            self->ruleStack_.push_back(name);
        }
        ~RuleScope() {
            if (active && self && !self->ruleStack_.empty()) self->ruleStack_.pop_back();
        }
        RuleScope(const RuleScope&) = delete;
        RuleScope& operator=(const RuleScope&) = delete;
    };    

    //--- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);

    // Unified, quiet diagnostics helpers
    std::string prettyExpectedToken(buchar::lex::TokenId id) const;     // from SYNTAX LexerSpec
    std::string formatGotToken(const buchar::lex::Token& t) const;      // "got ..."
    bool expectAndConsume(buchar::lex::TokenId id, const char* context);// expect X else Error
    static bool isFactorStart(buchar::lex::TokenId id);                 // FIRST(Factor)
    std::string joinExpected(std::initializer_list<buchar::lex::TokenId> ids) const;

    //--- Centralized token API (safe: returns by value)
    buchar::lex::Token peek() const;              // current token (no advance)
    buchar::lex::Token consume();                 // advance and return new current
    bool match(buchar::lex::TokenId id);          // if peek()==id, consume() and return true
    bool atEnd() const;

    //--- Helpers
    void maybeAttachCode(PNode& node);            // handle optional ": { code }"
    void FindRule(const std::string& S, PRule& h);

    //--- Recursive-descent pieces
    void FactorNode(PNode& startNode, PNode& endNode);
    void TermNode(PNode& startNode, PNode& endNode, PNode& last);
    void ExpressionNode(PNode& startNode, PNode& endNode);

    //--- Printing
    void PrintNodes(const PNode printNode, const PNode stopNode, int depth = 0);
    void PrintRules(const PRule printRule);
};

} // namespace buchar::syntax

#endif // BUCHAR_SYNTAX_PARSER_HPP
