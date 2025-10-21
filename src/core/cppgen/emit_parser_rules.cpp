// =============================================
// File: src/core/cppgen/emit_parser_rules.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/cppgen/emit_parser_rules.hpp>

#include <buchar/ast/ast_assembler_ir.hpp>
#include <buchar/ast/ast_assembler_exec.hpp>

#include <filesystem>
#include <fstream>
#include <sstream>
#include <unordered_map>
#include <unordered_set>
#include <cctype>
#include <iostream>

namespace fs = std::filesystem;

namespace {

static std::string sanitize_ident(const std::string& s) {
    std::string out; out.reserve(s.size()+8);
    auto isId = [](char ch){ return std::isalnum((unsigned char)ch) || ch=='_'; };
    for (char ch : s) out.push_back(isId(ch) ? ch : '_');
    if (out.empty() || std::isdigit((unsigned char)out[0])) out.insert(out.begin(), '_');
    return out;
}

static std::string ns_open(const std::string& ns) {
    std::ostringstream oss;
    std::vector<std::string> parts;
    for (size_t i=0;i<ns.size();) {
        size_t j = ns.find("::", i);
        if (j == std::string::npos) { parts.push_back(ns.substr(i)); break; }
        parts.push_back(ns.substr(i, j-i)); i = j + 2;
    }
    if (parts.empty()) parts.push_back(ns);
    for (auto& p : parts) if (!p.empty()) oss << "namespace " << p << " { ";
    return oss.str();
}

static std::string ns_close(const std::string& ns) {
    size_t n=1;
    for (size_t pos=0;;) {
        pos = ns.find("::", pos);
        if (pos == std::string::npos) break;
        ++n; pos += 2;
    }
    std::ostringstream oss;
    for (size_t i=0;i<n;i++) oss << "} ";
    return oss.str();
}

// Escape a string for a C++ string literal
static std::string cxx_escape(std::string_view s) {
    std::string out; out.reserve(s.size()+8);
    for (char ch : s) {
        switch (ch) {
            case '\\': out += "\\\\"; break;
            case '\"': out += "\\\""; break;
            case '\n': out += "\\n";  break;
            case '\r': out += "\\r";  break;
            case '\t': out += "\\t";  break;
            default:
                if ((unsigned char)ch < 0x20) {
                    char buf[5];
                    std::snprintf(buf, sizeof(buf), "\\x%02X", (unsigned char)ch);
                    out += buf;
                } else {
                    out.push_back(ch);
                }
        }
    }
    return out;
}

static void ensure_dir_or_throw(const fs::path& p) {
    std::error_code ec;
    fs::create_directories(p, ec);
    if (ec) throw std::runtime_error("Failed to create directory: " + p.string() + " (" + ec.message() + ")");
}

static std::string banner(const std::string& title) {
    std::ostringstream oss;
    oss << "// === " << title << " ===\n";
    return oss.str();
}

// Emit a compact C++ initializer for assembler::Value
static void emit_value(std::ostream& os, const buchar::ast::assembler::Value& v) {
    using namespace buchar::ast::assembler;
    os << "{ ";
    os << "::buchar::ast::assembler::ValueKind::";
    switch (v.kind) {
        case ValueKind::Literal:           os << "Literal"; break;
        case ValueKind::PlaceholderDollar: os << "PlaceholderDollar"; break;
        case ValueKind::PlaceholderHash:   os << "PlaceholderHash"; break;
    }
    os << ", ";
    os << "\"" << v.text << "\", ";
    os << (v.adopt ? "true" : "false");
    os << " }";
}

// Return true iff the instruction should be present in the generated C++.
static inline bool should_emit(const ::buchar::ast::assembler::Instr& I) {
    using ::buchar::ast::assembler::Op;
    switch (I.op) {
        case Op::Log:
        case Op::LogIndentUp:
        case Op::LogIndentDown:
        case Op::LogIndentSet:
        case Op::LogStack:
        case Op::LogReg:
        case Op::LogRegAll:
            return false; // filtered out
        default:
            return true;  // keep
    }
}

// Map Op to the enumerator suffix used in code (without the "Op::" prefix).
static inline const char* op_name(::buchar::ast::assembler::Op op) {
    using ::buchar::ast::assembler::Op;
    switch (op) {
        case Op::Create:    return "Create";
        case Op::Push:      return "Push";
        case Op::Pop:       return "Pop";
        case Op::Set:       return "Set";
        case Op::SetNode:   return "SetNode";
        case Op::PushToken: return "PushToken";
        case Op::PopToken:  return "PopToken";
        case Op::Dup:       return "Dup";
        case Op::Swap:      return "Swap";
        case Op::Over:      return "Over";
        // Logging ops are filtered by should_emit(). If one sneaks through,
        // return nullptr to trip the assert in emit_instr().
        case Op::Log:
        case Op::LogIndentUp:
        case Op::LogIndentDown:
        case Op::LogIndentSet:
        case Op::LogStack:
        case Op::LogReg:
        case Op::LogRegAll:
            return nullptr;
    }
    return nullptr;
}

static inline const char* reg_name(::buchar::ast::assembler::Reg r) {
    using ::buchar::ast::assembler::Reg;
    switch (r) {
        case Reg::RA: return "RA";
        case Reg::RB: return "RB";
        case Reg::RC: return "RC";
    }
    return "RA";
}

// Emit a properly escaped C++ string literal (including the surrounding quotes).
static void emit_string_literal(std::ostream& os, const std::string& s) {
    os << '"';
    for (unsigned char c : s) {
        switch (c) {
            case '\\': os << "\\\\"; break;
            case '\"': os << "\\\""; break;
            case '\n': os << "\\n";  break;
            case '\r': os << "\\r";  break;
            case '\t': os << "\\t";  break;
            default:
                if (c < 0x20) {
                    // Control character -> hex escape
                    char buf[5];
                    std::snprintf(buf, sizeof(buf), "\\x%02X", c);
                    os << buf;
                } else {
                    os << c;
                }
        }
    }
    os << '"';
}

/*
// Emit a C++ initializer for assembler::Instr
static void emit_instr(std::ostream& os, const buchar::ast::assembler::Instr& I) {
    using namespace buchar::ast::assembler;
    auto opName = [](Op op)->const char* {
        switch (op) {
            case Op::Create:            return "Create";
            case Op::Push:              return "Push";
            case Op::Pop:               return "Pop";
            case Op::Set:               return "Set";
            case Op::SetNode:           return "SetNode";
            case Op::PushToken:         return "PushToken";
            case Op::PopToken:          return "PopToken";
            case Op::Dup:               return "Dup";
            case Op::Swap:              return "Swap";      
            case Op::Over:              return "Over";
            case Op::Log:               return "NoInstr";
            case Op::LogStack:          return "NoInstr";
            case Op::LogReg:            return "NoInstr";   
            case Op::LogRegAll:         return "NoInstr";
            case Op::LogIndentUp:       return "NoInstr";
            case Op::LogIndentDown:     return "NoInstr";
        }
        return "NoInstr";
    };
    auto regName = [](Reg r)->const char* {
        switch (r) {
            case Reg::RA: return "RA";
            case Reg::RB: return "RB";
            case Reg::RC: return "RC";
        }
        return "RA";
    };

    auto opNameIs = opName(I.op);
    if (std::string(opNameIs) != "NoInstr") {
        os << "{\n";
        os << "\t::buchar::ast::assembler::Op::" << opNameIs << ",\n";
        os << "\t::buchar::ast::assembler::Reg::" << regName(I.dst) << ",\n";
        os << "\t::buchar::ast::assembler::Reg::" << regName(I.src) << ",\n";
        os << "\t\"" << I.nodeType << "\",\n";
        os << "\t\"" << I.field    << "\",\n\t";
        emit_value(os, I.value);
        os << "\n}";
    }
}
*/

// Emit a C++ initializer for ::buchar::ast::assembler::Instr
static void emit_instr(std::ostream& os, const ::buchar::ast::assembler::Instr& I) {
    using ::buchar::ast::assembler::Op;
    using ::buchar::ast::assembler::Reg;

    const char* opname = op_name(I.op);
    // We rely on should_emit(...) to keep logging ops out.
    // If opname is null here, someone called emit_instr on a filtered op.
    if (!opname) {
        // Defensive: in case a logging op slipped through, just skip emitting.
        return;
    }

    os << "{\n";
    os << "  ::buchar::ast::assembler::Op::"  << opname                 << ",\n";
    os << "  ::buchar::ast::assembler::Reg::" << reg_name(I.dst)        << ",\n";
    os << "  ::buchar::ast::assembler::Reg::" << reg_name(I.src)        << ",\n  ";

    // nodeType
    emit_string_literal(os, I.nodeType); os << ",\n  ";

    // field
    emit_string_literal(os, I.field);    os << ",\n  ";

    // value (delegated to your existing helper)
    emit_value(os, I.value);             os << "\n";
    os << "}";
}

// Turn an absolute or project-relative file path into a public include like
//   ".../include/buchar/langs/buchar/parser/GeneratedParser.hpp"
// → "buchar/langs/buchar/parser/GeneratedParser.hpp"
static std::string to_public_include_path(std::string p)
{
    for (char& c : p) if (c == '\\') c = '/';
    const std::string needle = "/include/";
    const auto pos = p.find(needle);
    if (pos != std::string::npos) return p.substr(pos + needle.size());
    const auto lastSlash = p.find_last_of('/');
    if (lastSlash != std::string::npos && lastSlash + 1 < p.size()) return p.substr(lastSlash + 1);
    return p;
}

} // anonymous namespace

