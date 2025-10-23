// =============================================
// File: src\core\lexer\lexer_engine.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <iostream> // std::cerr

#include <buchar/lexer/lexer_engine.hpp>
#include <buchar/lexer/lexer_config.hpp>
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

} // namespace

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
    for (const auto& t : spec_.terminals) {
        if (!t.isKeyword) continue;
        std::string key = t.spelling;
        if (!t.caseSensitive || !spec_.identifiersCaseSensitive)
            key = to_lower_ascii(key);
        keywordMap_[key] = t.id;
    }
}

void LexerEngine::resetInput() {
    // Clear the source stack
    src_.clear();
    
    // Clear lookahead/current token if you want a fresh stream:
    haveLookahead_ = false;
    current_   = Token{};   // TK_INVALID, loc reset
    lookahead_ = Token{};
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
    current_.loc = tokStart_;
    /*
    current_.loc.fileId = src_.currentFileId();
    current_.loc.line   = src_.currentLine();
    current_.loc.column = src_.currentColumn();
    current_.loc.unitId = src_.currentUnitId();
    */
}

void LexerEngine::emitError(const std::string& message) {
    emit(TK_ERROR, TokenKind::Error, message);
}

void LexerEngine::skipTrivia() {
    // Remove UTF-8 BOM if present at start-of-line
    if (src_.currentColumn() == 1) {
        auto line = src_.currentLineStr();
        if (line.size() >= 3 &&
            static_cast<unsigned char>(line[0]) == 0xEF &&
            static_cast<unsigned char>(line[1]) == 0xBB &&
            static_cast<unsigned char>(line[2]) == 0xBF) {
            src_.advance(); // EF
            src_.advance(); // BB
            src_.advance(); // BF
        }
    }

    src_.skipHorizontalSpace();
    while (true) {
        bool consumedComment = consumeOneComment();
        if (current_.kind == TokenKind::Error) return; // surface once
        if (!consumedComment) break;
        src_.skipHorizontalSpace();
    }
}

bool LexerEngine::consumeOneComment() {
    for (const auto& d : spec_.delimiters) {
        if (!d.isComment) continue;
        if (!startsWithAtCursor(d.open)) continue;

        // Remember where comment started
        SourceLocation commentStart;
        commentStart.fileId = src_.currentFileId();
        commentStart.line   = src_.currentLine();
        commentStart.column = src_.currentColumn();
        commentStart.unitId = src_.currentUnitId();

        // Consume opener
        for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();

        const bool isLineComment = (d.open == "//" && d.close == "\n" && !d.allowNesting);
        if (isLineComment) {
            // Consume until logical newline or true EOF
            while (true) {
                char ch = src_.peek();
                if (ch == '\n') { src_.advance(); break; } // consume the logical NL
                if (ch == '\0') break;                      // comment to EOF is fine
                src_.advance();                              // regular char
            }
            return true; // trivia consumed
        }

        // Block / nestable comment
        unsigned depth = 1;
        while (true) {
            char ch = src_.peek();
            if (ch == '\0') {
                // true EOF with unclosed block
                tokStart_ = commentStart;
                emitError("Unterminated comment: " + d.open + "..." + d.close);

                // Drain to global EOF so we don't trip on '\0' again on the next call
                while (!src_.atGlobalEof()) src_.advance();
                return true; // surfaced error ONCE
            }
            
            // Nesting?
            if (d.allowNesting && startsWithAtCursor(d.open)) {
                for (std::size_t i = 0; i < d.open.size(); ++i) src_.advance();
                ++depth;
                continue;
            }

            // Close?
            if (startsWithAtCursor(d.close)) {
                for (std::size_t i = 0; i < d.close.size(); ++i) src_.advance();
                if (--depth == 0) return true; // done
                continue;
            }

            // Regular char (including logical '\n' between lines)
            src_.advance();
        }
    }
    return false; // no comment opener
}


bool LexerEngine::startsWithAtCursor(const std::string& s) const {
    if (s.empty()) return true;

    // Cheap & correct guard: the *actual* next char must match
    char at = src_.peek();
    if (s[0] == '\n') {
        // We are “at newline” iff SourceStack exposes the logical '\n' at the cursor.
        return at == '\n';
    }
    if (at != s[0]) return false;

    // Compare inside the current line buffer using 1-based column
    auto line = src_.currentLineStr();
    unsigned col1 = src_.currentColumn();
    // If a buggy column ever returns 0, treat as 1 (defensive)
    std::size_t idx = (col1 ? col1 : 1) - 1;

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

    // Any other '#<ident>' is a generic directive token (e.g., #if, #endif, #pragma, etc.)
    // We don't parse their payloads here; higher layers may.
    emit(TK_DIRECTIVE, TokenKind::Directive, name);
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
            emit(t.id, TokenKind::Terminal, t.spelling); // NEW: keep spelling for width & debugging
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
    if (haveLookahead_) { current_ = lookahead_; haveLookahead_ = false; return; }

    while (true) {
        if (src_.atGlobalEof()) { emit(TK_EOF, TokenKind::EndOfFile, {}); return; }

        skipTrivia();
        
        if (src_.atGlobalEof()) { emit(TK_EOF, TokenKind::EndOfFile, {}); return; }
        
        tokStart_.fileId = src_.currentFileId();
        tokStart_.line   = src_.currentLine();
        tokStart_.column = src_.currentColumn();
        tokStart_.unitId = src_.currentUnitId();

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

    // If we can show the *current* line, do so (typical for current token).
    // Otherwise, we print only the header (parent-site lines will be shown via includeChain() printing).
    std::string rawLine;
    if (src_.currentFileId() == loc.fileId && src_.currentLine() == loc.line) {
        rawLine = src_.currentLineStr();
    }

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

// record a top-level push (no parent)
void LexerEngine::registerTopUnit() {
    uint32_t uid = src_.currentUnitId();
    uint32_t fid = src_.currentFileId();
    ensureUnitCapacity(uid);
    IncludeInstance ii;
    ii.unitId = uid; ii.fileId = fid; ii.parentUnitId = 0;
    units_[uid] = std::move(ii);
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


} // namespace buchar::lex
