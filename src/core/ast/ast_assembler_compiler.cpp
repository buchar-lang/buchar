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

// Remove C++-style // line comments while preserving quoted strings.
// Ends comment on either '\n' or '\r' (Windows CRLF safe).
static void strip_cpp_line_comments(std::string& s) {
    std::string out;
    out.reserve(s.size());

    bool in_comment = false;
    bool in_string  = false;
    char quote      = 0;    // either '\'' or '"'
    bool escape     = false;

    for (std::size_t i = 0; i < s.size(); ++i) {
        char c = s[i];

        if (in_comment) {
            // End comment on newline (handle both \n and \r)
            if (c == '\n' || c == '\r') {
                in_comment = false;
                out.push_back(c);
            }
            // else: skip commented characters
            continue;
        }

        if (in_string) {
            out.push_back(c);
            if (escape) { escape = false; continue; }
            if (c == '\\') { escape = true; continue; }
            if (c == quote) { in_string = false; quote = 0; }
            continue;
        }

        // Not in string, not in comment: detect start of // comment
        if (c == '"' || c == '\'') { in_string = true; quote = c; out.push_back(c); continue; }
        if (c == '/' && i + 1 < s.size() && s[i + 1] == '/') { in_comment = true; ++i; continue; }

        out.push_back(c);
    }
    s.swap(out);
}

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
// Public: compileScript
// -----------------------------------------------------------------------------
bool compileScript(const std::string& script,
                    Program& out,
                    const CompileOptions& opt,
                    CompileError* err)
{
    out.clear();

    std::string pre = script;
    // Strip C++ // comments if enabled (recommended to default to true).
    if (opt.allowCppComments) { strip_cpp_line_comments(pre); }
    if (opt.allowHashComments) {
        // NOTE: If you keep hash-comments, consider implementing a robust scanner
        // similar to strip_cpp_line_comments that also respects quotes.
        // For now, leave existing behavior as-is or replace with a proper implementation.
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

        /*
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
        */

        // ------------------- CREATE <Reg> <NodeType> -------------------------
        if (opU == "CREATE") {
            // args: "<Reg> <NodeType>"
            auto p = args.find_first_of(" \t\r\n");
            if (p == std::string::npos) {
                set_err(err, pre, pos, "Bad CREATE syntax. Expected: CREATE <Reg> <NodeType>");
                return false;
            }
            std::string r  = args.substr(0, p);
            std::string ty = args.substr(p + 1);
            trim(ty);
            if (ty.empty()) {
                set_err(err, pre, pos, "Bad CREATE syntax. Missing NodeType.");
                return false;
            }
            // NodeType must be a single token (no spaces)
            if (ty.find_first_of(" \t\r\n") != std::string::npos) {
                set_err(err, pre, pos, "Bad CREATE syntax. NodeType must be a single token.");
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

        /*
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
        */

        // -------------------- SETA/SETB/SETC  Field Value --------------------
        if (starts_with(opU, "SET") && opU.size() == 4) {
            // "SETA" / "SETB" / "SETC"
            char rc = opU[3];
            if (rc != 'A' && rc != 'B' && rc != 'C') {
                set_err(err, pre, pos, "Bad SET op; expected SETA/SETB/SETC");
                return false;
            }
            auto p = args.find_first_of(" \t\r\n");
            if (p == std::string::npos) {
                set_err(err, pre, pos, "Bad SET syntax. Expected: SETx <Field> <Value>");
                return false;
            }
            std::string field  = args.substr(0, p);
            std::string rawVal = args.substr(p + 1);
            trim(rawVal);
            if (field.empty() || rawVal.empty()) {
                set_err(err, pre, pos, "Bad SET syntax. Expected: SETx <Field> <Value>");
                return false;
            }
            I.op    = Op::Set;
            I.dst   = parse_reg_letter(rc, err);
            I.field = field;
            I.value = make_value_from_token(rawVal);
            out.push_back(std::move(I));
            continue;
        }        

        /*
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
        */

        // ------------- SETNODEA/SETNODEB/SETNODEC  Field R? ------------------
        if (starts_with(opU, "SETNODE") && opU.size() == 8) {
            char rc = opU[7];
            if (rc != 'A' && rc != 'B' && rc != 'C') {
                set_err(err, pre, pos, "Bad SETNODE op; expected SETNODEA/SETNODEB/SETNODEC");
                return false;
            }
            auto p = args.find_first_of(" \t\r\n");
            if (p == std::string::npos) {
                set_err(err, pre, pos, "Bad SETNODE syntax. Expected: SETNODEx Field R?");
                return false;
            }
            std::string field  = args.substr(0, p);
            std::string srcReg = args.substr(p + 1);
            trim(srcReg);
            if (field.empty() || srcReg.empty()) {
                set_err(err, pre, pos, "Bad SETNODE syntax. Expected: SETNODEx Field R?");
                return false;
            }
            // srcReg must be a single token
            if (srcReg.find_first_of(" \t\r\n") != std::string::npos) {
                set_err(err, pre, pos, "Bad SETNODE syntax. Expected exactly two arguments: Field and R?.");
                return false;
            }
            Reg sr{};
            if (!parse_full_reg(upper(srcReg), sr)) {
                set_err(err, pre, pos, "Bad SETNODE source register '" + srcReg + "'");
                return false;
            }
            I.op    = Op::SetNode;
            I.dst   = parse_reg_letter(rc, err);
            I.src   = sr;
            I.field = field;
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

        // ---------------- DUP --------------------------
        if (opU == "DUP") {
            I.op = Op::Dup;
            out.push_back(std::move(I));
            continue;
        }

        // ---------------- SWAP --------------------------
        if (opU == "SWAP") {
            I.op = Op::Swap;
            out.push_back(std::move(I));
            continue;
        }

        // ---------------- OVER --------------------------
        if (opU == "OVER") {
            I.op = Op::Over;
            out.push_back(std::move(I));
            continue;
        }

        // ---------------- LOG <Message> --------------------------
        if (opU == "LOG") {
            std::string message = args;
            trim(message);
            if (message.empty()) {
                set_err(err, pre, pos, "LOG requires a message argument.");
                return false;
            }
            I.op = Op::Log;
            I.value.kind = ValueKind::Literal;
            I.value.text = strip_quotes(message);
            out.push_back(std::move(I));
            continue;
        }

        // ---------------- LOGINDENT [UP|DOWN|RESET|<level>] --------------------------
        if (opU == "LOGINDENT") {
            std::string s = args; trim(s);
            if (s.empty()) {
                set_err(err, pre, pos, "LOGINDENT expects UP, DOWN, RESET, or <level>.");
                return false;
            }
            // split first token and rest
            std::string tok, rest;
            auto p = s.find_first_of(" \t\r\n");
            if (p == std::string::npos) { tok = s; }
            else { tok = s.substr(0, p); rest = s.substr(p + 1); trim(rest); }

            std::string tokU = upper(tok);

            if (tokU == "UP") {
                if (!rest.empty()) { set_err(err, pre, pos, "Unexpected tokens after LOGINDENT UP."); return false; }
                I.op = Op::LogIndentUp;
                out.push_back(std::move(I));
                continue;
            }
            if (tokU == "DOWN") {
                if (!rest.empty()) { set_err(err, pre, pos, "Unexpected tokens after LOGINDENT DOWN."); return false; }
                I.op = Op::LogIndentDown;
                out.push_back(std::move(I));
                continue;
            }
            if (tokU == "RESET") {
                if (!rest.empty()) { set_err(err, pre, pos, "Unexpected tokens after LOGINDENT RESET."); return false; }
                I.op = Op::LogIndentSet;
                I.ivalue = 0;
                out.push_back(std::move(I));
                continue;
            }

            // numeric level: LOGINDENT <level>
            bool allDigits = !tok.empty();
            for (char ch : tok) {
                if (!std::isdigit(static_cast<unsigned char>(ch))) { allDigits = false; break; }
            }
            if (allDigits) {
                if (!rest.empty()) { set_err(err, pre, pos, "Unexpected tokens after LOGINDENT <level>."); return false; }
                int level = 0;
                for (char ch : tok) level = level * 10 + (ch - '0');
                I.op = Op::LogIndentSet;
                I.ivalue = level; // non-negative
                out.push_back(std::move(I));
                continue;
            }

            set_err(err, pre, pos, "LOGINDENT expects UP, DOWN, RESET, or <level> (e.g., LOGINDENT 2).");
            return false;
        }

        // ---------------- LOGSTACK --------------------------
        if (opU == "LOGSTACK") {
            std::string rest = args; trim(rest);
            if (!rest.empty()) {
                set_err(err, pre, pos, "LOGSTACK takes no arguments.");
                return false;
            }
            I.op = Op::LogStack;
            out.push_back(std::move(I));
            continue;
        }        

        // ---------------- LOGREG [RA] [RB] [RC] --------------------------
        if (opU == "LOGREG") {
            std::string s = args; trim(s);
            if (s.empty()) {
                set_err(err, pre, pos, "LOGREG requires at least one register (RA/RB/RC).");
                return false;
            }
            int mask = 0, count = 0;
            while (!s.empty()) {
                auto p = s.find_first_of(" \t\r\n");
                std::string tok  = (p == std::string::npos) ? s : s.substr(0, p);
                std::string rest = (p == std::string::npos) ? std::string() : s.substr(p + 1);
                trim(rest);
                s.swap(rest);

                Reg rr{};
                if (!parse_full_reg(upper(tok), rr)) {
                    set_err(err, pre, pos, "LOGREG: bad register '" + tok + "'.");
                    return false;
                }
                switch (rr) {
                    case Reg::RA: mask |= 1; break;
                    case Reg::RB: mask |= 2; break;
                    case Reg::RC: mask |= 4; break;
                }
                if (++count > 3) {
                    set_err(err, pre, pos, "LOGREG: too many arguments (at most RA RB RC).");
                    return false;
                }
            }
            I.op = Op::LogReg;
            I.ivalue = mask;   // RA=1, RB=2, RC=4 (canonical order at execution)
            out.push_back(std::move(I));
            continue;
        }        

        // ---------------- LOGREGALL --------------------------
        if (opU == "LOGREGALL") {
            std::string rest = args; trim(rest);
            if (!rest.empty()) {
                set_err(err, pre, pos, "LOGREGALL takes no arguments.");
                return false;
            }
            I.op = Op::LogRegAll;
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
