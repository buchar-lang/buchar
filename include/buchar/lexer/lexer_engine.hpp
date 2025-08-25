// =============================================
// File: source/core/lexer/lexer_engine.hpp
// =============================================
#ifndef BUCHAR_LEXER_ENGINE_HPP
#define BUCHAR_LEXER_ENGINE_HPP

#include <string>
#include <unordered_map>
#include <vector>
#include <iosfwd>   // for std::ostream (optional)
#include <iostream> // for std::cerr 

#include "lexer_kernel.hpp"
#include "lexer_config.hpp"
#include "lexer_source_stack.hpp"

namespace buchar::lex {

class LexerEngine {
public:
    explicit LexerEngine(LexerSpec spec);

    // Inputs
    void resetInput(); // clear sources and tokenizer state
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
    bool eof() const { return current_.kind == TokenKind::EndOfFile; }

    // Lookahead (1-token buffer)
    const Token& peek();

    // Config
    void addIncludePath(std::string path) { spec_.includePaths.push_back(std::move(path)); }
    void resetSpec(LexerSpec spec);
    const LexerSpec& spec() const { return spec_; }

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

    // Include-chain + filenames
    std::vector<IncludeFrame> includeChain(uint32_t unitId) const; // root → unit
    std::string fileNameById(uint32_t fileId) const { return src_.fileNameById(fileId); }    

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

    // token start location captured after skipTrivia(), before scanning
    SourceLocation tokStart_{};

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
    void ensureUnitCapacity(uint32_t unitId) {
        if (units_.empty()) units_.resize(1);      // index 0 unused
        if (unitId >= units_.size()) units_.resize(unitId + 1);
    }

    // record a top-level push (no parent)
    void registerTopUnit() {
        uint32_t uid = src_.currentUnitId();
        uint32_t fid = src_.currentFileId();
        ensureUnitCapacity(uid);
        IncludeInstance ii;
        ii.unitId = uid; ii.fileId = fid; ii.parentUnitId = 0;
        units_[uid] = std::move(ii);
    }

    // record an include push (with parent info)
    void registerIncludeUnit(uint32_t parentUnitId, const SourceLocation& parentSite, std::string parentLine) {
        uint32_t uid = src_.currentUnitId();
        uint32_t fid = src_.currentFileId();
        ensureUnitCapacity(uid);
        IncludeInstance ii;
        ii.unitId = uid; ii.fileId = fid; ii.parentUnitId = parentUnitId;
        ii.parentSite = parentSite; ii.parentLineText = std::move(parentLine);
        units_[uid] = std::move(ii);
    }    
};

} // namespace buchar::lex

#endif // BUCHAR_LEXER_ENGINE_HPP