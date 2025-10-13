// =============================================
// File: src\core\cppgen\emit_lexer_spec.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/cppgen/emit_lexer_spec.hpp>
#include <unordered_map>
#include <unordered_set>
#include <fstream>
#include <sstream>
#include <cctype>

using namespace buchar;

// ---------- helpers

namespace {

// Turn an absolute or project-relative file path into a public include like
//   ".../include/buchar/langs/buchar/parser/GeneratedParser.hpp"
// → "buchar/langs/buchar/parser/GeneratedParser.hpp"
static std::string to_public_include_path(std::string p)
{
    // 1) Normalize separators to forward slashes so we can search reliably.
    for (char& c : p) if (c == '\\') c = '/';

    // 2) Find the "/include/" anchor.
    const std::string needle = "/include/";
    const auto pos = p.find(needle);

    if (pos != std::string::npos) {
        return p.substr(pos + needle.size()); // suffix after "/include/"
    }

    // 3) Fallback: return just the basename if no "/include/" segment was found.
    //    (This still works if you also add the directory containing the header
    //     to target_include_directories in CMake.)
    const auto lastSlash = p.find_last_of('/');
    if (lastSlash != std::string::npos && lastSlash + 1 < p.size()) {
        return p.substr(lastSlash + 1);
    }
    return p; // as-is (already looks like a simple name)
}

// Given a display name like "TOK_MINUS" or "MINUS" and the desired enum prefix
// (e.g., "TK_"), build the ID symbol to use in code (e.g., "TK_MINUS").
// If display already begins with the target prefix, we return it unchanged.
// If display is empty, caller should fallback to numeric.
static std::string make_id_symbol(const std::string& displayName,
                                  const std::string& enumPrefix)
{
    if (displayName.empty()) return {};

    // If already starts with the desired prefix, use as-is.
    if (!enumPrefix.empty() &&
        displayName.rfind(enumPrefix, 0) == 0)
    {
        return displayName;
    }

    // Try to strip an existing prefix up to the first underscore (TOK_, T_, etc.)
    std::string base = displayName;
    const auto us = displayName.find('_');
    if (us != std::string::npos && us + 1 < displayName.size()) {
        base = displayName.substr(us + 1);
    }

    std::ostringstream oss;
    oss << enumPrefix << base;
    return oss.str();
}

} // anonymous namespace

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

// Simple tests for identifier-ish strings and known built-in token names
static bool is_identish(const std::string& s) {
    if (s.empty()) return false;
    auto isA = [](unsigned char c){ return std::isalpha(c) || c == '_'; };
    auto isW = [](unsigned char c){ return std::isalnum(c) || c == '_'; };
    if (!isA((unsigned char)s[0])) return false;
    for (unsigned char c : s) if (!isW(c)) return false;
    return true;
}

static bool is_builtin_token(const std::string& s) {
    // Extend if you expose more built-ins from lexer_kernel.hpp
    return s == "TK_STRING" || s == "TK_BLOCKTEXT" ||
           s == "TK_IDENTIFIER" || s == "TK_NUMBER" ||
           s == "TK_EOF" || s == "TK_INVALID";
}

