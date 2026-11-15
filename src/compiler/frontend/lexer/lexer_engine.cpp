// =============================================
// File: src\core\lexer\lexer_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <iostream> // std::cerr

#include <bucle/compiler/frontend/lexer/lexer_engine.hpp>
#include <bucle/compiler/frontend/lexer/lexer_config.hpp>
#include <filesystem>
#include <algorithm>

namespace {

std::string expandTabs(std::string_view s, int tabW) {
    std::string out;
    out.reserve(s.size());
    int col = 1;
    for (char c : s) {
        if (c == '\t') {
            int spaces = tabW - ((col - 1) % tabW);
            out.append(spaces, ' ');
            col += spaces;
        } else {
            out.push_back(c);
            col += 1;
        }
    }
    return out;
}

int visualColumnFor(std::string_view raw, int column1Based, int tabW) {
    int visCol = 1;
    int limit  = std::max(1, column1Based) - 1; // chars BEFORE the caret
    for (int i = 0; i < limit && i < static_cast<int>(raw.size()); ++i) {
        if (raw[i] == '\t') {
            int spaces = tabW - ((visCol - 1) % tabW);
            visCol += spaces;
        } else {
            visCol += 1;
        }
    }
    return visCol;
}

// Minimal unescape for delimiter specs
static std::string unescape_basic(std::string_view s) {
    std::string out; out.reserve(s.size());
    for (size_t i = 0; i < s.size(); ++i) {
        char c = s[i];
        if (c == '\\' && i + 1 < s.size()) {
            char n = s[++i];
            switch (n) {
                case 'n':  out.push_back('\n'); break;
                case 'r':  out.push_back('\r'); break;
                case 't':  out.push_back('\t'); break;
                case '\\': out.push_back('\\'); break;
                case '"':  out.push_back('"');  break;
                case '\'': out.push_back('\''); break;
                default:   out.push_back(n);    break; // tolerate others
            }
        } else {
            out.push_back(c);
        }
    }
    return out;
}

// 1-based column -> 0-based index (safe even if the source misreports 0)
static inline std::size_t col_to_idx(unsigned column1) {
    return (column1 ? column1 : 1) - 1;
}

} // namespace

