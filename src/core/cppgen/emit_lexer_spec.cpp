// =============================================
// File: src\core\cppgen\emit_lexer_spec.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/cppgen/emit_lexer_spec.hpp>
#include <fstream>
#include <unordered_map>
#include <unordered_set>
#include <sstream>
#include <cctype>

using namespace buchar;

// ---------- helpers

static std::string cpp_string_literal(const std::string& s) {
    std::string out; out.reserve(s.size()+8);
    out.push_back('"');
    for (unsigned char ch : s) {
        switch (ch) {
            case '\\': out += "\\\\"; break;
            case '\"': out += "\\\""; break;
            case '\n': out += "\\n";  break;
            case '\r': out += "\\r";  break;
            case '\t': out += "\\t";  break;
            default:
                if (ch < 0x20) {
                    char buf[8];
                    std::snprintf(buf, sizeof(buf), "\\x%02X", ch);
                    out += buf;
                } else {
                    out.push_back(static_cast<char>(ch));
                }
        }
    }
    out.push_back('"');
    return out;
}

// Canonical enum symbol for a spelling with a given prefix.
// This MUST match the policy used in terminal_catalog.cpp to avoid surprises.
static std::string canon_enum_symbol(const std::string& spelling, const std::string& prefix) {
    // Build the "base" just like defaultCanonicalTokenName (but without "tok_" and in ALLCAPS form)
    auto emitWord = [](std::string& acc, const std::string& w) {
        if (!acc.empty()) acc += "_";
        acc += w;
    };

    std::string base;
    for (size_t i = 0; i < spelling.size();) {
        unsigned char ch = static_cast<unsigned char>(spelling[i]);

        if (i + 1 < spelling.size()) {
            const std::string two{spelling[i], spelling[i+1]};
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
    return prefix + base;
}

static std::string indent(int n){ return std::string(n, ' '); }

// ---------- main API

bool cppgen::lexspec::emit_lexer_spec_cpp(const syntax::TerminalCatalog& cat,
                                          const GenOptions& opt,
                                          const std::string& out_cpp,
                                          const std::string& out_hpp,
                                          std::string* err)
{
    // 0) basic validation
    std::vector<lex::ValidationIssue> basicIssues;
    bool basicOk = lex::validate_catalog_basic(cat, basicIssues);

    // 1) build spec to lock IDs (also gives us deterministic order)
    auto spec = lex::build_lexer_spec_from_catalog(
        cat, opt.ids_base, opt.identifiersCaseSensitive
    );

    // 2) enum-name collision validation with the chosen prefix
    bool enumOk = true;
    std::unordered_map<std::string, size_t> enumOwner;
    std::vector<lex::ValidationIssue> enumIssues;

    for (size_t i = 0; i < spec.terminals.size(); ++i) {
        const auto& t = spec.terminals[i];
        std::string sym = canon_enum_symbol(t.spelling, opt.enum_prefix);
        auto it = enumOwner.find(sym);
        if (it == enumOwner.end()) {
            enumOwner.emplace(sym, i);
        } else {
            enumOk = false;
            std::ostringstream oss;
            oss << "Enum name collision for '" << sym
                << "' between spellings '" << spec.terminals[it->second].spelling
                << "' (id " << static_cast<int>(spec.terminals[it->second].id) << ") and '"
                << t.spelling << "' (id " << static_cast<int>(t.id) << "). "
                << "Consider changing the spelling, naming policy, or --enum-prefix.";
            enumIssues.push_back({lex::ValidationIssue::Kind::Error, oss.str()});
        }
    }

    // 3) aggregate/report
    auto dumpIssues = [&](const std::vector<lex::ValidationIssue>& issues, std::ostringstream& oss){
        for (const auto& v : issues) {
            oss << (v.kind == lex::ValidationIssue::Kind::Error ? "error: " : "warning: ")
                << v.message << "\n";
        }
    };

    if (!basicOk || !enumOk ||
        (opt.fail_on_warnings && !basicIssues.empty())) {
        std::ostringstream oss;
        dumpIssues(basicIssues, oss);
        dumpIssues(enumIssues, oss);
        if (err) *err = oss.str();
        return false;
    }

    // 4) emit header (if requested)
    if (!out_hpp.empty()) {
        std::ofstream h(out_hpp, std::ios::binary);
        if (!h) { if (err) *err = "Cannot open header for write: " + out_hpp; return false; }

        h << "#ifndef " << opt.header_guard << "\n";
        h << "#define " << opt.header_guard << "\n\n";
        h << "#include <buchar/lexer/lexer_config.hpp>\n\n";
        h << "namespace " << opt.ns << " {\n\n";

        // enum with explicit values (stable diffs)
        h << "  enum : buchar::lex::TokenId {\n";
        for (size_t i = 0; i < spec.terminals.size(); ++i) {
            const auto& t = spec.terminals[i];
            const auto  sym = canon_enum_symbol(t.spelling, opt.enum_prefix);
            h << "    " << sym << " = " << static_cast<int>(t.id);
            h << (i + 1 < spec.terminals.size() ? ",\n" : "\n");
        }
        h << "  };\n\n";

        h << "  buchar::lex::LexerSpec " << opt.func_name << "();\n\n";
        h << "} // namespace " << opt.ns << "\n\n";
        h << "#endif // " << opt.header_guard << "\n";
    }

    // 5) emit source
    std::ofstream c(out_cpp, std::ios::binary);
    if (!c) { if (err) *err = "Cannot open source for write: " + out_cpp; return false; }

    if (opt.emit_banner) {
        c << "// Auto-generated by buchar gen lexer\n";
        c << "// Namespace: " << opt.ns << "\n";
        c << "// Factory : " << opt.func_name << "\n\n";
    }

    if (!out_hpp.empty()) {
        // Prefer local header when provided
        c << "#include " << cpp_string_literal(out_hpp) << "\n";
    } else {
        c << "#include <buchar/lexer/lexer_config.hpp>\n";
    }
    c << "#include <vector>\n\n";

    c << "namespace " << opt.ns << " {\n";
    c << "buchar::lex::LexerSpec " << opt.func_name << "() {\n";
    c << indent(2) << "buchar::lex::LexerSpec spec{};\n";
    c << indent(2) << "spec.identifiersCaseSensitive = " << (opt.identifiersCaseSensitive ? "true" : "false") << ";\n";
    c << indent(2) << "spec.skipCommentsToWhitespace = true;\n";
    c << indent(2) << "spec.handleDirectives = false;\n";

    for (const auto& t : spec.terminals) {
        c << indent(2) << "{ buchar::lex::TerminalDef d; "
          << "d.id=" << static_cast<int>(t.id) << "; "
          << "d.name=" << cpp_string_literal(t.name) << "; "
          << "d.spelling=" << cpp_string_literal(t.spelling) << "; "
          << "d.caseSensitive=" << (t.caseSensitive ? "true" : "false") << "; "
          << "d.isKeyword=" << (t.isKeyword ? "true" : "false") << "; "
          << "spec.terminals.push_back(d); }\n";
    }

    c << indent(2) << "return spec;\n";
    c << "}\n";
    c << "} // namespace " << opt.ns << "\n";

    return true;
}