static bool has_scope_qual(const std::string& s) {
    return s.find("::") != std::string::npos;
}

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
    // Apply manifest-controlled spec flags (not derivable from grammar)
    spec.identifiersCaseSensitive = opt.identifiersCaseSensitive;
    spec.skipCommentsToWhitespace = opt.spec_skipCommentsToWhitespace;
    spec.handleDirectives         = opt.spec_handleDirectives;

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

    // 4) Prepare enum items for header:
    //    - terminals: TK_* = numeric-id
    //    - PLUS: any delimiter IDs that are identifier-ish, add enum aliases
    //            (e.g. TK_STRING = ::buchar::lex::TK_STRING)
    std::vector<std::pair<std::string, std::string>> enumItems; // {name, valueExpr}
    std::unordered_map<std::string, size_t> enumIndex; // for de-dupe
    for (size_t i = 0; i < spec.terminals.size(); ++i) {
        const auto& t = spec.terminals[i];
        const auto  sym = canon_enum_symbol(t.spelling, opt.enum_prefix);
        if (!sym.empty() && enumIndex.find(sym) == enumIndex.end()) {
            enumIndex.emplace(sym, enumItems.size());
            enumItems.emplace_back(sym, std::to_string(static_cast<int>(t.id)));
        }
    }
    // Add delimiter enum aliases (if manifest gave identifier names)
    for (const auto& d : opt.spec_delimiters) {
        if (d.id_expr.empty()) continue;
        if (!is_identish(d.id_expr)) continue;         // skip numeric/expr
        if (has_scope_qual(d.id_expr)) continue;       // already qualified
        if (enumIndex.find(d.id_expr) != enumIndex.end()) continue; // already present
        std::string valueExpr = is_builtin_token(d.id_expr)
                              ? std::string("::buchar::lex::") + d.id_expr
                              : d.id_expr; // assume user provided another enum in scope
        enumIndex.emplace(d.id_expr, enumItems.size());
        enumItems.emplace_back(d.id_expr, valueExpr);
    }

    // 5) emit header (if requested)
    if (!out_hpp.empty()) {
        std::ofstream h(out_hpp, std::ios::binary);
        if (!h) { if (err) *err = "Cannot open header for write: " + out_hpp; return false; }

        h << "// =============================================\n"
            "// File: " << out_hpp << "\n"
            "// AUTO-GENERATED. DO NOT EDIT.\n"
            "// Generated by buchar gen lexer.\n"
            "// =============================================\n"
            "// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory\n"
            "// Buchar's Universal Computational Hammer for Analysis and Research\n\n";

        h << "#ifndef " << opt.header_guard << "\n";
        h << "#define " << opt.header_guard << "\n\n";
        h << "#include <buchar/lexer/lexer_kernel.hpp>\n";
        h << "#include <buchar/lexer/lexer_config.hpp>\n\n";
        h << "namespace " << opt.ns << " {\n\n";

        // enum with explicit values (stable diffs)
        h << "  enum : ::buchar::lex::TokenId {\n";
        for (size_t i = 0; i < enumItems.size(); ++i) {
            h << "    " << enumItems[i].first << " = " << enumItems[i].second;
            h << (i + 1 < enumItems.size() ? ",\n" : "\n");
        }
        h << "  };\n\n";

        h << "  ::buchar::lex::LexerSpec " << opt.func_name << "();\n\n";
        h << "} // namespace " << opt.ns << "\n\n";
        h << "#endif // " << opt.header_guard << "\n";
    }

    // 6) emit source
    std::ofstream c(out_cpp, std::ios::binary);
    if (!c) { if (err) *err = "Cannot open source for write: " + out_cpp; return false; }

    c << "// =============================================\n"
        "// File: " << out_cpp << "\n"
        "// AUTO-GENERATED. DO NOT EDIT.\n"
        "// Generated by buchar gen lexer.\n"
        "// =============================================\n"
        "// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory\n"
        "// Buchar's Universal Computational Hammer for Analysis and Research\n\n";

    if (opt.emit_banner) {
        c << "// Auto-generated by buchar gen lexer\n";
        c << "// Namespace: " << opt.ns << "\n";
        c << "// Factory : " << opt.func_name << "\n\n";
    }

    if (!out_hpp.empty()) {
        // Prefer local header when provided
        //c << "#include " << cpp_string_literal(out_hpp) << "\n";
        c << "#include <buchar/lexer/lexer_config.hpp>\n";
        c << "#include <" << to_public_include_path(out_hpp) << ">\n";
    } else {
        c << "#include <buchar/lexer/lexer_config.hpp>\n";
    }
    c << "#include <vector>\n\n";

    c << "namespace " << opt.ns << " {\n";
    c << "::buchar::lex::LexerSpec " << opt.func_name << "() {\n";
    c << indent(2) << "::buchar::lex::LexerSpec spec{};\n";
    c << indent(2) << "spec.identifiersCaseSensitive = " << (opt.identifiersCaseSensitive ? "true" : "false") << ";\n";
    c << indent(2) << "spec.skipCommentsToWhitespace = " << (opt.spec_skipCommentsToWhitespace ? "true" : "false") << ";\n";
    c << indent(2) << "spec.handleDirectives = " << (opt.spec_handleDirectives ? "true" : "false") << ";\n";

    // Include paths (from manifest)
    for (const auto& p : opt.spec_includePaths) {
        c << indent(2) << "spec.includePaths.push_back(" << cpp_string_literal(p) << ");\n";
    }

    for (const auto& t : spec.terminals) {
        // Prefer a symbolic ID (from tokens.hpp) like TK_MINUS instead of numeric.
        std::string idExpr;
        {
            // t.name is a human name; often like "TOK_MINUS". Convert to "TK_MINUS".
            idExpr = make_id_symbol(t.name, opt.enum_prefix);
        }
        // Fallback to numeric if we failed to build a symbol (should be rare).
        if (idExpr.empty()) {
            std::ostringstream oss; oss << t.id;
            idExpr = oss.str();
        }

        c << "\t{\n\t\t::buchar::lex::TerminalDef d; d.id=" << idExpr << "; "
          << "d.name=\"" << t.name << "\"; "
          << "d.spelling=" << cpp_string_literal(t.spelling) << ";\n"
          << "\t\td.caseSensitive=" << (t.caseSensitive ? "true" : "false") << "; "
          << "d.isKeyword=" << (t.isKeyword ? "true" : "false") << "; "
          << "spec.terminals.push_back(d);\n\t}\n";
    }

    // Delimiters (from manifest)
    for (const auto& d : opt.spec_delimiters) {
        std::string idExpr = d.id_expr.empty() ? "0" : d.id_expr; // emit verbatim by default
        if (!d.id_expr.empty() && !has_scope_qual(d.id_expr) && is_builtin_token(d.id_expr)) {
            // Qualify built-ins so they compile even if not added to our enum
            idExpr = std::string("::buchar::lex::") + d.id_expr;
        }
        c << "\t{\n\t\t::buchar::lex::DelimiterDef d; "
          << "d.id=" << idExpr << "; "
          << "d.name=" << cpp_string_literal(d.name) << "; "
          << "d.open=" << cpp_string_literal(d.open) << "; "
          << "d.close=" << cpp_string_literal(d.close) << ";\n"
          << "\t\td.isComment=" << (d.isComment ? "true" : "false") << "; "
          << "d.allowNesting=" << (d.allowNesting ? "true" : "false") << "; "
          << "d.includeDelims=" << (d.includeDelims ? "true" : "false") << "; "
          << "d.allowEscapes=" << (d.allowEscapes ? "true" : "false") << "; "
          << "spec.delimiters.push_back(d);\n\t}\n";
    }

    c << indent(2) << "return spec;\n";
    c << "}\n";
    c << "} // namespace " << opt.ns << "\n";

    return true;
}
