// =============================================
// File: include\buchar\parser\code_parser.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_CODE_PARSER_HPP
#define BUCHAR_CODE_PARSER_HPP

#include <iostream>
#include <string>
#include <memory>
#include <vector>
#include <unordered_set>
#include <optional>

#include <buchar/syntax/syntax_kernel.hpp>
#include <buchar/syntax/terminal_catalog.hpp>  

// Lexer
#include <buchar/lexer/lexer_kernel.hpp>
#include <buchar/lexer/lexer_config.hpp>
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/token_names.hpp> // add near other includes

// AST
#include <buchar/ast/ast_kernel.hpp>
#include <buchar/ast/ast_computer.hpp>
#include <buchar/ast/ast_assembler_ir.hpp>
#include <buchar/ast/ast_assembler_compiler.hpp> // only if you still compile scripts anywhere (e.g., SyntaxParser)
#include <buchar/ast/ast_assembler_exec.hpp>

namespace buchar::parser {

inline constexpr int recursionLimit = 400;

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
        std::vector<std::string> includePaths;   // for the lexer engine
        std::vector<buchar::lex::DelimiterDef> delimiters; // string/comment rules
    };

    // IMPORTANT: `catalog` must be the SAME catalog used to build the grammar,
    // so terminal TokenIds in the grammar match the code-lexer TokenIds.
    CodeParser(const std::shared_ptr<buchar::syntax::TRule>& startRule,
               const buchar::syntax::TerminalCatalog* catalog);
    ~CodeParser();

    // Read-only view: nullptr if no AST is present.
    [[nodiscard]] const buchar::ast::BaseASTNode* root() const noexcept;

    // Editable handle: mutate or REPLACE the root safely.
    [[nodiscard]] std::unique_ptr<buchar::ast::BaseASTNode>& rootHandle() noexcept;

    // For assembler resolvers:
    std::optional<std::string> currentIdentifier() const; // TK_IDENTIFIER
    std::optional<std::string> currentLexeme() const;    // TK_NUMBER / TK_STRING

    void setAstLanguageKey(const std::string& langKey);
    void setAstEngineLogger(std::ostream* os, buchar::ast::ASTComputer::LogLevel level);
    void setSyntaxCheck(bool enable);
    void setVerbosity(int verbosity);
    void setLogLexer(bool enable);
    void addIncludePath(std::string dir);
    // Apply manifest presets and rebuild the internal LexerSpec/engine
    void applyLexerPresets(const SpecPresets& p);

    buchar::lex::LexerSpec& spec() noexcept { return spec_; }

    bool parseCode(const std::string& programPath);

    CodeParser(const CodeParser&)            = delete;
    CodeParser& operator=(const CodeParser&) = delete;

private:
    // Grammar
    std::shared_ptr<buchar::syntax::TRule> startRule;

    // Diagnostics/state
    bool isValid            = false;
    bool optSyntaxCheck     = false;
    int  optLogVerbosity    = 0;
    bool optLogLexer        = false;
    int  error              = 0;

    // Parsing engines
    buchar::ast::ASTComputer        machine;
    std::unique_ptr<buchar::ast::BaseASTNode> rootNode;   // owns the AST

    // Lexer + Spec + Catalog
    buchar::lex::LexerEngine               L;       // constructed with a base spec; reset per-parse
    buchar::lex::LexerSpec                 spec_;   // rebuilt from catalog when needed
    const buchar::syntax::TerminalCatalog* catalog_ = nullptr;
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
    std::unique_ptr<buchar::lex::TokenNameIndex> tokenNames_;
    void logCurrentTokenIfEnabled(const buchar::lex::Token& t);
    buchar::lex::Token last_{};                  // last *consumed* token (for AST seeding)

    // --- Best-effort, single pending mismatch captured during parse (for final UX) ---
    struct PendingError {
        bool has = false;
        buchar::lex::SourceLocation loc{};
        uint64_t gotSeq{0};                       // where it happened in the stream
        buchar::lex::TokenId        gotId = buchar::lex::TK_INVALID;
        std::string                 gotLexeme;
        std::string                 expected;     // human string ("';'", "<identifier>", etc.)
        std::string                 atRule;       // rule name where we recorded it
        int                         width{1};     // underline width (usually lexeme length)
        int ruleDepth = std::numeric_limits<int>::max(); // smaller = outer
    } pendingErr_;

    // --- Logging and error functions
    void Log(const std::string& message, int verbosity);
    void Error(const std::string& message, int errorCode);
    void ErrorAt(const buchar::lex::SourceLocation& loc, int width,
             const std::string& message, int errorCode);

    // --- Token API (mirror SyntaxParser style)
    buchar::lex::Token peek() const;   // current token (no advance)
    buchar::lex::Token consume();      // advance and return new current
    bool match(buchar::lex::TokenId id);
    bool farther(const buchar::lex::Token& t,
                    uint64_t newSeq,
                    int newDepth,
                    const buchar::parser::CodeParser::PendingError& e);

    // --- Lifecycle for each parse
    void prepareForParse();                    // fresh state before each run
    void finalizeParse(bool success) noexcept; // cleanup + neutral state after

    // --- Code analysis (recursive descent on grammar graph)
    void analyzeCode(const buchar::syntax::PRule& targetRule, int& matchResult, int recursionTest);

    // --- AST management
    void clearRootNode() noexcept;

    // --- Spec building from catalog (fixed tokens). Ident/Number handled by engine.
    void buildSpecFromCatalog();

    // --- Caret helpers (kept here until moved into LexerEngine)
    static std::string expandTabs(const std::string& s, int tabW = 4);
    static int         visualColumnFor(const std::string& raw, int column1Based, int tabW = 4);
    static std::string caretLine(int visualCol);
};

} // namespace buchar::parser

#endif // BUCHAR_CODE_PARSER_HPP
