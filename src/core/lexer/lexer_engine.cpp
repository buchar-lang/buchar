// =============================================
// File: source/core/lexer/lexer_engine.cpp
// =============================================
#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/lexer_config.hpp>
#include <filesystem>
#include <algorithm>

namespace buchar::lex {

using std::string;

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

LexerEngine::LexerEngine(LexerSpec spec) : spec_(std::move(spec)) {
    resetSpec(spec_); // builds tables
    // Initialize with EOF token
    emit(TK_EOF, TokenKind::EndOfFile, {});
}

void LexerEngine::resetSpec(LexerSpec spec) {
    spec_ = std::move(spec);

    // Build sorted terminals (longest-first)
    sortedTerminals_ = spec_.terminals;
    std::sort(sortedTerminals_.begin(), sortedTerminals_.end(), longerFirst);

    // Build keyword map
    keywordMap_.clear();
    for (const auto& t : spec_.terminals) {
        if (!t.isKeyword) continue;
        std::string key = t.spelling;
        if (!t.caseSensitive || !spec_.identifiersCaseSensitive)
            key = to_lower_ascii(key);
        keywordMap_[key] = t.id;
    }
}

bool LexerEngine::setFileName(const std::string& filename) {
    if (!src_.pushFile(filename)) return false;
    return true;
}

void LexerEngine::setString(const std::string& virtualName, std::string text) {
    src_.pushString(virtualName, std::move(text));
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
    current_.id    = id;
    current_.kind  = kind;
    current_.lexeme = std::move(lexeme);
    current_.loc.fileId = src_.currentFileId();
    current_.loc.line   = src_.currentLine();
    current_.loc.column = src_.currentColumn();
}

void LexerEngine::emitError(const std::string& message) {
    emit(TK_ERROR, TokenKind::Error, message);
}

void LexerEngine::skipTrivia() {
    // whitespace first
    src_.skipHorizontalSpace();

    // then repeatedly consume comments + following whitespace
    while (true) {
        bool consumedComment = consumeOneComment();
        if (!consumedComment) break;
        src_.skipHorizontalSpace();
    }
}

bool LexerEngine::consumeOneComment() {
    for (const auto& d : spec_.delimiters) {
        if (!d.isComment) continue;
        if (!startsWithAtCursor(d.open)) continue;

        // consume opener
        for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();

        unsigned depth = 1;
        bool ok = true;

        while (true) {
            char ch = src_.peek();
            if (ch == '\0') { ok = false; break; }

            // special-case newline closer (due to SourceStack's logical '\n')
            if (d.close.size() == 1 && d.close[0] == '\n' && ch == '\n') {
                src_.advance();
                if (--depth == 0) break;
                continue;
            }

            // optional nesting
            if (d.allowNesting && startsWithAtCursor(d.open)) {
                for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();
                ++depth; continue;
            }

            if (startsWithAtCursor(d.close)) {
                for (std::size_t i = 0; i < d.close.size(); ++i) src_.advance();
                if (--depth == 0) break;
                continue;
            }

            // escapes not relevant for comments; just advance
            src_.advance();
        }

        if (!ok) {
            emitError("Unterminated comment: " + d.open + "..." + d.close);
            return true; // surfaced an error token
        }

        return true; // consumed a comment, no token emitted
    }
    return false; // no comment opener here
}

bool LexerEngine::startsWithAtCursor(const std::string& s) const {
    // Only matches within the current line buffer (operators never cross lines)
    auto line = src_.currentLineStr();
    auto col1 = src_.currentColumn();
    // convert to 0-based index
    if (col1 == 0) return false;
    std::size_t idx = col1 - 1;
    if (idx + s.size() > line.size()) return false;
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

        // Try to push
        if (!src_.pushFile(fullStr)) {
            lastWhy = "Cannot open include: " + fullStr;
            return Try::Fail;
        }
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

    // current cursor position
    char c = src_.peek();
    if (c != '#') return false;

    // Consume '#'
    src_.advance();
    skipTrivia();

    // Read a word (directive name)
    std::string word;
    while (is_ident_continue(static_cast<unsigned char>(src_.peek()))) {
        word.push_back(src_.peek());
        src_.advance();
    }

    std::string key = to_lower_ascii(word);
    if (key == "include") {
        skipTrivia();
        // Accept "filename" or <filename>
        char q = src_.peek();
        if (q == '"' || q == '<') {
            char close = (q == '"') ? '"' : '>';
            src_.advance(); // consume opener
            std::string name;
            while (true) {
                char ch = src_.peek();
                if (ch == '\0' || ch == '\n') break; // not found on line → error
                if (ch == close) { src_.advance(); break; }
                name.push_back(ch);
                src_.advance();
            }
            std::string why;
            if (!resolveAndPushInclude(name, &why)) {
                emitError(why.empty() ? (std::string("Cannot open include: ") + name) : why);
                return true;
            }
            // Consumed directive, produced no token; let caller rescan from new file
            current_.id   = TK_INVALID;
            current_.kind = TokenKind::Directive;
            current_.lexeme.clear();
            return true; // consumed directive entirely, no token emitted
        }
        emitError("Expected \"file\" or <file> after #include");
        return true;
    }

    // Unknown directive → emit as directive token text for now
    emit(TK_DIRECTIVE, TokenKind::Directive, word);
    return true;
}

bool LexerEngine::tryDelimited() {
    // Try each configured delimiter's opener (all are short, on one line)
    for (const auto& d : spec_.delimiters) {
        if (d.isComment) continue;            // <-- ignore comments here
        if (!startsWithAtCursor(d.open)) continue;

        // consume opener
        for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();

        std::string payload;
        unsigned depth = 1;
        bool ok = true;

        while (true) {
            char ch = src_.peek();
            if (ch == '\0') { ok = false; break; }

            if (d.close.size() == 1 && d.close[0] == '\n' && ch == '\n') {
                src_.advance();               // consume the logical newline
                if (--depth == 0) break;      // finished the block
                payload.push_back('\n');      // nested case (unlikely for //), mirror non-\n behavior
                continue;
            }

            // escapes (only in single-character close contexts makes sense for now)
            if (d.allowEscapes && ch == '\\') {
                payload.push_back(ch); src_.advance();
                char next = src_.peek();
                if (next == '\0') { ok = false; break; }
                payload.push_back(next); src_.advance();
                continue;
            }

            // check nested open/close (only if allowNesting; multi-char opens supported)
            if (d.allowNesting && startsWithAtCursor(d.open)) {
                for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();
                payload.append(d.open);
                ++depth; continue;
            }
            if (startsWithAtCursor(d.close)) {
                // close one level
                for (std::size_t i = 0; i < d.close.size(); ++i) src_.advance();
                if (--depth == 0) break; // finished
                payload.append(d.close);
                continue;
            }

            // regular char
            payload.push_back(ch);
            src_.advance();
        }

        if (!ok) {
            emitError("Unterminated delimited block: " + d.open + "..." + d.close);
            return true;
        }

        std::string lexeme = d.includeDelims ? (d.open + payload + d.close) : std::move(payload);

        if (d.isComment && spec_.skipCommentsToWhitespace) {
            // discard comment and continue lexing next token
            skipTrivia();
            return tryDelimited(); // there may be another comment right away
        }

        TokenKind kind = (d.id == TK_STRING) ? TokenKind::String : TokenKind::BlockText;
        emit(d.id, kind, std::move(lexeme));
        return true;
    }
    return false;
}

bool LexerEngine::tryTerminal() {
    // Try longest-first punctuators & textual terminals (operators and keywords)
    for (const auto& t : sortedTerminals_) {
        if (t.isKeyword) continue; // textual keywords are handled in identifier path
        if (startsWithAtCursor(t.spelling)) {
            for (std::size_t i = 0; i < t.spelling.size(); ++i) src_.advance();
            emit(t.id, TokenKind::Terminal, {});
            return true;
        }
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
    // Minimal: [0-9]+(\.[0-9]*)?([eE][+-]?[0-9]+)?  |  \.[0-9]+([eE][+-]?[0-9]+)?
    auto saveLine = src_.currentLine();
    auto saveCol  = src_.currentColumn();

    std::string num;
    auto consumeDigits = [&](){
        int cnt = 0;
        while (is_decimal_digit(static_cast<unsigned char>(src_.peek()))) {
            num.push_back(src_.peek()); src_.advance(); ++cnt;
        }
        return cnt;
    };

    bool seen = false;
    if (is_decimal_digit(static_cast<unsigned char>(src_.peek()))) {
        consumeDigits();
        seen = true;
        if (src_.peek() == '.') {
            num.push_back('.'); src_.advance();
            consumeDigits();
        }
    } else if (src_.peek() == '.') {
        // .5 style
        num.push_back('.'); src_.advance();
        if (consumeDigits() == 0) {
            // not a number actually (just a dot); rollback by emitting nothing
            // (the caller will try terminals and find '.')
            // We can't rollback cursor easily with this SourceStack, so bail out:
            // Indicate failure and let caller treat '.' as a terminal.
            // (To support rollback we'd need a more involved mark/restore.)
            // Here we just signal failure and leave the '.' consumed – but then it becomes a bug.
            // To avoid that, disallow the leading-dot form for now.
            // === Simplification: we DO NOT support leading-dot numbers in this minimal pass ===
            // Remove the dot we consumed by emitting it as an ERROR token with message
            emitError("Standalone '.' encountered; leading-dot numbers disabled in minimal lexer.");
            return true;
        }
        seen = true;
    }

    if (!seen) return false;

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

void LexerEngine::nextSymbol() {
    if (haveLookahead_) {
        current_ = lookahead_;
        haveLookahead_ = false;
        return;
    }

    while (true) {
        if (src_.atGlobalEof()) { emit(TK_EOF, TokenKind::EndOfFile, {}); return; }

        // Always arrive here on a token boundary: whitespace/comments removed
        skipTrivia();
        if (src_.atGlobalEof()) { emit(TK_EOF, TokenKind::EndOfFile, {}); return; }

        // 1) Directives (#include) – may push a new file (no token)
        if (tryDirective()) {
            if (current_.kind == TokenKind::Error) return;                // surfaced error
            if (current_.id == TK_INVALID || current_.kind == TokenKind::EndOfFile) {
                // e.g., pushed include → rescan from new location
                continue;
            }
            return; // produced a directive token (unknown directive)
        }

        // 2) Delimited tokens (strings / block-text)
        if (tryDelimited()) return;

        // 3) Operators/punctuators
        if (tryTerminal()) return;

        // 4) Identifier / keyword
        if (tryIdentifierOrKeyword()) return;

        // 5) Number
        if (tryNumber()) return;

        // 6) Fallback: unknown single char → error and advance
        char bad = src_.peek();
        std::string msg = "Unexpected character '"; msg.push_back(bad); msg += "'";
        src_.advance();
        emitError(msg);
        return;
    }
}


} // namespace buchar::lex
