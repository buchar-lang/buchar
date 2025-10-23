// =============================================
// File: src\core\lexer\lexer_source_stack.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/lexer/lexer_source_stack.hpp>
#include <filesystem>

namespace buchar::lex {

using std::string;

unsigned SourceStack::ensureFileId(const std::string& filename) {
    auto it = fileIdMap_.find(filename);
    if (it != fileIdMap_.end()) return it->second;
    unsigned id = nextFileId_++;
    fileIdMap_[filename] = id;
    fileNameById_[id] = filename;            // reverse map
    return id;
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
    auto in = std::make_unique<std::ifstream>(filename, std::ios::in | std::ios::binary);
    if (!*in) return false;

    SourceCtx ctx;
    ctx.fileId = ensureFileId(filename);
    ctx.unitId = nextUnitId_++;              // allocate include-instance id
    ctx.name   = filename;
    ctx.in     = std::move(in);
    (void)ctx.loadNextLine(); // prime first line (may set eof if file empty)
    stack_.push_back(std::move(ctx));
    return true;
}

void SourceStack::pushString(const std::string& virtualName, std::string text) {
    auto in = std::make_unique<std::istringstream>(std::move(text));

    SourceCtx ctx;
    ctx.fileId = ensureFileId(virtualName);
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
    // fileIdMap_ and nextFileId_ should be kept so file ids remain stable
    // across includes and multiple opens in the same run.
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

std::string SourceStack::fileNameById(unsigned fileId) const {
    auto it = fileNameById_.find(fileId);
    if (it != fileNameById_.end()) return it->second;
    return {};
}

} // namespace buchar::lex
