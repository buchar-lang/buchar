// =============================================
// File: source/core/lexer/lexer_engine.hpp
// =============================================
#ifndef BUCHAR_LEXER_ENGINE_HPP
#define BUCHAR_LEXER_ENGINE_HPP

#include <string>
#include <unordered_map>
#include <vector>
#include "lexer_kernel.hpp"
#include "lexer_config.hpp"
#include "lexer_source_stack.hpp"

namespace buchar::lex {

class LexerEngine {
public:
    explicit LexerEngine(LexerSpec spec);

    // Inputs
    bool setFileName(const std::string& filename);      // returns false if file can't be opened
    void setString(const std::string& virtualName, std::string text);

    // Stepping
    void nextSymbol();            // advances to next token
    const Token& current() const { return current_; }

    // Compatibility getters
    unsigned int getSymbol() const { return current_.id; }
    std::string  getSymbolStr() const { return current_.lexeme; }
    unsigned int currentLine() const { return src_.currentLine(); }
    unsigned int currentColumn() const { return src_.currentColumn(); }
    unsigned int currentFileName() const { return src_.currentFileId(); }
    std::string  currentLineStr() const { return src_.currentLineStr(); }

    // Lookahead (1-token buffer)
    const Token& peek();

    // Config
    void addIncludePath(std::string path) { spec_.includePaths.push_back(std::move(path)); }
    void resetSpec(LexerSpec spec);

    bool eof() const { return current_.kind == TokenKind::EndOfFile; }

private:
    // -- include cycle tracking (active include chain) ---
    static std::string canonicalKey(const std::string& path);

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

    // token state
    Token current_;
    bool  haveLookahead_ = false;
    Token lookahead_;
};

} // namespace buchar::lex

#endif // BUCHAR_LEXER_ENGINE_HPP