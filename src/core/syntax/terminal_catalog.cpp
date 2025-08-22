#include <buchar/syntax/terminal_catalog.hpp>
#include <cctype>
#include <utility>

using namespace buchar::syntax;

TerminalCatalog::TerminalCatalog(std::string tokenNamePrefix)
  : prefix_(std::move(tokenNamePrefix)) {}

static inline bool isIdentChar(unsigned char ch) {
    return std::isalnum(ch) || ch == '_';
}

std::string TerminalCatalog::canonicalBaseFromSpelling(const std::string& spelling) {
    // Policy: alnum runs → uppercased words joined by '_'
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
            case '@': emitWord(base, "AT"); break;
            case '_': emitWord(base, "UNDERSCORE"); break;
            default:  emitWord(base, "U" + std::to_string(static_cast<int>(ch))); break;
        }
        ++i;
    }

    if (base.empty()) base = "TOKEN";
    return base; // You can change this to use your centralized token naming policy.
}

bool TerminalCatalog::note(const std::string& spelling,
                           const std::string& occur_ctx,
                           int forcedId)
{
    auto it = index_.find(spelling);
    if (it != index_.end()) {
        auto& rec = ordered_[it->second];
        if (!occur_ctx.empty()) rec.occur_contexts.push_back(occur_ctx);
        if (forcedId >= 0) rec.id = forcedId; // last-wins for explicit ID (validator will flag duplicates)
        return false;
    }

    TerminalRecord rec;
    rec.spelling      = spelling;
    rec.canonicalName = prefix_ + canonicalBaseFromSpelling(spelling);
    rec.id            = forcedId;
    if (!occur_ctx.empty()) rec.occur_contexts.push_back(occur_ctx);

    index_[spelling] = ordered_.size();
    ordered_.push_back(std::move(rec));
    return true;
}
