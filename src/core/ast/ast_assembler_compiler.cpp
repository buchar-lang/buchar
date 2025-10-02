// =============================================
// File: src/core/ast/ast_assembler_compiler.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/ast/ast_assembler_compiler.hpp>

#include <algorithm>
#include <cctype>
#include <stdexcept>
#include <string_view>

namespace buchar::ast::assembler {

namespace {

// --- tiny helpers -------------------------------------------------------------

static inline void ltrim(std::string& s) {
    s.erase(s.begin(), std::find_if(s.begin(), s.end(),
            [](unsigned char c){ return !std::isspace(c); }));
}
static inline void rtrim(std::string& s) {
    s.erase(std::find_if(s.rbegin(), s.rend(),
            [](unsigned char c){ return !std::isspace(c); }).base(), s.end());
}
static inline void trim(std::string& s) { ltrim(s); rtrim(s); }

static inline std::string upper(std::string s) {
    for (auto& c : s) c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
    return s;
}

static inline bool starts_with(std::string_view s, std::string_view p) {
    return s.size() >= p.size() && std::equal(p.begin(), p.end(), s.begin());
}

static inline bool is_quoted(const std::string& s) {
    return s.size() >= 2 &&
           ((s.front() == '"' && s.back() == '"') ||
            (s.front() == '\'' && s.back() == '\''));
}

static inline std::string strip_quotes(const std::string& s) {
    return is_quoted(s) ? s.substr(1, s.size() - 2) : s;
}

static inline Reg parse_reg_letter(char c, CompileError* err) {
    switch (c) {
        case 'A': return Reg::RA;
        case 'B': return Reg::RB;
        case 'C': return Reg::RC;
    }
    if (err) err->message = std::string("Bad register suffix '") + c + "'";
    return Reg::RA;
}

static inline bool parse_full_reg(const std::string& s, Reg& out) {
    if (s.size() == 2 && (s[0] == 'R' || s[0] == 'r')) {
        char c = static_cast<char>(std::toupper(static_cast<unsigned char>(s[1])));
        switch (c) {
            case 'A': out = Reg::RA; return true;
            case 'B': out = Reg::RB; return true;
            case 'C': out = Reg::RC; return true;
            default: return false;
        }
    }
    return false;
}

// Compute 1-based (line,col) for a byte offset in the script.
static inline std::pair<int,int> linecol_of(const std::string& s, std::size_t offset) {
    int line = 1, col = 1;
    for (std::size_t i = 0; i < offset && i < s.size(); ++i) {
        if (s[i] == '\n') { ++line; col = 1; }
        else ++col;
    }
    return {line, col};
}

// split by ';' while tracking instruction start offsets
static std::vector<std::pair<std::string,std::size_t>>
split_instructions(const std::string& script) {
    std::vector<std::pair<std::string,std::size_t>> out;
    std::size_t start = 0;
    for (std::size_t i = 0; i < script.size(); ++i) {
        if (script[i] == ';') {
            std::string part = script.substr(start, i - start);
            std::size_t pos  = start;
            start = i + 1;
            trim(part);
            if (!part.empty()) out.emplace_back(std::move(part), pos);
        }
    }
    // Tail without ';'
    if (start < script.size()) {
        std::string part = script.substr(start);
        std::size_t pos  = start;
        trim(part);
        if (!part.empty()) out.emplace_back(std::move(part), pos);
    }
    return out;
}

static inline void set_err(CompileError* err,
                           const std::string& script,
                           std::size_t pos,
                           std::string msg) {
    if (!err) return;
    auto [ln, col] = linecol_of(script, pos);
    err->line = ln; err->column = col; err->message = std::move(msg);
}

// parse "X, Y" into two trimmed parts; returns false on malformed
static bool split_comma_pair(const std::string& s, std::string& a, std::string& b) {
    auto comma = s.find(',');
    if (comma == std::string::npos) return false;
    a = s.substr(0, comma);
    b = s.substr(comma + 1);
    trim(a); trim(b);
    return !a.empty() && !b.empty();
}

static Value make_value_from_token(const std::string& tok) {
    if (tok == "#") {
        Value v; v.kind = ValueKind::PlaceholderHash; return v;
    }
    if (tok == "$") {
        Value v; v.kind = ValueKind::PlaceholderDollar; return v;
    }
    Value v; v.kind = ValueKind::Literal; v.text = strip_quotes(tok); return v;
}

} // namespace

// -----------------------------------------------------------------------------
// Public: compile_script
// -----------------------------------------------------------------------------
bool compile_script(const std::string& script,
                    Program& out,
                    CompileError* err,
                    const CompileOptions& opt)
{
    out.clear();

    // Optional: remove line comments (not to be confused with '#')
    std::string pre = script;
    if (opt.allowCppComments) {
        std::string filtered;
        filtered.reserve(pre.size());
        bool inLine = false;
        for (std::size_t i = 0; i < pre.size(); ++i) {
            if (!inLine && i + 1 < pre.size() && pre[i] == '/' && pre[i+1] == '/') {
                inLine = true; ++i; // skip second '/'
                continue;
            }
            if (inLine) {
                if (pre[i] == '\n') { inLine = false; filtered.push_back('\n'); }
                continue;
            }
            filtered.push_back(pre[i]);
        }
        pre.swap(filtered);
    }
    if (opt.allowHashComments) {
        std::string filtered;
        filtered.reserve(pre.size());
        bool atLineStart = true;
        for (char c : pre) {
            if (atLineStart && c == '#') {
                // skip until newline
                while (c != '\n' && &c != &pre.back()) { /* not available here */ break; }
            }
            filtered.push_back(c);
            atLineStart = (c == '\n');
        }
        pre.swap(filtered);
    }

    auto parts = split_instructions(pre);
    for (const auto& [instr, pos] : parts) {
        // op and args
        auto sp = instr.find(' ');
        std::string op = (sp == std::string::npos) ? instr : instr.substr(0, sp);
        std::string args = (sp == std::string::npos) ? std::string() : instr.substr(sp + 1);
        trim(op); trim(args);
        std::string opU = upper(op);

        Instr I{};

        // ------------------- CREATE <Reg>, <NodeType> -------------------------
        if (opU == "CREATE") {
            std::string r, ty;
            if (!split_comma_pair(args, r, ty)) {
                set_err(err, pre, pos, "Bad CREATE syntax. Expected: CREATE R?, NodeType");
                return false;
            }
            Reg dst{};
            if (!parse_full_reg(upper(r), dst)) {
                set_err(err, pre, pos, "Bad CREATE register '" + r + "'");
                return false;
            }
            I.op = Op::Create;
            I.dst = dst;
            I.nodeType = ty;
            out.push_back(std::move(I));
            continue;
        }

        // ---------------------- PUSH/POP R? -----------------------------------
        if (opU == "PUSH" || opU == "POP") {
            std::string r = args; trim(r);
            Reg rr{};
            if (!parse_full_reg(upper(r), rr)) {
                set_err(err, pre, pos, std::string("Bad ") + opU + " register '" + r + "'");
                return false;
            }
            I.op  = (opU == "PUSH") ? Op::Push : Op::Pop;
            I.dst = rr;
            out.push_back(std::move(I));
            continue;
        }

        // -------------------- SETA/SETB/SETC  field, value --------------------
        if (starts_with(opU, "SET") && opU.size() == 4) {
            // "SETA" / "SETB" / "SETC"
            char rc = opU[3];
            if (rc != 'A' && rc != 'B' && rc != 'C') {
                set_err(err, pre, pos, "Bad SET op; expected SETA/SETB/SETC");
                return false;
            }
            std::string field, rawVal;
            if (!split_comma_pair(args, field, rawVal)) {
                set_err(err, pre, pos, "Bad SET syntax. Expected: SETx Field, Value");
                return false;
            }
            I.op   = Op::Set;
            I.dst  = parse_reg_letter(rc, err);
            I.field= field;
            I.value= make_value_from_token(rawVal);
            out.push_back(std::move(I));
            continue;
        }

        // ------------- SETNODEA/SETNODEB/SETNODEC  field, R? ------------------
        if (starts_with(opU, "SETNODE") && opU.size() == 8) {
            char rc = opU[7];
            if (rc != 'A' && rc != 'B' && rc != 'C') {
                set_err(err, pre, pos, "Bad SETNODE op; expected SETNODEA/SETNODEB/SETNODEC");
                return false;
            }
            std::string field, srcReg;
            if (!split_comma_pair(args, field, srcReg)) {
                set_err(err, pre, pos, "Bad SETNODE syntax. Expected: SETNODEx Field, R?");
                return false;
            }
            Reg sr{};
            if (!parse_full_reg(upper(srcReg), sr)) {
                set_err(err, pre, pos, "Bad SETNODE source register '" + srcReg + "'");
                return false;
            }
            I.op   = Op::SetNode;
            I.dst  = parse_reg_letter(rc, err);
            I.src  = sr;
            I.field= field;
            out.push_back(std::move(I));
            continue;
        }

        // ----------------- PUSHTOKEN [ADOPT|COPY] -----------------------------
        if (opU == "PUSHTOKEN") {
            std::string mode = upper(args);
            bool adopt = true;
            if (!mode.empty()) {
                if (mode == "COPY") adopt = false;
                else if (mode == "ADOPT") adopt = true;
                else {
                    set_err(err, pre, pos, "Bad PUSHTOKEN mode. Expected ADOPT or COPY.");
                    return false;
                }
            }
            I.op = Op::PushToken;
            I.value.adopt = adopt;
            out.push_back(std::move(I));
            continue;
        }

        // ---------------- POPTOKENA/B/C [ADOPT|COPY] --------------------------
        if (starts_with(opU, "POPTOKEN") && opU.size() == 9) {
            char rc = opU[8];
            if (rc != 'A' && rc != 'B' && rc != 'C') {
                set_err(err, pre, pos, "Bad POPTOKEN op; expected POPTOKENA/POPTOKENB/POPTOKENC");
                return false;
            }
            std::string mode = upper(args);
            bool adopt = true;
            if (!mode.empty()) {
                if (mode == "COPY") adopt = false;
                else if (mode == "ADOPT") adopt = true;
                else {
                    set_err(err, pre, pos, "Bad POPTOKEN mode. Expected ADOPT or COPY.");
                    return false;
                }
            }
            I.op = Op::PopToken;
            I.dst = parse_reg_letter(rc, err);
            I.value.adopt = adopt;
            out.push_back(std::move(I));
            continue;
        }

        // ----------------------------- else: error ----------------------------
        set_err(err, pre, pos, "Unknown assembler opcode: '" + op + "'");
        return false;
    }

    return true;
}

} // namespace buchar::ast::assembler
