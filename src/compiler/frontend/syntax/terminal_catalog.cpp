// =============================================
// File: src\core\syntax\terminal_catalog.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp>

#include <algorithm>
#include <cctype>
#include <stdexcept>
#include <utility>

using bucle::syntax::TerminalCatalog;
using bucle::syntax::TerminalRecord;

namespace {

inline void push_unique(std::vector<std::string>& v, const std::string& s) {
    if (s.empty()) return;
    if (std::find(v.begin(), v.end(), s) == v.end()) v.push_back(s);
}

inline bool isIdentChar(unsigned char ch) {
    return std::isalnum(ch) || ch == '_';
}

} // namespace

TerminalCatalog::TerminalCatalog(std::string tokenNamePrefix,
                                 bucle::lex::TokenId startId)
  : prefix_(std::move(tokenNamePrefix))
  , nextId_(startId)
{}

// ---- Canonical base name policy ------------------------------------------------

std::string TerminalCatalog::canonicalBaseFromSpelling(const std::string& spelling) {
    // Policy: alnum runs → UPPER words joined by '_'
    // punctuation → named words; fallback U<code>
    auto emitWord = [](std::string& acc, const std::string& w) {
        if (!acc.empty()) acc += "_";
        acc += w;
    };

    std::string base;
    for (size_t i = 0; i < spelling.size();) {
        unsigned char ch = static_cast<unsigned char>(spelling[i]);

        // multi-char operators first (extend as needed; keep stable!)
        if (i + 1 < spelling.size()) {
            const char a = spelling[i], b = spelling[i+1];
            const std::string two{a,b};
            if      (two == "==") { emitWord(base, "EQEQ"); i += 2; continue; }
            else if (two == "!=") { emitWord(base, "BANGEQ"); i += 2; continue; }
            else if (two == ":=") { emitWord(base, "COLON_EQ"); i += 2; continue; }
            else if (two == "::") { emitWord(base, "COLON_COLON"); i += 2; continue; }
            else if (two == "<=") { emitWord(base, "LTE"); i += 2; continue; }
            else if (two == ">=") { emitWord(base, "GTE"); i += 2; continue; }
            else if (two == "->") { emitWord(base, "MINUS_GT"); i += 2; continue; }
            else if (two == "/>") { emitWord(base, "SLASH_GT"); i += 2; continue; }
            else if (two == "/@") { emitWord(base, "SLASH_AT"); i += 2; continue; }
            else if (two == "&&") { emitWord(base, "ANDAND"); i += 2; continue; }
            else if (two == "||") { emitWord(base, "OROR"); i += 2; continue; }
            else if (two == "+=") { emitWord(base, "PLUS_EQ"); i += 2; continue; }
            else if (two == "-=") { emitWord(base, "MINUS_EQ"); i += 2; continue; }
            else if (two == "*=") { emitWord(base, "STAR_EQ"); i += 2; continue; }
            else if (two == "/=") { emitWord(base, "SLASH_EQ"); i += 2; continue; }
        }
        if (i + 2 < spelling.size()) {
            const std::string three{spelling[i], spelling[i+1], spelling[i+2]};
            if (three == "-->") { emitWord(base, "MINUS_MINUS_GT"); i += 3; continue; }
        }

        if (std::isalnum(ch)) {
            size_t j = i;
            while (j < spelling.size() && std::isalnum(static_cast<unsigned char>(spelling[j]))) ++j;
            std::string w = spelling.substr(i, j - i);
            for (auto& c : w) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            emitWord(base, w);
            i = j;
            continue;
        }

        switch (ch) {
            case '+': emitWord(base, "PLUS"); break;
            case '-': emitWord(base, "MINUS"); break;
            case '*': emitWord(base, "STAR"); break;
            case '/': emitWord(base, "SLASH"); break;
            case ':': emitWord(base, "COLON"); break;
            case ';': emitWord(base, "SEMI"); break;
            case ',': emitWord(base, "COMMA"); break;
            case '.': emitWord(base, "DOT"); break;
            case '=': emitWord(base, "ASSIGN"); break;
            case '(': emitWord(base, "LPAREN"); break;
            case ')': emitWord(base, "RPAREN"); break;
            case '[': emitWord(base, "LBRACK"); break;
            case ']': emitWord(base, "RBRACK"); break;
            case '{': emitWord(base, "LBRACE"); break;
            case '}': emitWord(base, "RBRACE"); break;
            case '<': emitWord(base, "LT"); break;
            case '>': emitWord(base, "GT"); break;
            case '!': emitWord(base, "BANG"); break;
            case '#': emitWord(base, "HASH"); break;
            case '$': emitWord(base, "DOLLAR"); break;
            case '%': emitWord(base, "PERCENT"); break;
            case '^': emitWord(base, "CARET"); break;
            case '&': emitWord(base, "AMP"); break;
            case '|': emitWord(base, "BAR"); break;
            case '?': emitWord(base, "QMARK"); break;
            case '~': emitWord(base, "TILDE"); break;
            case '\\': emitWord(base, "BSLASH"); break;
            case '\'': emitWord(base, "SQUOTE"); break;
            case '"': emitWord(base, "DQUOTE"); break;
            case '`': emitWord(base, "BQUOTE"); break;
            // "ATSIGN", not "AT": a language may legitimately spell a keyword
            // `at` (BUCHAR's `for ... at ...`), and both would otherwise
            // canonicalize to TK_AT. Keep in sync with emit_lexer_spec.cpp.
            case '@': emitWord(base, "ATSIGN"); break;
            case '_': emitWord(base, "UNDERSCORE"); break;
            default:  emitWord(base, "U" + std::to_string(static_cast<int>(ch))); break;
        }
        ++i;
    }

    if (base.empty()) base = "TOKEN";
    return base;
}

