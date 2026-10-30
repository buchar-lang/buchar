// =============================================
// File: include\bucle\lexer\lexer_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LEXER_ENGINE_HPP
#define BUCLE_LEXER_ENGINE_HPP

#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <iosfwd>   // for std::ostream (optional)
#include <iostream> // for std::cerr 

#include "lexer_kernel.hpp"
#include "lexer_config.hpp"
#include "lexer_source_stack.hpp"

namespace bucle::lex {

class LexerEngine {
public:
    explicit LexerEngine(LexerSpec spec);

    // Inputs
    void resetInput(); // clear sources and tokenizer state
    bool setFileName(const std::string& filename);      // returns false if file can't be opened
    void setString(const std::string& virtualName, std::string text);

    // Take file ids from a private space; see SourceStack::useIsolatedFileIds.
    // Call before the first setFileName/setString.
    void useIsolatedFileIds();

    // Stepping
    void nextSymbol();            // advances to next token
    const Token& current() const;

    // Compatibility getters
    unsigned int getSymbol() const;
    std::string  getSymbolStr() const;
    unsigned int currentLine() const;
    unsigned int currentColumn() const;
    unsigned int currentFileName() const;
    std::string  currentLineStr() const;
    bool eof() const;

    // Lookahead (1-token buffer)
    const Token& peek();

    // Config
    void addIncludePath(std::string path);
    void resetSpec(LexerSpec spec);
    const LexerSpec& spec() const;
    bool isKeywordId(TokenId id) const;   // id is a keyword terminal of the spec

    // Captured directives (CLI/BUCLE-LAB-1). A directive whose name the owner
    // registered is not a token: its whole line is kept, as written, for the
    // owner to interpret, and the scan continues as after `#include`. A name
    // nobody registered is still the generic TK_DIRECTIVE token, so a lexer
    // whose owner registers nothing - every program-source lexer - behaves as
    // before. Registered names survive resetSpec; captured lines are cleared
    // with the input, and accumulate across `#include`.
    struct CapturedDirective {
        std::string    name;      // lowercase, without '#'
        std::string    payload;   // rest of the line, raw, without the newline
        SourceLocation loc{};     // position of the '#'
        std::string    fileName;  // file holding the line
    };
    void captureDirective(std::string name);
    const std::vector<CapturedDirective>& capturedDirectives() const noexcept;

    // File inclusion tracking
    // One include *edge* (instance) on the path root→...→unit.
    // Each unitId is unique per pushFile/pushString (include occurrence).
    struct IncludeFrame {
        uint32_t unitId = 0;                 // this include instance
        uint32_t fileId = 0;                 // file of this instance
        SourceLocation parentSite{};         // where it was included from (parent location; unitId==parent unit)
        std::string    parentLineText;       // snapshot of the includer source line (for caret)
    };

    // Diagnostics utilities
    void reportCurrentError(const std::string& message,
                            int tabWidth = 4,
                            bool useColor = false,
                            std::ostream& out = std::cerr) const;

    void reportErrorAt(const SourceLocation& loc,
                    int width = 1,
                    const std::string& message = {},
                    int tabWidth = 4,
                    bool useColor = false,
                    std::ostream& out = std::cerr) const;
                    
    std::string lineTextAt(uint32_t fileId, unsigned line) const;

    // Include-chain + filenames
    std::vector<IncludeFrame> includeChain(uint32_t unitId) const; // root → unit
    std::string fileNameById(uint32_t fileId) const;  

private:
    // -- include cycle tracking (active include chain) ---
    static std::string canonicalKey(const std::string& path);

    // --- scanning state ---
    uint64_t serial_{0};                    // token sequence counter

    // --- scanning helpers ---
    void skipTrivia();
    bool consumeOneComment();
    bool tryDirective();                  // handles #include if enabled; returns true if consumed
    bool tryDelimited();                  // scans any configured delimiter; true if tokenized
    bool tryTerminal();                   // operators/punctuators/keywords; true if tokenized
    bool tryIdentifierOrKeyword();        // identifiers/keywords
    bool tryNumber();                     // decimal/float minimal FSM

    // terminal matching against current line slice (longest-first via pre-sorted list)
    bool startsWithAtCursor(const std::string& s) const;

    // Peek k-th char ahead within the *current line* without advancing.
    // Returns '\n' if you hit the logical end-of-line, '\0' only when at global EOF.
    char peekInline(std::size_t k) const;

    // token emitters
    void emit(TokenId id, TokenKind kind, std::string lexeme = {});
    void emitError(const std::string& message);

    // include resolver with cycle detection; returns false and fills outWhy on failure
    bool resolveAndPushInclude(const std::string& rawName, std::string* outWhy = nullptr);

    LexerSpec spec_;
    SourceStack src_;

    // Derived lookup tables
    std::vector<TerminalDef> sortedTerminals_;      // by descending spelling length
    std::unordered_map<std::string, TokenId> keywordMap_; // canonical (depending on case rule) → id
    std::unordered_set<TokenId> keywordIds_;             // ids of keywordMap_

    // token state
    Token current_;
    bool  haveLookahead_ = false;
    Token lookahead_;

    // token start location captured after skipTrivia(), before scanning
    SourceLocation tokStart_{};

    // Directive names the owner registered, and the lines captured for them
    std::unordered_set<std::string> capturedNames_;
    std::vector<CapturedDirective>  captured_;

    // Include tracking
    struct IncludeInstance {
        uint32_t unitId = 0;
        uint32_t fileId = 0;
        uint32_t parentUnitId = 0;       // 0 => top/virtual
        SourceLocation parentSite{};      // where #include appeared in parent
        std::string    parentLineText;    // snapshot of includer line text
    };

    // index by unitId (0 is unused sentinel); we grow to accommodate unitId
    std::vector<IncludeInstance> units_;

    // ensure units_ can store index == unitId
    void ensureUnitCapacity(uint32_t unitId);

    // record a top-level push (no parent)
    void registerTopUnit();

    // record an include push (with parent info)
    void registerIncludeUnit(uint32_t parentUnitId, const SourceLocation& parentSite, std::string parentLine);
};

} // namespace bucle::lex

#endif // BUCLE_LEXER_ENGINE_HPP