// =============================================
// File: src\core\lexer\lexer_source_stack.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/lexer/lexer_source_stack.hpp>
#include <filesystem>
#include <iterator>   // istreambuf_iterator
#include <cstring>

namespace bucle::lex {

using std::string;

// Split text into normalized lines:
// - strip trailing '\r' from CRLF
// - strip UTF-8 BOM on the first physical line if present
static std::vector<std::string> splitAndNormalizeLines(const std::string& text) {
    std::vector<std::string> out;
    out.reserve(128);
    std::size_t i = 0, n = text.size();
    bool first = true;
    while (i <= n) {
        std::size_t j = i;
        while (j < n && text[j] != '\n') ++j;          // [i .. j) is one line (no '\n')

        std::string line = (i < n) ? std::string(text.begin() + i, text.begin() + j)
                                   : std::string();   // allow final empty after last '\n'

        // Strip trailing '\r' (CRLF)
        if (!line.empty() && line.back() == '\r') line.pop_back();

        // Strip UTF-8 BOM at start of very first physical line
        if (first && line.size() >= 3 &&
            static_cast<unsigned char>(line[0]) == 0xEF &&
            static_cast<unsigned char>(line[1]) == 0xBB &&
            static_cast<unsigned char>(line[2]) == 0xBF) {
            line.erase(0, 3);
        }
        out.push_back(std::move(line));
        first = false;

        if (j == n) break;         // no more '\n'
        i = j + 1;                 // skip '\n'
    }

    // Handle empty files consistently: ensure at least one empty line?
    // We won't; callers already tolerate empty return.
    return out;
}

// Function-local static: the registry is constructed on first use and never
// destroyed before the last diagnostic is printed, which a namespace-scope
// object could not promise.
SourceFileRegistry& SourceFileRegistry::instance() {
    static SourceFileRegistry registry;
    return registry;
}

unsigned SourceFileRegistry::ensureId(const std::string& filename) {
    auto it = idByName_.find(filename);
    if (it != idByName_.end()) return it->second;
    const unsigned id = nextId_++;
    idByName_[filename] = id;
    nameById_[id] = filename;                // reverse map
    return id;
}

std::string SourceFileRegistry::nameById(unsigned fileId) const {
    auto it = nameById_.find(fileId);
    if (it != nameById_.end()) return it->second;
    return {};
}

void SourceFileRegistry::cacheLines(unsigned fileId, std::vector<std::string> lines) {
    if (fileId == 0) return;
    linesById_[fileId] = std::move(lines);
}

std::string SourceFileRegistry::lineTextAt(unsigned fileId, unsigned line) const {
    if (fileId == 0 || line == 0) return {};

    // Fast path: cached lines
    auto it = linesById_.find(fileId);
    if (it != linesById_.end()) {
        const auto& lines = it->second;
        if (line <= lines.size()) return lines[line - 1];
        return {};
    }

    // Fallback: try to load and cache from disk by filename
    const auto name = nameById(fileId);
    if (name.empty()) return {};

    std::ifstream f(name, std::ios::in | std::ios::binary);
    if (!f) return {};
    std::string text;
    f.seekg(0, std::ios::end);
    std::streampos sz = f.tellg();
    if (sz > 0) {
        text.resize(static_cast<std::size_t>(sz));
        f.seekg(0, std::ios::beg);
        f.read(&text[0], sz);
    }
    auto lines = splitAndNormalizeLines(text);
    // cache (mutable)
    linesById_[fileId] = lines;

    if (line <= lines.size()) return lines[line - 1];
    return {};
}

void SourceStack::useIsolatedFileIds() {
    if (!ownRegistry_) ownRegistry_ = std::make_unique<SourceFileRegistry>();
}

SourceFileRegistry& SourceStack::registry() const {
    return ownRegistry_ ? *ownRegistry_ : SourceFileRegistry::instance();
}

unsigned SourceStack::ensureFileId(const std::string& filename) {
    return registry().ensureId(filename);
}

bool SourceStack::SourceCtx::loadNextLine() {
    if (!in || eof) return false;
    lineBuf.clear();
    if (!std::getline(*in, lineBuf)) {
        eof = true;
        lineBuf.clear();
        idx = 0;
        return false;
    }

    // --- NORMALIZE LINE ENDINGS & BOM ---

    // 1) Strip a trailing '\r' left from CRLF (Windows text files)
    if (!lineBuf.empty() && lineBuf.back() == '\r') {
        lineBuf.pop_back();
    }

    // 2) Strip UTF-8 BOM at the very beginning of the *first* physical line.
    //    (We key this on lineNo==0 which is your "not yet incremented" state.)
    if (lineNo == 0 &&
        lineBuf.size() >= 3 &&
        static_cast<unsigned char>(lineBuf[0]) == 0xEF &&
        static_cast<unsigned char>(lineBuf[1]) == 0xBB &&
        static_cast<unsigned char>(lineBuf[2]) == 0xBF) {
        lineBuf.erase(0, 3);
    }

    ++lineNo;
    idx = 0;
    return true;
}

char SourceStack::SourceCtx::peekChar() const {
    if (eof) return '\0';
    if (idx < lineBuf.size()) return lineBuf[idx];
    // End of current line → present a logical newline
    return '\n';
}

void SourceStack::SourceCtx::consumeChar() {
    if (eof) return;
    if (idx < lineBuf.size()) {
        ++idx;
    } else {
        // consume the logical newline and load next line
        // After presenting '\n', advance loads next line; if none, set eof
        if (!const_cast<SourceCtx*>(this)->loadNextLine()) {
            // true EOF now; next peekChar() returns '\0'
        }
    }
}

bool SourceStack::pushFile(const std::string& filename) {
    // Read whole file into memory (so we can cache lines and also lex from a stable buffer)
    std::ifstream f(filename, std::ios::in | std::ios::binary);
    if (!f) return false;
    std::string text;
    f.seekg(0, std::ios::end);
    std::streampos sz = f.tellg();
    if (sz > 0) {
        text.resize(static_cast<std::size_t>(sz));
        f.seekg(0, std::ios::beg);
        f.read(&text[0], sz);
    }

    // Normalize and cache lines by fileId
    const unsigned fid = ensureFileId(filename);
    registry().cacheLines(fid, splitAndNormalizeLines(text));

    // Create a stream from the same text for the active context
    auto in = std::make_unique<std::istringstream>(text);

    SourceCtx ctx;
    ctx.fileId = fid;
    ctx.unitId = nextUnitId_++;              // allocate include-instance id
    ctx.name   = filename;
    ctx.in     = std::move(in);
    (void)ctx.loadNextLine(); // prime first line (may set eof if empty)
    stack_.push_back(std::move(ctx));
    return true;
}

void SourceStack::pushString(const std::string& virtualName, std::string text) {
    // Cache normalized lines for this virtual source
    const unsigned fid = ensureFileId(virtualName);
    registry().cacheLines(fid, splitAndNormalizeLines(text));
    auto in = std::make_unique<std::istringstream>(std::move(text));

    SourceCtx ctx;
    ctx.fileId = fid;
    ctx.unitId = nextUnitId_++;              // allocate include-instance id
    ctx.name   = virtualName;
    ctx.in     = std::move(in);
    (void)ctx.loadNextLine();
    stack_.push_back(std::move(ctx));
}

bool SourceStack::pop() {
    if (!stack_.empty()) stack_.pop_back();
    return !stack_.empty();
}

void SourceStack::clear() {
    stack_.clear();
    // Only the active sources are dropped. File ids live in the compile-wide
    // registry precisely so they remain stable across includes, across multiple
    // opens, and across the death of the stack that first read a file.
}

char SourceStack::peek() const {
    if (stack_.empty()) return '\0';
    return stack_.back().peekChar();
}

void SourceStack::advance() {
    if (stack_.empty()) return;
    stack_.back().consumeChar();
    // If the top context is at true EOF (peek == '\0'), pop it automatically
    if (stack_.back().peekChar() == '\0') {
        stack_.pop_back();
    }
}

void SourceStack::skipHorizontalSpace() {
    while (!stack_.empty()) {
        char c = stack_.back().peekChar();
        // Pop exhausted sources immediately
        if (c == '\0') {
            stack_.pop_back();
            continue; // keep collapsing until non-EOF or stack empty
        }
        if (c == ' ' || c == '\t' || c == '\r') {
            stack_.back().consumeChar();
            continue;
        }
        if (c == '\n') { // treat newline as whitespace
            stack_.back().consumeChar();
            continue;
        }
        break; // non-whitespace, non-EOF -> stop
    }
}

std::vector<std::string> SourceStack::filenames() const {
    std::vector<std::string> out;
    out.reserve(stack_.size());
    for (const auto& ctx : stack_) out.push_back(ctx.name);
    return out;
}

bool SourceStack::atGlobalEof() const {
    return stack_.empty();
}

std::string SourceStack::currentFileNameStr() const {
    if (stack_.empty()) return {};
    return stack_.back().name;
}

unsigned SourceStack::currentFileId() const {
    if (stack_.empty()) return 0;
    return stack_.back().fileId;
}

unsigned SourceStack::currentLine() const {
    if (stack_.empty()) return 0;
    return stack_.back().lineNo == 0 ? 1u : stack_.back().lineNo;
}

unsigned SourceStack::currentColumn() const {
    if (stack_.empty()) return 0;
    return stack_.back().column1();
}

std::string SourceStack::currentLineStr() const {
    if (stack_.empty()) return {};
    return stack_.back().lineBuf;
}

unsigned SourceStack::currentUnitId() const {
    if (stack_.empty()) return 0;
    return stack_.back().unitId;
}

// Both accessors read the compile-wide registry, so a stack answers for every
// file seen in this run rather than only for the ones it pushed itself.
std::string SourceStack::fileNameById(unsigned fileId) const {
    return registry().nameById(fileId);
}

std::string SourceStack::lineTextAt(unsigned fileId, unsigned line) const {
    return registry().lineTextAt(fileId, line);
}

} // namespace bucle::lex
