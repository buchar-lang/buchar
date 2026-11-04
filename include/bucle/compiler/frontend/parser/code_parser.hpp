// =============================================
// File: include\bucle\parser\code_parser.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CODE_PARSER_HPP
#define BUCLE_CODE_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <optional>

#include <unordered_map>

#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>
#include <bucle/compiler/frontend/syntax/predict_dispatch.hpp> // SYNERR-4 FIRST/predict (shared)
#include <bucle/compiler/frontend/syntax/snippet_site.hpp>

// Lexer
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/token_names.hpp> // add near other includes

// AST
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_computer.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_compiler.hpp> // only if you still compile scripts anywhere (e.g., SyntaxParser)
#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>

namespace bucle::parser {

// Rule nesting is bounded by bucle::syntax::kRuleDepthLimit, which a generated
// parser tests too (BUCLE/PARSER-2).

// -----------------------------------------------------------------------------
// Syntax-rules-driven Code Parser
// -----------------------------------------------------------------------------
class CodeParser {
public:
    // Manifest-driven overrides that cannot be inferred from grammar
    struct SpecPresets {
        bool identifiersCaseSensitive = true;
        bool skipCommentsToWhitespace = true;
        bool handleDirectives         = true;
        bool emitNewline              = false;    // forward to LexerSpec::emitNewline
        std::vector<std::string> includePaths;   // for the lexer engine
        std::vector<bucle::lex::DelimiterDef> delimiters; // string/comment rules
    };

    // IMPORTANT: `catalog` must be the SAME catalog used to build the grammar,
    // so terminal TokenIds in the grammar match the code-lexer TokenIds.
    CodeParser(const std::shared_ptr<bucle::syntax::TRule>& startRule,
               const bucle::syntax::TerminalCatalog* catalog);
    ~CodeParser();

    // Read-only view: nullptr if no AST is present.
    [[nodiscard]] const bucle::ast::BaseASTNode* root() const noexcept;

    // Editable handle: mutate or REPLACE the root safely.
    [[nodiscard]] std::unique_ptr<bucle::ast::BaseASTNode>& rootHandle() noexcept;

    // For assembler resolvers:
    std::optional<std::string> currentIdentifier() const; // TK_IDENTIFIER
    std::optional<std::string> currentLexeme() const;    // TK_NUMBER / TK_STRING

    void setAstLanguageKey(const std::string& langKey);
    void setAstEngineLogger(std::ostream* os, bucle::ast::ASTComputer::LogLevel level);
    void setSyntaxCheck(bool enable);
    void setVerbosity(int verbosity);
    void setLogLexer(bool enable);
    void addIncludePath(std::string dir);
    // Called with each snippet's grammar site before the snippet runs, as a
    // generated parser does (CLI/BUCLE-LAB-4). Empty by default.
    void setSnippetObserver(bucle::syntax::SnippetObserver observer);
    // Apply manifest presets and rebuild the internal LexerSpec/engine
    void applyLexerPresets(const SpecPresets& p);

    bucle::lex::LexerSpec& spec() noexcept { return spec_; }

    bool parseCode(const std::string& programPath);

    CodeParser(const CodeParser&)            = delete;
    CodeParser& operator=(const CodeParser&) = delete;

private:
    // Grammar
    std::shared_ptr<bucle::syntax::TRule> startRule;

    // Diagnostics/state
    bool isValid            = false;
    bool optSyntaxCheck     = false;
    int  optLogVerbosity    = 0;
    bool optLogLexer        = false;
    int  error              = 0;

    // Parsing engines
    bucle::ast::ASTComputer        machine;
    std::unique_ptr<bucle::ast::BaseASTNode> rootNode;   // owns the AST
    bucle::syntax::SnippetObserver snippetObserver_;

    // Lexer + Spec + Catalog
    bucle::lex::LexerEngine               L;       // constructed with a base spec; reset per-parse
    bucle::lex::LexerSpec                 spec_;   // rebuilt from catalog when needed
    const bucle::syntax::TerminalCatalog* catalog_ = nullptr;
    std::vector<std::string>               includePaths_;
    SpecPresets                            presets_; // manifest presets

    // Tracks the current grammar path for nicer diagnostics.
    std::vector<std::string> ruleStack_;

    struct RuleScope {
        CodeParser* self;
        bool active{true};
        explicit RuleScope(CodeParser* s, const std::string& name) : self(s) {
            self->ruleStack_.push_back(name);
        }
        ~RuleScope() {
            if (active && self && !self->ruleStack_.empty()) self->ruleStack_.pop_back();
        }
        RuleScope(const RuleScope&) = delete;
        RuleScope& operator=(const RuleScope&) = delete;
    };

    // Pretty names for tokens (rebuilt when spec_ changes)
    std::unique_ptr<bucle::lex::TokenNameIndex> tokenNames_;
    void logCurrentTokenIfEnabled(const bucle::lex::Token& t);
    bucle::lex::Token last_{};                  // last *consumed* token (for AST seeding)