namespace bucle::lex {

using std::string;

// Compare a small literal against the current line slice; never crosses EOL.
inline bool matchPrefix(const SourceStack& src, const std::string& s) {
    if (s.empty()) return true;
    const auto& line = src.currentLineStr();
    const unsigned col1 = src.currentColumn();
    const std::size_t idx = (col1 ? col1 : 1) - 1;
    if (idx + s.size() > line.size()) return false;
    return std::equal(s.begin(), s.end(), line.begin() + idx);
}

// In lexer_engine.cpp (file-local, above namespace bucle::lex)
static inline bool matchPrefixAtCursor(const bucle::lex::SourceStack& src,
                                       const std::string& s)
{
    if (s.empty()) {
        #ifdef LEXER_DEBUG
        std::cerr << "[matchPrefixAtCursor]=true empty string matches\n";
        #endif
        return true;
    }

    // First char must match what the engine would actually read next:
    char c0 = src.peek();
    if (c0 == '\0' || c0 == '\n') {
        #ifdef LEXER_DEBUG
        std::cerr << "[matchPrefixAtCursor]=false crossed EOL/EOF\n";
        #endif
        return false; // never cross EOL/EOF
    }
    if (c0 != s[0]) {
        #ifdef LEXER_DEBUG
        std::cerr << "[matchPrefixAtCursor]=false first char \"" << c0 << "\" mismatch\n";
        #endif
        return false;
    }

    // For the rest, read from current line buffer by index. Never cross EOL.
    const std::string line = src.currentLineStr();
    unsigned col1 = src.currentColumn();                 // 1-based
    std::size_t idx = (col1 ? col1 : 1) - 1;             // safe 0-based

    // If the pattern is longer than what's left on this physical line, fail.
    if (idx + s.size() > line.size()) {
        #ifdef LEXER_DEBUG
        std::cerr << "[matchPrefixAtCursor]=false pattern longer than line slice\n";
        #endif
        return false;
    }

    // Compare the remaining chars
    #ifdef LEXER_DEBUG
    std::cerr << "[matchPrefixAtCursor]=comparing rest of string \"" << std::string(s.begin() + 1, s.end()) << "\" with \"" << std::string(line.begin() + idx + 1, line.end()) << "\"\n";
    #endif  
    return std::equal(s.begin() + 1, s.end(), line.begin() + idx + 1);
}

// Canonicalize paths for stable comparisons (and lower-case on Windows)
std::string LexerEngine::canonicalKey(const std::string& path) {
    namespace fs = std::filesystem;
    std::error_code ec;
    fs::path p(path);
    fs::path canon = fs::weakly_canonical(p, ec);
    if (ec) canon = p.lexically_normal();
    std::string s = canon.generic_string();
#ifdef _WIN32
    s = to_lower_ascii(std::move(s));
#endif
    return s;
}

static bool longerFirst(const TerminalDef& a, const TerminalDef& b) {
    if (a.spelling.size() != b.spelling.size())
        return a.spelling.size() > b.spelling.size();
    return a.spelling < b.spelling; // stable tie-breaker
}

LexerEngine::LexerEngine(LexerSpec spec)
  : spec_(std::move(spec)),
    haveLookahead_(false),              // <— important
    current_{},                         // TK_INVALID by default
    lookahead_{}                        // TK_INVALID by default
{
    resetSpec(spec_); // builds tables
    // Initialize with EOF token
    emit(TK_EOF, TokenKind::EndOfFile, {});
}

void LexerEngine::addIncludePath(std::string path) { 
    spec_.includePaths.push_back(std::move(path)); 
}

void LexerEngine::resetSpec(LexerSpec spec) {
    spec_ = std::move(spec);

    // Unescape delimiter open/close so "\\n" becomes '\n'
    for (auto& d : spec_.delimiters) {
        d.open  = unescape_basic(d.open);
        d.close = unescape_basic(d.close);
    }

    // Build sorted terminals (longest-first)
    sortedTerminals_ = spec_.terminals;
    std::sort(sortedTerminals_.begin(), sortedTerminals_.end(), longerFirst);

    // Build keyword map
    keywordMap_.clear();
    keywordIds_.clear();
    for (const auto& t : spec_.terminals) {
        if (!t.isKeyword) continue;
        std::string key = t.spelling;
        if (!t.caseSensitive || !spec_.identifiersCaseSensitive)
            key = to_lower_ascii(key);
        keywordMap_[key] = t.id;
        keywordIds_.insert(t.id);
    }
}

const LexerSpec& LexerEngine::spec() const { 
    return spec_; 
}

bool LexerEngine::isKeywordId(TokenId id) const {
    return keywordIds_.count(id) != 0;
}

void LexerEngine::captureDirective(std::string name) {
    capturedNames_.insert(to_lower_ascii(std::move(name)));
}

const std::vector<LexerEngine::CapturedDirective>&
LexerEngine::capturedDirectives() const noexcept {
    return captured_;
}

void LexerEngine::resetInput() {
    // Clear the source stack
    src_.clear();
    
    // Clear lookahead/current token if you want a fresh stream:
    haveLookahead_ = false;
    current_   = Token{};   // TK_INVALID, loc reset
    lookahead_ = Token{};
    tokStart_  = {};
    serial_    = 0;
    captured_.clear();

    // Make 'current_' benign so comment/whitespace scanning doesn't trip on it.
    // (You used to do this in the ctor; do it here too.)
    current_.id   = TK_EOF;
    current_.kind = TokenKind::EndOfFile;
    current_.lexeme.clear();
    current_.loc = {}; // optional

}

void LexerEngine::useIsolatedFileIds() {
    src_.useIsolatedFileIds();
}

bool LexerEngine::setFileName(const std::string& filename) {
    resetInput(); // start fresh
    if (!src_.pushFile(filename)) return false;
    registerTopUnit();            // record this top-level unit
    return true;
}

void LexerEngine::setString(const std::string& virtualName, std::string text) {
    resetInput(); // start fresh
    src_.pushString(virtualName, std::move(text));
    registerTopUnit();            // record this top-level unit    
}

// Peek k-th char ahead within the *current line* without advancing.
// Returns '\n' if you hit the logical end-of-line, '\0' only when at global EOF.
char LexerEngine::peekInline(std::size_t k) const {
    if (src_.atGlobalEof()) return '\0';
    const auto line = src_.currentLineStr();
    const auto idx  = col_to_idx(src_.currentColumn());
    if (idx + k < line.size()) return line[idx + k];
    // we present a logical newline at eol (matches SourceStack::peekChar())
    if (idx + k == line.size()) return '\n';
    // should not reach here for normal use; treat as newline
    return '\n';
}

const Token& LexerEngine::peek() {
    if (!haveLookahead_) {
        Token save = current_;
        nextSymbol();
        lookahead_ = current_;
        current_ = save;
        haveLookahead_ = true;
    }
    return lookahead_;
}

void LexerEngine::emit(TokenId id, TokenKind kind, std::string lexeme) {
    if (tokStart_.fileId == 0) {
        tokStart_.fileId = src_.currentFileId();
        tokStart_.line   = src_.currentLine();
        tokStart_.column = src_.currentColumn();
        tokStart_.unitId = src_.currentUnitId();
    }
    current_.id    = id;
    current_.kind  = kind;
    current_.lexeme = std::move(lexeme);
    current_.loc   = tokStart_;
    current_.seq   = ++serial_;
}

void LexerEngine::emitError(const std::string& message) {
    emit(TK_ERROR, TokenKind::Error, message);
}

void LexerEngine::skipTrivia() {
    // A file's leading UTF-8 BOM is stripped by SourceStack; anywhere else
    // U+FEFF is an ordinary unexpected character.
    src_.skipHorizontalSpace();
    while (true) {
        bool consumedComment = consumeOneComment();
        if (current_.kind == TokenKind::Error) return; // surface once
        if (!consumedComment) break;
        src_.skipHorizontalSpace();
    }
}

bool LexerEngine::consumeOneComment() {
    // Try each configured comment opener at the cursor (by spec only)
    for (const auto& d : spec_.delimiters) {
        if (!d.isComment) continue;

    #if 1
    if (d.isComment) {
        auto line = src_.currentLineStr();
        auto col  = src_.currentColumn();
        #ifdef LEXER_DEBUG
        std::cerr << "[consumeOneComment] col=" << col
                << " open='" << d.open << "' "
                << "line.size=" << line.size()
                << " first bytes="
                << (line.size()>0 ? (int)(unsigned char)line[0] : -1) << ' '
                << (line.size()>1 ? (int)(unsigned char)line[1] : -1) << "\n"
                << "  match=" << matchPrefixAtCursor(src_, d.open) << "\n";
        #endif
    }
    #endif


        if (!matchPrefixAtCursor(src_, d.open)) {
            continue;
        }

        // Remember start for diagnostics
        SourceLocation start;
        start.fileId = src_.currentFileId();
        start.line   = src_.currentLine();
        start.column = src_.currentColumn();
        start.unitId = src_.currentUnitId();

        // consume opener
        for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();

        // Line-comment style: close is the logical newline
        const bool isLine = (d.close.size() == 1 && d.close[0] == '\n');

        if (isLine) {
            // consume until logical '\n' or EOF
            while (true) {
                char ch = src_.peek();
                if (ch == '\n') { src_.advance(); break; }
                if (ch == '\0') break;
                src_.advance();
            }
            #ifdef LEXER_DEBUG
            std::cerr << "[consumeOneComment] Consumed line comment\n";
            #endif
            return true; // trivia consumed
        }

        // Block / possibly nestable comment
        unsigned depth = 1;
        while (true) {
            char ch = src_.peek();
            if (ch == '\0') {
                // Unterminated: surface once and drain to EOF (consistent w/ your engine)
                tokStart_     = start;
                current_.id   = TK_ERROR;
                current_.kind = TokenKind::Error;
                current_.lexeme = "Unterminated comment: " + d.open + "..." + d.close;
                while (!src_.atGlobalEof()) src_.advance();
                #ifdef LEXER_DEBUG
                std::cerr << "[consumeOneComment] Consumed unterminated comment\n";
                #endif
                return true;
            }

            // Optional nesting on explicit request
            if (d.allowNesting && matchPrefixAtCursor(src_, d.open)) {
                for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();
                ++depth;
                #ifdef LEXER_DEBUG
                std::cerr << "[consumeOneComment] Entered block comment, depth=" << depth << "\n";
                #endif
                continue;
            }

            // Close?
            #ifdef LEXER_DEBUG
            std::cerr << "[consumeOneComment] testing for close, \"" << d.close << "\", depth=" << depth << "\n";
            #endif
            if (matchPrefixAtCursor(src_, d.close)) {
                for (std::size_t i = 0; i < d.close.size(); ++i) src_.advance();
                if (--depth == 0) {
                    #ifdef LEXER_DEBUG
                    std::cerr << "[consumeOneComment] Consumed block comment\n";
                    #endif
                    return true;
                }
                #ifdef LEXER_DEBUG
                std::cerr << "[consumeOneComment] Unclosed block comment, depth=" << depth << "\n";
                #endif
                continue;
            }

            // Regular char (includes logical '\n' between lines)
            src_.advance();
        }
    }

    return false; // no comment opener here
}

bool LexerEngine::startsWithAtCursor(const std::string& s) const {
    if (s.empty()) return true;
    const char at = src_.peek();
    if (s[0] == '\n') return at == '\n';
    if (at != s[0])  return false;

    const auto line = src_.currentLineStr();
    const auto idx  = col_to_idx(src_.currentColumn());
    if (idx + s.size() > line.size()) return false; // openers never cross EOL
    return std::equal(s.begin(), s.end(), line.begin() + idx);
}

// Resolve include target, detect active-stack cycles, and push new source
bool LexerEngine::resolveAndPushInclude(const std::string& rawName, std::string* outWhy) {
    namespace fs = std::filesystem;

    auto curDir = fs::path(src_.currentFileNameStr()).parent_path();

    enum class Try { OK, Cycle, Fail };

    std::string lastWhy;
    std::vector<std::string> tried;

    auto canonEq = [&](const std::string& a, const std::string& b) {
        return canonicalKey(a) == canonicalKey(b);
    };

    auto tryOpen = [&](const fs::path& full) -> Try {
        const std::string fullStr = full.string();
        tried.push_back(fullStr);

        // Cycle check against the actual open stack
        for (const auto& name : src_.filenames()) {
            if (canonEq(name, fullStr)) {
                lastWhy = "Include cycle detected for: " + fullStr;
                return Try::Cycle;
            }
        }

        // Capture parent site (BEFORE push)
        uint32_t parentUid = src_.currentUnitId();
        SourceLocation parentSite;
        parentSite.fileId = src_.currentFileId();
        parentSite.line   = src_.currentLine();
        parentSite.column = src_.currentColumn();
        parentSite.unitId = parentUid;
        std::string parentLine = src_.currentLineStr();

        // Try to push
        if (!src_.pushFile(fullStr)) {
            lastWhy = "Cannot open include: " + fullStr;
            return Try::Fail;
        }

        // Register child unit with parent linkage (AFTER push)
        registerIncludeUnit(parentUid, parentSite, std::move(parentLine));
        return Try::OK;
    };

    // Build candidates: current dir first, then include paths
    std::vector<fs::path> candidates;
    if (!rawName.empty()) candidates.push_back(curDir / rawName);
    for (const auto& dir : spec_.includePaths) {
        candidates.push_back(fs::path(dir) / rawName);
    }

    // Try candidates; STOP immediately on Cycle so the message isn't overwritten
    for (const auto& cand : candidates) {
        Try r = tryOpen(cand);
        if (r == Try::OK)    return true;
        if (r == Try::Cycle) { if (outWhy) *outWhy = lastWhy; return false; }
        // else Try::Fail → keep trying other locations
    }

    // Failure: always provide something helpful
    if (outWhy) {
        if (!lastWhy.empty()) {
            *outWhy = lastWhy;
        } else {
            std::string msg = "Include '" + rawName + "' not found. Tried:";
            for (const auto& p : tried) msg += "\n  " + p;
            *outWhy = std::move(msg);
        }
    }
    return false;
}

bool LexerEngine::tryDirective() {
    if (!spec_.handleDirectives) return false;
    if (src_.peek() != '#') return false;

    // Lookahead: require the directive name to follow *immediately* after '#'.
    // If the next character isn't an identifier-start, this is NOT a directive.
    auto line = src_.currentLineStr();
    std::size_t col1 = src_.currentColumn(); // 1-based column at '#'
    if (col1 == 0) return false;
    std::size_t i = col1 - 1;                // index at '#'

    // Need at least one character after '#'
    if (i + 1 >= line.size()) {
        return false; // just '#' at end-of-line → let terminals handle it
    }

    unsigned char afterHash = static_cast<unsigned char>(line[i + 1]);
    if (!is_ident_start(afterHash)) {
        // '# '  or '#"'  or '#1' etc. → NOT a directive, let terminals handle '#'
        return false;
    }

    // It's a directive: actually consume '#' and read the directive name (no whitespace allowed between).
    src_.advance(); // consume '#'

    std::string name;
    while (is_ident_continue(static_cast<unsigned char>(src_.peek()))) {
        name.push_back(src_.peek());
        src_.advance();
    }

    std::string key = to_lower_ascii(name);

    if (key == "include") {
        // After '#include' we allow horizontal whitespace before the filename.
        // (Both `#include "file"` and `#include<file>` are accepted.)
        src_.skipHorizontalSpace();

        char q = src_.peek();
        if (q == '"' || q == '<') {
            char close = (q == '"') ? '"' : '>';
            src_.advance(); // consume opener

            std::string target;
            while (true) {
                char ch = src_.peek();
                if (ch == '\0' || ch == '\n') break;        // missing closer on this line
                if (ch == close) { src_.advance(); break; } // found closer
                target.push_back(ch);
                src_.advance();
            }

            std::string why;
            if (!resolveAndPushInclude(target, &why)) {
                emitError(why.empty()
                             ? (std::string("Cannot open include: ") + target)
                             : why);
                return true; // surfaced error token
            }

            // Successful include push: produce no user-visible token, ask caller to rescan.
            current_.id   = TK_INVALID;
            current_.kind = TokenKind::Directive;
            current_.lexeme.clear();
            return true;
        }

        emitError("Expected \"file\" or <file> after #include");
        return true;
    }

    if (capturedNames_.count(key) != 0) {
        // A registered directive: keep the rest of the line as written, for
        // the owner. It is read raw, so a comment opener inside it is text.
        CapturedDirective d;
        d.name     = key;
        d.loc      = tokStart_;
        d.fileName = fileNameById(tokStart_.fileId);
        while (true) {
            const char ch = src_.peek();
            if (ch == '\0' || ch == '\n') break;
            d.payload.push_back(ch);
            src_.advance();
        }
        captured_.push_back(std::move(d));

        // Like a successful include: no user-visible token, rescan.
        current_.id   = TK_INVALID;
        current_.kind = TokenKind::Directive;
        current_.lexeme.clear();
        return true;
    }

    // Any other '#<ident>' is a generic directive token (e.g., #if, #endif, #pragma, etc.)
    // We don't parse their payloads here; higher layers may.
    emit(TK_DIRECTIVE, TokenKind::Directive, name);
    return true;
}

bool LexerEngine::tryDelimited() {
    for (const auto& d : spec_.delimiters) {

        #ifdef LEXER_DEBUG
        {
            char c = src_.peek();
            if (c == '<') {
                auto ln = src_.currentLineStr();
                auto col = src_.currentColumn();
                std::cerr << "[DLIM] at col=" << col << " first bytes="
                        << (ln.size()>0 ? (int)(unsigned char)ln[0] : -1) << ' '
                        << (ln.size()>1 ? (int)(unsigned char)ln[1] : -1)
                        << " matchOpen<'<'>=" << matchPrefixAtCursor(src_, std::string("<"))
                        << "\n";
            }
        }
        #endif

        if (d.isComment) continue;                 // handled in trivia
        if (!matchPrefixAtCursor(src_, d.open)) continue;

        // consume opener
        for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();

        std::string payload;
        unsigned depth = 1;
        bool ok = true;
        bool closeEscaped = false;   // an escape consumed a closing delimiter

        while (true) {
            char ch = src_.peek();
            if (ch == '\0') { ok = false; break; }

            // A single-line delimiter ends at the line end, unconsumed, so the
            // error stays at the opener rather than at the next quote below.
            if (d.singleLine && ch == '\n') { ok = false; break; }

            // single-char newline closer (rare but supported)
            if (d.close.size() == 1 && d.close[0] == '\n' && ch == '\n') {
                src_.advance();
                if (--depth == 0) break;
                payload.push_back('\n');
                continue;
            }

            // escapes
            if (d.allowEscapes && ch == '\\') {
                payload.push_back(ch); src_.advance();
                char next = src_.peek();
                if (next == '\0') { ok = false; break; }
                if (d.singleLine && next == '\n') { ok = false; break; }
                closeEscaped = closeEscaped || matchPrefixAtCursor(src_, d.close);
                payload.push_back(next); src_.advance();
                continue;
            }

            // nesting
            if (d.allowNesting && matchPrefixAtCursor(src_, d.open)) {
                for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();
                payload.append(d.open);
                ++depth;
                continue;
            }

            // close?
            if (matchPrefixAtCursor(src_, d.close)) {
                for (std::size_t i = 0; i < d.close.size(); ++i) src_.advance();
                if (--depth == 0) break;
                payload.append(d.close);
                continue;
            }

            // regular char
            payload.push_back(ch);
            src_.advance();
        }

        if (!ok && d.singleLine) {
            const std::string what = (d.id == TK_CHARLIT) ? "character literal"
                                   : (d.id == TK_STRING)  ? "string literal"
                                   : d.open + "..." + d.close;
            std::string msg = what + " is not closed on its line";
            // A character literal decodes its escape, so the cure is certain;
            // what a string's escape means is the language's, so it is named
            // without a cure.
            if (closeEscaped && d.id == TK_CHARLIT)
                msg += "; the backslash escapes the closing " + d.close +
                       ", so a backslash is written " + d.open + "\\\\" + d.close;
            else if (closeEscaped)
                msg += "; the backslash before the closing " + d.close + " escapes it";
            emitError(msg);
            return true;
        }
        if (!ok) {
            emitError("Unterminated delimited block: " + d.open + "..." + d.close);
            return true;
        }

        std::string lexeme = d.includeDelims ? (d.open + payload + d.close)
                                             : std::move(payload);

        TokenKind kind = (d.id == TK_STRING)  ? TokenKind::String
                       : (d.id == TK_CHARLIT) ? TokenKind::CharLiteral
                                              : TokenKind::BlockText;
        emit(d.id, kind, std::move(lexeme));
        return true;
    }
    return false;
}

bool LexerEngine::tryTerminal() {
    for (const auto& t : sortedTerminals_) {
        if (t.isKeyword) continue; // keywords are recognized in the ident path
        if (!matchPrefixAtCursor(src_, t.spelling)) continue;

        for (std::size_t i = 0; i < t.spelling.size(); ++i) src_.advance();
        emit(t.id, TokenKind::Terminal, t.spelling);
        return true;
    }
    return false;
}

bool LexerEngine::tryIdentifierOrKeyword() {
    char c = src_.peek();
    if (!is_ident_start(static_cast<unsigned char>(c))) return false;

    std::string word;
    while (is_ident_continue(static_cast<unsigned char>(src_.peek()))) {
        word.push_back(src_.peek());
        src_.advance();
    }

    std::string key = spec_.identifiersCaseSensitive ? word : to_lower_ascii(word);
    auto it = keywordMap_.find(key);
    if (it != keywordMap_.end()) {
        emit(it->second, TokenKind::Keyword, word);
    } else {
        emit(TK_IDENTIFIER, TokenKind::Identifier, word);
    }
    return true;
}

bool LexerEngine::tryNumber() {
    auto is_dig = [](unsigned char c){ return c >= '0' && c <= '9'; };

    // Decide if this position can start a number
    const char c0 = src_.peek();
    bool starts = false;
    if (is_dig(static_cast<unsigned char>(c0))) {
        starts = true;
    } else if (c0 == '.') {
        // leading-dot form only if next is a digit → do not consume here
        const char c1 = peekInline(1);
        starts = is_dig(static_cast<unsigned char>(c1));
    }
    if (!starts) return false;

    // Now actually consume
    std::string num;

    auto consumeDigits = [&](){
        int cnt = 0;
        while (is_dig(static_cast<unsigned char>(src_.peek()))) {
            num.push_back(src_.peek()); src_.advance(); ++cnt;
        }
        return cnt;
    };

    if (is_dig(static_cast<unsigned char>(src_.peek()))) {
        consumeDigits();
        // Do not consume '.' if followed by another '.' — that is the range operator (..)
        if (src_.peek() == '.' && peekInline(1) != '.') { num.push_back('.'); src_.advance(); consumeDigits(); }
    } else {
        // must be '.' + digits
        num.push_back('.'); src_.advance();
        consumeDigits(); // at least one by predicate
    }

    // exponent part
    if (src_.peek() == 'e' || src_.peek() == 'E') {
        num.push_back(src_.peek()); src_.advance();
        if (src_.peek() == '+' || src_.peek() == '-') { num.push_back(src_.peek()); src_.advance(); }
        if (consumeDigits() == 0) {
            emitError("Malformed exponent in number");
            return true;
        }
    }

    emit(TK_NUMBER, TokenKind::Number, std::move(num));
    return true;
}

inline void log_printer(bucle::lex::SourceStack & src__) {
    auto fileid = src__.currentFileId();
    #ifdef LEXER_DEBUG
    std::cerr << "[TRACE] Lexing started in file ID=" << fileid;
    #endif
    auto line = src__.currentLineStr();
    unsigned col = src__.currentColumn();
    #ifdef LEXER_DEBUG
    std::cerr << "[TRACE] first line size=" << line.size()
            << " col=" << col
            << " bytes: ";
    #endif
    for (size_t i = 0; i < std::min<size_t>(8, line.size()); ++i) {
        unsigned b = static_cast<unsigned char>(line[i]);
        std::cerr << std::hex << b << ' ';
    }
    #ifdef LEXER_DEBUG
    std::cerr << std::dec << "\n[TRACE] first 4 chars: '"
            << (line.size() > 0 ? line[0] : '?')
            << (line.size() > 1 ? line[1] : '?')
            << (line.size() > 2 ? line[2] : '?')
            << (line.size() > 3 ? line[3] : '?')
            << "'\n";
    #endif
}

void LexerEngine::nextSymbol() {
    
    volatile int barrier = 0; (void)barrier; // prevent inlining and optimization across this function

    if (haveLookahead_) { 
        current_ = lookahead_;
        haveLookahead_ = false;
        return;
    }

    while (true) {
        // Step 8: consume whitespace.
        // When emitNewline is set, stop at '\n' so it can be emitted as TK_NEWLINE.
        if (spec_.emitNewline) {
            while (!src_.atGlobalEof()) {
                char c = src_.peek();
                if (c != ' ' && c != '\t' && c != '\r') break;
                src_.advance();
            }
        } else {
            src_.skipHorizontalSpace();
        }

        // EOF?
        if (src_.atGlobalEof()) { emit(TK_EOF, TokenKind::EndOfFile, {}); return; }

        // Emit newline token when in newline-significant mode
        if (spec_.emitNewline && src_.peek() == '\n') {
            tokStart_.fileId = src_.currentFileId();
            tokStart_.line   = src_.currentLine();
            tokStart_.column = src_.currentColumn();
            tokStart_.unitId = src_.currentUnitId();
            src_.advance();
            emit(TK_NEWLINE, TokenKind::NewLine, {});
            return;
        }

        // Step 1: comments → skip completely (repeat to coalesce runs)
        #ifdef LEXER_DEBUG
        std::cerr << "[nextSymbol] Scanning for comments at line "
                  << src_.currentLine() << " col " << src_.currentColumn() << "\n";
        #endif
        bool anyComment = false;
        while (consumeOneComment()) {
            #ifdef LEXER_DEBUG
            std::cerr << "[nextSymbol] Consumed a comment at line "
                      << src_.currentLine() << " col " << src_.currentColumn() << "\n";
            #endif
            anyComment = true;
            if (current_.kind == TokenKind::Error && !current_.lexeme.empty()) {
                #ifdef LEXER_DEBUG
                std::cerr << "[nextSymbol] Surfacing comment error: " << current_.lexeme << "\n";
                #endif
                return; // unterminated block → surfaced once
            }
            if (spec_.emitNewline) {
                while (!src_.atGlobalEof()) {
                    char c = src_.peek();
                    if (c != ' ' && c != '\t' && c != '\r') break;
                    src_.advance();
                }
            } else {
                src_.skipHorizontalSpace();
            }
            if (src_.atGlobalEof()) {
                emit(TK_EOF, TokenKind::EndOfFile, {}); 
                #ifdef LEXER_DEBUG
                std::cerr << "[nextSymbol] Reached EOF while skipping comments\n";
                #endif
                return; 
            }
        }
        if (anyComment) {
            #ifdef LEXER_DEBUG
            std::cerr << "[nextSymbol] Finished consuming comments, resuming at line "
                      << src_.currentLine() << " col " << src_.currentColumn() << "\n";
            #endif
            continue; // reloop: there might be more whitespace/comments
        }

        // capture token start (after trivia and comments)
        tokStart_.fileId = src_.currentFileId();
        tokStart_.line   = src_.currentLine();
        tokStart_.column = src_.currentColumn();
        tokStart_.unitId = src_.currentUnitId();

        // Step 2: directives
        #ifdef LEXER_DEBUG
        std::cerr << "[nextSymbol] Scanning for directives at line "
                  << src_.currentLine() << " col " << src_.currentColumn() << "\n";
        #endif

        if (spec_.handleDirectives && tryDirective()) {
            if (current_.kind == TokenKind::Error) {
                #ifdef LEXER_DEBUG
                std::cerr << "[nextSymbol] Surfacing directive error: " << current_.lexeme << "\n";
                #endif
                return;  // bad directive surfaced
            }
            if (current_.id == TK_INVALID || current_.kind == TokenKind::EndOfFile) {
                // include pushed, etc. → rescan
                #ifdef LEXER_DEBUG
                std::cerr << "[nextSymbol] Rescanning after directive handling\n";
                #endif
                continue;
            }
            return; // emitted a directive token
        }
        
        // Step 3: number
        #ifdef LEXER_DEBUG
        std::cerr << "[nextSymbol] Scanning for numbers at line "
                  << src_.currentLine() << " col " << src_.currentColumn() << "\n";
        #endif
        if (tryNumber()) return;

        // Step 4: delimited text (strings / code blocks; NOT comments)
        #ifdef LEXER_DEBUG
        std::cerr << "[nextSymbol] Scanning for delimited text at line "
                  << src_.currentLine() << " col " << src_.currentColumn() << "\n";
        #endif
        if (tryDelimited()) return;

        // Step 5: terminals (longest-first; already sorted in resetSpec)
        #ifdef LEXER_DEBUG
        std::cerr << "[nextSymbol] Scanning for terminals at line "
                  << src_.currentLine() << " col " << src_.currentColumn() << "\n";
        #endif
        if (tryTerminal()) return;

        // Step 6 + 7: keywords (first) and identifiers (fallback)
        #ifdef LEXER_DEBUG
        std::cerr << "[nextSymbol] Scanning for keywords at line "
                  << src_.currentLine() << " col " << src_.currentColumn() << "\n";
        #endif
        if (tryIdentifierOrKeyword()) return;

        // Fallback: unknown single char ⇒ error (and advance so we never loop)
        char bad = src_.peek();
        std::string msg = "Unexpected character '"; msg.push_back(bad); msg += "'";
        src_.advance();                     // make progress
        emitError(msg);
        return;
    }
}

const Token& LexerEngine::current() const { 
    return current_; 
}

// Compatibility getters
unsigned int LexerEngine::getSymbol() const { 
    return current_.id; 
}

std::string  LexerEngine::getSymbolStr() const { 
    return current_.lexeme; 
}

unsigned int LexerEngine::currentLine() const { 
    return src_.currentLine(); 
}

unsigned int LexerEngine::currentColumn() const { 
    return src_.currentColumn(); 
}

unsigned int LexerEngine::currentFileName() const { 
    return src_.currentFileId(); 
}

std::string  LexerEngine::currentLineStr() const { 
    return src_.currentLineStr(); 
}

bool LexerEngine::eof() const { 
    return current_.kind == TokenKind::EndOfFile; 
}


std::vector<LexerEngine::IncludeFrame> LexerEngine::includeChain(uint32_t unitId) const {
    std::vector<IncludeFrame> chain;
    if (units_.empty() || unitId == 0 || unitId >= units_.size()) return chain;

    uint32_t u = unitId;
    // Walk up to root
    while (u != 0) {
        const auto& ii = units_[u];
        IncludeFrame f;
        f.unitId = ii.unitId;
        f.fileId = ii.fileId;
        f.parentSite = ii.parentSite;       // for root, parentUnitId==0 and parentSite may be default
        f.parentLineText = ii.parentLineText;
        chain.push_back(std::move(f));
        u = ii.parentUnitId;
    }
    // chain is [unit .. root]; reverse to [root .. unit]
    std::reverse(chain.begin(), chain.end());
    return chain;
}

std::string LexerEngine::fileNameById(uint32_t fileId) const {
    return src_.fileNameById(fileId); 
}

void LexerEngine::reportErrorAt(const SourceLocation& loc,
                                int width,
                                const std::string& message,
                                int tabWidth,
                                bool /*useColor*/,
                                std::ostream& out) const
{
    std::string filename = fileNameById(loc.fileId);
    out << filename << ":" << loc.line << ":" << loc.column << ": error";
    if (!message.empty()) out << ": " << message;
    out << "\n";

    std::string rawLine = lineTextAt(loc.fileId, loc.line);  // always fetch

    if (!rawLine.empty()) {
        std::string disp = expandTabs(rawLine, tabWidth);
        int vcol = visualColumnFor(rawLine, static_cast<int>(loc.column), tabWidth);
        int w = std::max(1, width);
        out << disp << "\n";
        out << std::string(static_cast<std::size_t>(std::max(1, vcol) - 1), '-')   // underline left
            << '^' << std::string(static_cast<std::size_t>(w - 1), '~') << "\n";   // primary + continuation
    }
}

void LexerEngine::reportCurrentError(const std::string& message,
                                     int tabWidth,
                                     bool useColor,
                                     std::ostream& out) const
{
    const Token& t = current();
    // First, print include chain notes (root .. up to parent of current)
    auto chain = includeChain(t.loc.unitId);
    // chain[i] has .parentSite describing where that unit was included from the previous
    // For each edge except the last (which is the current unit), show "included from ..."
    for (size_t i = 0; i + 1 < chain.size(); ++i) {
        const auto& edgeToChild = chain[i + 1];      // child unit
        const auto& parentSite  = edgeToChild.parentSite;
        if (parentSite.fileId == 0) continue;        // root
        std::string parentName = fileNameById(parentSite.fileId);
        out << "in file included from " << parentName << ":"
            << parentSite.line << ":" << parentSite.column << ":\n";
        if (!edgeToChild.parentLineText.empty()) {
            std::string disp = ::expandTabs(edgeToChild.parentLineText, tabWidth);
            int vcol = ::visualColumnFor(edgeToChild.parentLineText, static_cast<int>(parentSite.column), tabWidth);
            out << disp << "\n";
            out << std::string(static_cast<std::size_t>(std::max(1, vcol) - 1), '-') << "^\n";
        }
    }

    // Then, print the main error at the current token
    int width = 1;
    if (!t.lexeme.empty()) width = static_cast<int>(t.lexeme.size());
    reportErrorAt(t.loc, width, message, tabWidth, useColor, out);
}

// ensure units_ can store index == unitId
void LexerEngine::ensureUnitCapacity(uint32_t unitId) {
    if (units_.empty()) units_.resize(1);      // index 0 unused
    if (unitId >= units_.size()) units_.resize(unitId + 1);
}

std::string LexerEngine::lineTextAt(uint32_t fileId, unsigned line) const {
    // Implement via SourceStack; e.g., src_.lineTextAt(fileId, line)
    // If SourceStack lacks this, add it there; it's a small helper.
    return src_.lineTextAt(fileId, line); // <-- implement this in SourceStack
}

// record a top-level push (no parent)
void LexerEngine::registerTopUnit() {
    uint32_t uid = src_.currentUnitId();
    uint32_t fid = src_.currentFileId();
    ensureUnitCapacity(uid);
    IncludeInstance ii;
    ii.unitId = uid; ii.fileId = fid; ii.parentUnitId = 0;
    units_[uid] = std::move(ii);

    // Until a token is scanned, the token start is the input's own 1:1. An
    // input with no token - empty, or only trivia - pops its source before its
    // end-of-file is emitted, so the stack can no longer say where that was.
    tokStart_.fileId = fid;
    tokStart_.line   = 1;
    tokStart_.column = 1;
    tokStart_.unitId = uid;
}

// record an include push (with parent info)
void LexerEngine::registerIncludeUnit(uint32_t parentUnitId, const SourceLocation& parentSite, std::string parentLine) {
    uint32_t uid = src_.currentUnitId();
    uint32_t fid = src_.currentFileId();
    ensureUnitCapacity(uid);
    IncludeInstance ii;
    ii.unitId = uid; ii.fileId = fid; ii.parentUnitId = parentUnitId;
    ii.parentSite = parentSite; ii.parentLineText = std::move(parentLine);
    units_[uid] = std::move(ii);
}    


} // namespace bucle::lex
