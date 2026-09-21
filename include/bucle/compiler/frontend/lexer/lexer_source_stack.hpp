// =============================================
// File: include\bucle\lexer\lexer_source_stack.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LEXER_SOURCE_STACK_HPP
#define BUCLE_LEXER_SOURCE_STACK_HPP

#include <memory>
#include <string>
#include <vector>
#include <fstream>
#include <sstream>
#include <unordered_map>
#include "lexer_kernel.hpp"

namespace bucle::lex {

// The compile-wide file identity registry.
//
// `SourceLocation::fileId` is only meaningful if one id means one file for the
// whole run. A `SourceStack` allocates ids from 1, and a compiler that resolves
// imports builds a fresh lexer per imported file, so per-stack ids collide: each
// file parsed first in its own stack is fileId 1, and the map that could say
// otherwise dies with the parser that owned it. A diagnostic then has no way to
// name the file its location belongs to, which is why an error inside an
// imported module was printed against the IMPORTING file.
//
// Hoisting the id space here makes an id unique across every parse in one run,
// and keeps each file's path and normalized lines alive after the stack that
// read them is gone. That outliving is the point: a diagnostic is printed long
// after the parse that produced its location.
//
// Single-threaded by design - one compile per process, one parse at a time.
// Ids are never reused, so correctness rests on monotonic allocation rather
// than on any reset.
class SourceFileRegistry {
public:
    // The shared space: one file identity for the whole run, which is what makes
    // a `fileId` in a diagnostic resolvable.
    static SourceFileRegistry& instance();

    // An isolated space, for input that is not program source. See
    // `SourceStack::useIsolatedFileIds`.
    SourceFileRegistry() = default;

    // Id for `filename`, allocated on first sight. Ids start at 1, leaving 0 to
    // mean unknown/virtual exactly as `SourceLocation` documents it.
    unsigned ensureId(const std::string& filename);

    // Path for `fileId`; empty when unknown.
    std::string nameById(unsigned fileId) const;

    // Record the normalized lines of a source already read into memory, so the
    // printer never re-reads a file the lexer has just consumed.
    void cacheLines(unsigned fileId, std::vector<std::string> lines);

    // One 1-based line of `fileId`, loading from disk when not cached. Empty
    // when the id is unknown or the line is out of range.
    std::string lineTextAt(unsigned fileId, unsigned line) const;

private:
    std::unordered_map<std::string, unsigned> idByName_;
    std::unordered_map<unsigned, std::string> nameById_;
    // Mutable to allow lazy fill in a const accessor.
    mutable std::unordered_map<unsigned, std::vector<std::string>> linesById_;
    unsigned nextId_ = 1;
};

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

    // Draw file ids from a PRIVATE space instead of the shared registry.
    //
    // For input that is not program source - a grammar file being read to build
    // a parser. Such input never appears in a program diagnostic, so it needs no
    // shared identity; and letting it take one would make the ids of the real
    // source depend on whether a grammar was read at all, which differs between
    // the dynamic and hardcoded compilation modes. Token dumps print `fileId`,
    // so that difference is observable and would break mode parity.
    //
    // Call before the first push.
    void useIsolatedFileIds();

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

    // fileId assignment - delegates to the registry below, so ids are unique
    // across every parse in one run rather than per stack.
    unsigned ensureFileId(const std::string& filename);

    // The shared registry, unless this stack was isolated.
    SourceFileRegistry& registry() const;

    std::vector<SourceCtx> stack_;
    unsigned nextUnitId_ = 1;
    std::unique_ptr<SourceFileRegistry> ownRegistry_;  // set only when isolated
};

} // namespace bucle::lex

#endif // BUCLE_LEXER_SOURCE_STACK_HPP