    // --- Best-effort, single pending mismatch captured during parse (for final UX) ---
    struct PendingError {
        bool has = false;
        bool sticky = false;                      // SYNERR-2: pinned by a committed (cut) mismatch; never overwritten
        bucle::lex::SourceLocation loc{};
        uint64_t gotSeq{0};                       // where it happened in the stream
        bucle::lex::TokenId        gotId = bucle::lex::TK_INVALID;
        std::string                 gotLexeme;
        std::string                 expected;     // human string ("';'", "<identifier>", etc.)
        std::string                 atRule;       // rule name where we recorded it
        int                         width{1};     // underline width (usually lexeme length)
        int ruleDepth = std::numeric_limits<int>::max(); // smaller = outer
    } pendingErr_;

    // --- SYNERR-6: what the grammar wanted at the last keyword token it failed
    // on. Where that was a name and nothing else word-like, a failure reported
    // at the token says the word is a keyword instead of naming the rule being
    // matched (mirrors the generated parser scaffold).
    bool kwNameHas_ = false;
    bucle::lex::SourceLocation kwNameLoc_{};
    bool kwWantName_ = false;                  // an identifier was wanted
    bool kwWantOther_ = false;                 // a literal or a keyword was wanted
    void noteKeywordAsName(bucle::lex::TokenId grammarId, const bucle::lex::Token& t,
                           bool leadsName);
    void forgetKeywordWants(const bucle::lex::Token& t);
    bool terminalLeadsName(const bucle::syntax::TNode* n); // SYNERR-8
    bool pendingIsKeywordAsName() const;

    // --- SYNERR-3: panic-mode recovery (mirrors the generated parser scaffold) ---
    int syntaxErrorCount_ = 0;
    static constexpr int kMaxSyntaxErrors = 20;
    bool recoveryBudgetLeft() const noexcept { return syntaxErrorCount_ < kMaxSyntaxErrors; }
    void emitPendingSyntaxError();                    // emit + count + clear pendingErr_
    void unwindAstTo(std::size_t depth);              // drop partial AST handles
    void skipToSync(const std::vector<bucle::lex::TokenId>& syncSet); // skip to a sync token

    // BUCLE/PARSER-2: set once the rule-depth limit is reached. The parse ends
    // there: every rule entered afterwards fails at once, and no recover(...)
    // handler resumes (mirrors the generated parser's depthAborted_).
    bool depthAborted_ = false;

    // --- SYNERR-4: predictive (FIRST-set) dispatch (mirrors the generated parser).
    // FIRST tables + terminal spellings are computed once per parse from the same
    // shared syntax solver the emitter uses, so dispatch and the "expected one of"
    // message are identical to the hardcoded parser.
    bucle::syntax::FirstTables predictFirst_;
    std::unordered_map<bucle::lex::TokenId, std::string> predictSpellings_;
    std::unordered_map<const bucle::syntax::TNode*, bucle::syntax::PredictPlan> predictPlanCache_;
    bool predictReady_ = false;
    void ensurePredictTables();                        // build FIRST/spellings once
    // Cached plan of a predict node or (BUCLE/PARSER-2) of a Fork node.
    const bucle::syntax::PredictPlan& predictPlanFor(const bucle::syntax::TNode* n);
    void recordExpectedOneOf(const std::string& oneOf, const std::string& ruleName, bool sticky);

    // --- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);
    void ErrorAt(const bucle::lex::SourceLocation& loc, int width,
             const std::string& message, int errorCode);

    // --- Token API (mirror SyntaxParser style)
    bucle::lex::Token peek() const;   // current token (no advance)
    bucle::lex::Token consume();      // advance and return new current
    bool match(bucle::lex::TokenId id);
    bool farther(const bucle::lex::Token& t,
                    uint64_t newSeq,
                    int newDepth,
                    const bucle::parser::CodeParser::PendingError& e);

    // --- Lifecycle for each parse
    void prepareForParse();                    // fresh state before each run
    void finalizeParse(bool success) noexcept; // cleanup + neutral state after

    // --- Code analysis (recursive descent on grammar graph)
    void analyzeCode(const bucle::syntax::PRule& targetRule, int& matchResult, int recursionTest);

    // --- AST management
    void clearRootNode() noexcept;

    // --- Spec building from catalog (fixed tokens). Ident/Number handled by engine.
    void buildSpecFromCatalog();

    // --- Caret helpers (kept here until moved into LexerEngine)
    static std::string expandTabs(const std::string& s, int tabW = 4);
    static int         visualColumnFor(const std::string& raw, int column1Based, int tabW = 4);
    static std::string caretLine(int visualCol);
};

} // namespace bucle::parser

#endif // BUCLE_CODE_PARSER_HPP