bool TerminalCatalog::isKeywordLike(std::string_view s) {
    if (s.empty()) return false;
    const unsigned char first = static_cast<unsigned char>(s.front());
    if (!(std::isalpha(first) || first == '_')) return false;
    for (unsigned char ch : s) {
        if (!(std::isalnum(ch) || ch == '_')) return false;
    }
    return true;
}

// ---- Core API -----------------------------------------------------------------

std::pair<bucle::lex::TokenId, bool>
TerminalCatalog::note(const std::string& spelling,
                      const std::string& occur_ctx,
                      int forcedId)
{
    // Existing spelling → return existing id; optionally append occur_ctx.
    if (auto it = bySpelling_.find(spelling); it != bySpelling_.end()) {
        auto& rec = ordered_[it->second];
        push_unique(rec.occur_contexts, occur_ctx);
        // Do NOT overwrite the id on duplicates.
        return { rec.id, false };
    }

    // New spelling → assign id (honor forcedId only on first-seen).
    bucle::lex::TokenId assigned =
        (forcedId >= 0) ? static_cast<bucle::lex::TokenId>(forcedId) : nextId_;

    // Detect collision if forcedId is already used for a different spelling.
    if (forcedId >= 0) {
        if (auto j = byId_.find(assigned); j != byId_.end()) {
            const auto& existing = ordered_[j->second];
            if (existing.spelling != spelling) {
                throw std::runtime_error(
                    "TerminalCatalog: forcedId collision for spelling '" + spelling +
                    "' vs existing '" + existing.spelling + "' (id=" + std::to_string(assigned) + ")");
            }
        }
    } else {
        // Bump nextId_ only when we auto-assign.
        ++nextId_;
    }

    TerminalRecord rec;
    rec.spelling      = spelling;
    rec.canonicalName = prefix_ + canonicalBaseFromSpelling(spelling);
    rec.id            = assigned;
    push_unique(rec.occur_contexts, occur_ctx);

    const size_t idx = ordered_.size();
    ordered_.push_back(std::move(rec));
    bySpelling_[spelling] = idx;
    byId_[assigned]       = idx;

    return { assigned, true };
}

const TerminalRecord* TerminalCatalog::findBySpelling(std::string_view s) const {
    if (auto it = bySpelling_.find(std::string(s)); it != bySpelling_.end())
        return &ordered_[it->second];
    return nullptr;
}

const TerminalRecord* TerminalCatalog::findById(bucle::lex::TokenId id) const {
    if (auto it = byId_.find(id); it != byId_.end())
        return &ordered_[it->second];
    return nullptr;
}

std::string TerminalCatalog::tokenName(bucle::lex::TokenId id) const {
    if (auto rec = findById(id)) return rec->canonicalName;
    // Fallback: prefix + numeric id (shouldn’t usually happen)
    return prefix_ + std::to_string(id);
}

void TerminalCatalog::exportTo(bucle::lex::LexerSpec& spec, bool clearExisting) const {
    if (clearExisting) {
        spec.terminals.clear();
    }

    // Longest-first to minimize prefix shadowing if your engine isn't strictly "max munch".
    std::vector<const TerminalRecord*> sorted;
    sorted.reserve(ordered_.size());
    for (auto& r : ordered_) sorted.push_back(&r);

    std::stable_sort(sorted.begin(), sorted.end(),
        [](const TerminalRecord* a, const TerminalRecord* b){
            return a->spelling.size() > b->spelling.size();
        });

    for (const TerminalRecord* r : sorted) {
        bucle::lex::TerminalDef def;
        def.spelling       = r->spelling;
        def.name           = r->canonicalName;             // e.g., "TOK_PLUS"
        def.id             = r->id;                        // **authoritative**
        def.caseSensitive  = true;                         // sensible default; change if you implement per-token flags
        def.isKeyword      = isKeywordLike(r->spelling);   // alnum/_ ⇒ treat as keyword by default
        spec.terminals.push_back(std::move(def));
    }
}
