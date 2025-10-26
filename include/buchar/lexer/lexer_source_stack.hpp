// =============================================
// File: include\buchar\lexer\lexer_source_stack.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_LEXER_SOURCE_STACK_HPP
#define BUCHAR_LEXER_SOURCE_STACK_HPP

#include <memory>
#include <string>
#include <vector>
#include <fstream>
#include <sstream>
#include <unordered_map>
#include "lexer_kernel.hpp"

namespace buchar::lex {

// A simple line-buffered source stack suitable for #include chains.
class SourceStack {
public:
    SourceStack() = default;

    // Push a file; returns false if it cannot be opened.
    bool pushFile(const std::string& filename);

    // Push an in-memory buffer (e.g., for testing or virtual sources)
    void pushString(const std::string& virtualName, std::string text);

    // Pop current source. Returns false if stack becomes empty.
    bool pop();

    // Drop all active sources and reset state
    void clear();  

    // --- Character access ---
    // Return next character without consuming; '\0' denotes end of ALL sources.
    char peek() const;
    // Consume one character (if at end of line, loads next line). No-op at global EOF.
    void advance();

    // Skip spaces and tabs; treat newlines as whitespace too for lexing purposes.
    void skipHorizontalSpace();

    // Return the current include stack (bottom..top) as filenames.
    std::vector<std::string> filenames() const;
        
    // Accessors for diagnostics
    bool atGlobalEof() const;
    std::string currentFileNameStr() const;
    unsigned currentFileId() const;
    unsigned currentLine() const;
    unsigned currentColumn() const; // 1-based in current line
    std::string currentLineStr() const; // current buffered line
    unsigned currentUnitId() const; // include-instance id of the current (top) source; 0 if none
    std::string fileNameById(unsigned fileId) const; // reverse-lookup filename by fileId (for diagnostics)

    // Fetch the exact source line by fileId and 1-based line number.
    // Returns empty string if unknown/out of range.
    std::string lineTextAt(unsigned fileId, unsigned line) const;

private:
    struct SourceCtx {
        unsigned fileId = 0;
        unsigned unitId = 0;     // unique per push (include instance)
        std::string name;
        std::unique_ptr<std::istream> in; // ifstream or stringstream
        std::string lineBuf;  // current line without line ending
        std::size_t idx = 0;  // index in lineBuf (0..size)
        unsigned lineNo = 0;  // 1-based
        bool eof = false;     // reached EOF on underlying stream

        bool loadNextLine();  // fill lineBuf; returns false at real EOF
        char peekChar() const; // next char or '\n' if at end of line; '\0' at real EOF
        void consumeChar();    // move idx or load next line
        unsigned column1() const { return static_cast<unsigned>(idx + 1); }
    };

    // fileId assignment
    unsigned ensureFileId(const std::string& filename);

    std::vector<SourceCtx> stack_;
    std::unordered_map<std::string, unsigned> fileIdMap_;
    unsigned nextFileId_ = 1;
    std::unordered_map<unsigned, std::string> fileNameById_; // reverse map
    unsigned nextUnitId_ = 1;         

    // Per-file normalized lines (1-based access via [line-1]).
    // Mutable to allow lazy fill in a const accessor.
    mutable std::unordered_map<unsigned, std::vector<std::string>> fileLinesById_;
};

} // namespace buchar::lex

#endif // BUCHAR_LEXER_SOURCE_STACK_HPP