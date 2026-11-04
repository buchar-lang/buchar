// =============================================
// File: include\bucle\syntax\syntax_parser.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_PARSER_HPP
#define BUCLE_SYNTAX_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <fstream>
#include <initializer_list>

#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>
#include <bucle/compiler/frontend/syntax/syntax_specs.hpp>       // <- makeSyntaxSpec() for SYNTAX lexer
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>        // Token, TokenId, TokenKind
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>        // LexerSpec
#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>        // LexerEngine

namespace bucle::syntax {

class TerminalCatalog;

// -----------------------------------------------------------------------------
// SyntaxParser: syntax-rules-driven parser building an NFA-like rule graph
// -----------------------------------------------------------------------------
class SyntaxParser {
public:
    explicit SyntaxParser();
    ~SyntaxParser();

    SyntaxParser(SyntaxParser&&) noexcept = default;
    SyntaxParser& operator=(SyntaxParser&&) noexcept = default;

    SyntaxParser(const SyntaxParser&) = delete;
    SyntaxParser& operator=(const SyntaxParser&) = delete;

    // Configuration
    enum class BracketDefault { Star, Optional, ExactlyOne };
    void setBracketDefault(BracketDefault d) noexcept;
    void setTerminalCatalog(TerminalCatalog* tc) noexcept;
    void setVerbosity(int verbosity);
    void setPrintCode(bool print);
    void addIncludePath(std::string dir);

    // Accessors
    const PRule& getStartRule() const noexcept;

    // The grammar's `#lexer` lines, as the lexer captured them - they are not
    // grammar tokens, so the rules never see them. Interpreted by
    // apply_lexer_directives (CLI/BUCLE-LAB-1).
    const std::vector<bucle::lex::LexerEngine::CapturedDirective>& lexerDirectives() const noexcept;
    const int    getError() const noexcept;

    // Entrypoints
    bool parseSyntaxFile(const std::string& fileName);
    // bool parseSyntaxString(const std::string& virtualName, const std::string& text);

    // Debug print
    void printSyntax();

private:
    // --- Lexer + Spec + Catalog (now the same style as CodeParser)
    bucle::lex::LexerSpec   spec_;        // fixed SYNTAX spec
    bucle::lex::LexerEngine L;            // constructed with spec_
    TerminalCatalog*         termSink_{nullptr};

    // Graph/rules
    PRule listRule{}, endRule{}, startRule{};

    BracketDefault bracketDefault_ = BracketDefault::Star; // keep today’s behavior

    // State/diagnostics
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
    std::string prettyExpectedToken(bucle::lex::TokenId id) const;     // from SYNTAX LexerSpec (spec_)
    std::string formatGotToken(const bucle::lex::Token& t) const;      // "got ..."
    bool expectAndConsume(bucle::lex::TokenId id, const char* context);// expect X else Error
    static bool isFactorStart(bucle::lex::TokenId id);                 // FIRST(Factor)
    std::string joinExpected(std::initializer_list<bucle::lex::TokenId> ids) const;

    //--- Centralized token API (now mirrors CodeParser style)
    bucle::lex::Token peek() const;              // current token (no advance)
    bucle::lex::Token consume();                 // advance and return new current
    bool match(bucle::lex::TokenId id);          // if peek()==id, consume() and return true
    bool atEnd() const;

    //--- Helpers
    void maybeAttachCode(PNode& node);            // handle optional ": { code }"
    void FindRule(const std::string& S, PRule& h);
    NodeOrigin makeOriginFrom(const bucle::lex::Token& t) const;

    //--- Grammar tree (BUCLE/PARSER-2). A rule body is parsed whole and lowered
    // to the graph only once every rule is read, because how a choice is wired
    // depends on whether the nonterminal it begins with can match nothing.
    // Defined in syntax_parser.cpp.
    struct GItem;     // one element of a sequence: a leaf node or a bracket
    struct GSeq;      // elements in order
    struct GAlt;      // alternatives in order
    struct RuleDef;   // one rule definition and its body
    struct Lowering;  // nullability, left calls, and tree -> graph

    //--- Recursive-descent pieces (build the tree; leaf nodes are made here)
    void ParseFactor(GItem& item);
    void ParseTerm(GSeq& seq);
    void ParseExpression(GAlt& alt);

    //--- After every rule is read
    void ReportAt(const NodeOrigin& at, int width, const std::string& message, int errorCode);
    bool CheckGrammar(const std::vector<RuleDef>& defs, const Lowering& low);
    bool LowerRules(std::vector<RuleDef>& defs, Lowering& low);

    //--- Printing
    void PrintNodes(const PNode printNode, const PNode stopNode, int depth = 0);
    void PrintRules(const PRule printRule);
};

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_PARSER_HPP