namespace buchar::cppgen::parsergen {

using buchar::cppgen::parserir::IRProgram;
using buchar::cppgen::parserir::IRRule;
using buchar::cppgen::parserir::IRNode;

static void emit_common_header(const ParserRuleGenOptions& opt) {
    fs::path dst = fs::path(opt.out_dir) / opt.common_header_name;
    const std::string cls = opt.cls.empty() ? "GeneratedParser" : opt.cls;
    
    ensure_dir_or_throw(dst.parent_path());
    std::ofstream out(dst, std::ios::binary);

    if (!out) throw std::runtime_error("Cannot open for write: " + dst.string());

    const std::string guard = [&]{
        std::string g = cls;
        for (auto& c : g) c = (char)std::toupper((unsigned char)c);
        return "BUCHAR_GENERATED_" + g + "_COMMON_HPP";
    }();

    out << "// =============================================\n"
        "// File: " << dst << "\n"
        "// AUTO-GENERATED. DO NOT EDIT.\n"
        "// Generated by buchar gen parser (scaffold)\n"
        "// =============================================\n"
        "// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory\n"
        "// Buchar's Universal Computational Hammer for Analysis and Research\n\n";

    out << "#ifndef " << guard << "\n#define " << guard << "\n\n";

    if (opt.emit_banner) out << banner("COMMON HEADER");
    out << "// Shared helpers for rule TUs.\n\n";   

    out << "#include <" << to_public_include_path(opt.header_name) << ">\n";
    out << "#include <buchar/ast/ast_assembler_ir.hpp>\n";
    out << "#include <buchar/ast/ast_assembler_exec.hpp>\n\n";
    out << "#endif // " << guard << "\n";
    out.close();
}

// Emit one translation unit containing rule functions for a list of IRRule*
static void emit_rules_tu(const std::vector<const IRRule*>& rules,
                          const IRProgram& /*prog*/,
                          const ParserRuleGenOptions& opt,
                          const fs::path& tuPath,
                          const std::unordered_map<std::string,int>& calleeIndex)
{
    ensure_dir_or_throw(tuPath.parent_path());
    std::ofstream out(tuPath, std::ios::binary);
    if (!out) throw std::runtime_error("Cannot open for write: " + tuPath.string());

    out << "// AUTO-GENERATED rule TU. DO NOT EDIT.\n";
    if (opt.emit_banner) {
        out << banner("RULE TU: " + tuPath.filename().string());
    }

    // Include common header. If TU is inside a subdir (rules_subdir), include from parent.
    const bool tuInRoot = (tuPath.parent_path() == fs::path(opt.out_dir));
    if (tuInRoot) out << "#include \"" << opt.common_header_name << "\"\n";
    else          out << "#include \"../" << opt.common_header_name << "\"\n";

    out << "#include <buchar/lexer/lexer_kernel.hpp>\n";
    out << "#include <vector>\n";
    out << "#include <optional>\n\n";

    out << ns_open(opt.ns) << "\n\n";

    // For each rule in this TU, emit node tables + function
    for (const IRRule* rr : rules) {
        if (!rr || !rr->rule) continue;
        const std::string rn  = rr->rule->ruleName;
        const std::string srn = sanitize_ident(rn);

        // Emit per-node code arrays (if any)
        std::vector<int> segLen(rr->nodes.size(), 0); // emitted (filtered) lengths

        for (std::size_t i = 0; i < rr->nodes.size(); ++i) {
            const IRNode& n = rr->nodes[i];
            if (n.codeIR.empty()) { segLen[i] = 0; continue; }

            // Count after filtering
            int emitted = 0;
            for (const auto& instr : n.codeIR) {
                if (should_emit(instr)) ++emitted;
            }
            segLen[i] = emitted;

            // If nothing left after filtering, do NOT emit an array
            if (emitted == 0) continue;

            out << "static const ::buchar::ast::assembler::Instr "
                << "g_code_" << srn << "_" << i << "[] = {\n";

            bool first = true;
            for (const auto& instr : n.codeIR) {
                if (!should_emit(instr)) continue;
                if (!first) out << ",\n";
                emit_instr(out, instr);
                first = false;
            }
            out << "\n};\n";
        }

        // Compact node table
        out << "struct _Node_" << srn << " {\n "
            "\tuint8_t kind; /*0=Eps,1=Term,2=Nonterm*/ \n"
            "\tint termId; \n\tint next; \n\tint alt; \n"
            "\tconst ::buchar::ast::assembler::Instr* code; \n\tint codeLen; \n"
            "\tint calleeTag; /*-1 if none*/ \n\tconst char* expected; \n"
            "};\n";

        out << "static const _Node_" << srn << " g_nodes_" << srn << "[] = {\n";
        for (std::size_t i = 0; i < rr->nodes.size(); ++i) {
            const IRNode& n = rr->nodes[i];
            int kind = (n.kind == IRNode::Kind::Epsilon) ? 0 :
                    (n.kind == IRNode::Kind::Terminal) ? 1 : 2;

            // code pointer & length (only if emitted > 0)
            std::string codePtr = "nullptr";
            std::string codeLen = "0";
            if (segLen[i] > 0) {
                std::ostringstream nm; nm << "g_code_" << srn << "_" << i;
                const std::string arr = nm.str();
                codePtr = arr;
                codeLen = "(int)(sizeof(" + arr + ")/sizeof(" + arr + "[0]))";
            }

            int calleeTag = -1;
            if (n.kind == IRNode::Kind::Nonterminal && n.nonterm) {
                auto it = calleeIndex.find(n.nonterm->ruleName);
                if (it != calleeIndex.end()) calleeTag = it->second;
            }

            std::string expected;
            if (n.kind == IRNode::Kind::Terminal) {
                if (n.src && !n.src->terminalLexeme.empty()) {
                    expected.reserve(n.src->terminalLexeme.size() + 3);
                    expected.push_back('\'');
                    expected += cxx_escape(n.src->terminalLexeme);
                    expected.push_back('\'');
                }
            }

            out << "  { "
                << kind << ", "
                << (int)n.terminalId << ", "
                << n.next << ", "
                << n.alt  << ", "
                << codePtr << ", "
                << codeLen << ", "
                << calleeTag << ", "
                << ((kind==1 && !expected.empty()) ? ("\"" + expected + "\"") : "nullptr")
                << " },\n";
        }
        out << "};\n\n";

        // Emit the function body
        out << "int " << opt.cls << "::parse_" << srn << "() {\n"
            "  int s = " << rr->entry << ";\n"
            "  if (s < 0) return 1; // empty rule\n"
            "  RuleScope _rs(this, \"" << rn << "\");\n"
            "  for (;;) {\n"
            "    const auto& N = g_nodes_" << srn << "[s];\n"
            "    switch (N.kind) {\n"
            "      case 0: { // Epsilon\n"
            "        if (N.code && !this->executeProgram(N.code, N.codeLen)) return -1;\n"
            "        s = N.next; if (s < 0) return 1; continue;\n"
            "      }\n"
            "      case 1: { // Terminal\n"
            "        if (this->termMatches(N.termId)) {\n"
            "          if (N.code && !this->executeProgram(N.code, N.codeLen)) return -1;\n"
            "          this->consume();\n"
            "          s = N.next; if (s < 0) return 1; continue;\n"
            "        } else {\n"
            "          this->rememberMismatch(N.termId, N.expected, \"" << rn << "\");\n"
            "          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }\n"
            "        }\n"
            "      }\n"
            "      case 2: { // Nonterminal\n"
            "        int mr = 0;\n"
            "        switch (N.calleeTag) {\n";

        // Generate only the cases that actually appear in THIS rule
        std::unordered_set<int> seenCases;
        for (const auto& n : rr->nodes) {
            if (n.kind != IRNode::Kind::Nonterminal || !n.nonterm) continue;
            auto it = calleeIndex.find(n.nonterm->ruleName);
            if (it == calleeIndex.end()) continue;
            int tag = it->second;
            if (!seenCases.insert(tag).second) continue; // avoid dup case
            out << "          case " << tag << ": mr = this->parse_" << sanitize_ident(n.nonterm->ruleName) << "(); break;\n";
        }
        out << "          default: mr = 1; break;\n"
               "        }\n"
               "        if (mr == 1) {\n"
               "          if (N.code && !this->executeProgram(N.code, N.codeLen)) return -1;\n"
               "          s = N.next; if (s < 0) return 1; continue;\n"
               "        } else if (mr == 0) {\n"
               "          if (N.alt >= 0) { s = N.alt; continue; } else { return 0; }\n"
               "        } else {\n"
               "          return -1;\n"
               "        }\n"
               "      }\n"
               "    } // switch\n"
               "  } // for\n"
               "}\n\n";
    }

    out << ns_close(opt.ns) << "\n";
    out.close();
}

bool emit_parser_rules(const IRProgram& prog,
                       const ParserRuleGenOptions& opt,
                       std::string* err)
{
    try {
        // 0) Common header once
        emit_common_header(opt);

        // 1) Build a stable callee index over all rules by name (used by emit_rules_tu)
        std::unordered_map<std::string,int> calleeIndex;
        {
            int idx = 0;
            for (const auto& kv : prog.byName) {
                calleeIndex.emplace(kv.first, idx++);
            }
        }

        // Helper to generate a unique, clean stem name
        auto unique_stem = [](const std::string& base,
                              std::unordered_map<std::string,int>& used)->std::string {
            std::string stem = base.empty() ? std::string("rules") : sanitize_ident(base);
            int& n = used[stem];
            if (n++ == 0) return stem;
            std::ostringstream oss; oss << stem << "_" << n;
            return oss.str();
        };

        if (opt.split == ParserRuleGenOptions::SplitMode::SingleTU) {
            std::vector<const IRRule*> all;
            all.reserve(prog.rules.size());
            for (const auto& up : prog.rules) {
                const IRRule* r = up.get();
                if (!r || !r->rule) continue;
                if (buchar::cppgen::parserir::is_empty(*r)) continue;
                all.push_back(r);
            }
            if (all.empty()) return true; // nothing to emit
            fs::path tu = fs::path(opt.out_dir) / "parser_rules.cpp";
            emit_rules_tu(all, prog, opt, tu, calleeIndex);
            return true;
        }

        // Split = PerSource
        fs::path rulesDir = fs::path(opt.out_dir);
        if (!opt.rules_subdir.empty() && opt.rules_subdir != ".")
            rulesDir /= opt.rules_subdir;
        ensure_dir_or_throw(rulesDir);

        // Track which rule names we’ve already emitted, to avoid duplicates
        std::unordered_set<std::string> emittedRuleNames;

        // For pretty, unique file names
        std::unordered_map<std::string,int> usedFileStems;

        // 2) Primary pass: emit groups by source file (skip empty/unknown)
        for (const auto& kv : prog.bySourceFile) {
            const std::string& sourcePath = kv.first;
            const auto& vec = kv.second; // std::vector<IRRule*>
            if (vec.empty()) continue;
            if (sourcePath.empty()) continue; // don't create "unknown.cpp"

            std::vector<const IRRule*> group;
            group.reserve(vec.size());
            for (auto* p : vec) {
                if (!p || !p->rule) continue;
                if (buchar::cppgen::parserir::is_empty(*p)) continue;
                const std::string& rn = p->rule->ruleName;
                if (emittedRuleNames.insert(rn).second) {
                    group.push_back(p);
                }
            }
            if (group.empty()) continue;

            fs::path p(sourcePath);
            std::string stem = p.stem().string();
            if (stem.empty()) stem = group.front()->rule ? group.front()->rule->ruleName : "rules";
            stem = unique_stem(stem, usedFileStems);

            fs::path tu = rulesDir / (stem + ".cpp");
            std::cout << (tu.empty() ? "" : ("    " + stem + ".cpp")) << "\n";
            emit_rules_tu(group, prog, opt, tu, calleeIndex);
        }

        // 3) Fallback pass: any rules not emitted yet → one TU per rule
        for (const auto& up : prog.rules) {
            const IRRule* rr = up.get();
            if (!rr || !rr->rule) continue;
            if (buchar::cppgen::parserir::is_empty(*rr)) continue;
            const std::string& rn = rr->rule->ruleName;
            if (!emittedRuleNames.insert(rn).second) continue; // already emitted

            std::string stem = unique_stem(rn, usedFileStems);
            fs::path tu = rulesDir / (stem + ".cpp");
            std::vector<const IRRule*> single { rr };
            emit_rules_tu(single, prog, opt, tu, calleeIndex);
        }

        return true;
    } catch (const std::exception& e) {
        if (err) *err = e.what();
        return false;
    }
}

} // namespace buchar::cppgen::parsergen
