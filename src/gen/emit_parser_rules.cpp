// =============================================
// File: src\core\cppgen\emit_parser_rules.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/emit_parser_rules.hpp>

#include "embedded_templates.hpp"
#include <bucle/gen/gen_common.hpp>
#include <bucle/gen/tpl_render.hpp>
#include <bucle/util/fs_utils.hpp>

#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>
#include <bucle/compiler/frontend/syntax/snippet_site.hpp>

#include <filesystem>
#include <sstream>
#include <unordered_map>
#include <unordered_set>
#include <cctype>
#include <iostream>

namespace fs = std::filesystem;

namespace {

static void ensure_dir_or_throw(const fs::path& p) {
    std::error_code ec;
    fs::create_directories(p, ec);
    if (ec) throw std::runtime_error("Failed to create directory: " + p.string() + " (" + ec.message() + ")");
}

// Generated text is built in memory and written only when its bytes change, so
// an unchanged rule TU keeps its timestamp and is not recompiled
// (DG-INSTALL-8-B).
static void write_or_throw(const fs::path& p, const std::string& content) {
    std::string err;
    if (!::bucle::cli::fsutil::write_file_if_changed(p, content, &err))
        throw std::runtime_error(err);
}

static std::string banner(const std::string& title) {
    std::ostringstream oss;
    oss << "// === " << title << " ===\n";
    return oss.str();
}

// Emit a compact C++ initializer for assembler::Value
static void emit_value(std::ostream& os, const bucle::ast::assembler::Value& v) {
    using namespace bucle::ast::assembler;
    os << "{ ";
    os << "::bucle::ast::assembler::ValueKind::";
    switch (v.kind) {
        case ValueKind::Literal:           os << "Literal"; break;
        case ValueKind::PlaceholderDollar: os << "PlaceholderDollar"; break;
        case ValueKind::PlaceholderHash:   os << "PlaceholderHash"; break;
        case ValueKind::PlaceholderAt:     os << "PlaceholderAt"; break;
        case ValueKind::PlaceholderAmp:    os << "PlaceholderAmp"; break;
    }
    os << ", ";
    os << "\"" << v.text << "\", ";
    os << (v.adopt ? "true" : "false");
    os << " }";
}

// Return true iff the instruction should be present in the generated C++.
static inline bool should_emit(const ::bucle::ast::assembler::Instr& I) {
    using ::bucle::ast::assembler::Op;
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
static inline const char* op_name(::bucle::ast::assembler::Op op) {
    using ::bucle::ast::assembler::Op;
    switch (op) {
        case Op::Create:    return "Create";
        case Op::Push:      return "Push";
        case Op::Pop:       return "Pop";
        case Op::Set:       return "Set";
        case Op::SetNode:   return "SetNode";
        case Op::PushToken: return "PushToken";
        case Op::PopToken:  return "PopToken";
        case Op::EndToken:  return "EndToken";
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

static inline const char* reg_name(::bucle::ast::assembler::Reg r) {
    using ::bucle::ast::assembler::Reg;
    switch (r) {
        case Reg::RA: return "RA";
        case Reg::RB: return "RB";
        case Reg::RC: return "RC";
        case Reg::RD: return "RD";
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

// Emit a C++ initializer for ::bucle::ast::assembler::Instr
static void emit_instr(std::ostream& os, const ::bucle::ast::assembler::Instr& I) {
    using ::bucle::ast::assembler::Op;
    using ::bucle::ast::assembler::Reg;

    const char* opname = op_name(I.op);
    // We rely on should_emit(...) to keep logging ops out.
    // If opname is null here, someone called emit_instr on a filtered op.
    if (!opname) {
        // Defensive: in case a logging op slipped through, just skip emitting.
        return;
    }

    os << "{\n";
    os << "  ::bucle::ast::assembler::Op::"  << opname                 << ",\n";
    os << "  ::bucle::ast::assembler::Reg::" << reg_name(I.dst)        << ",\n";
    os << "  ::bucle::ast::assembler::Reg::" << reg_name(I.src)        << ",\n  ";

    // nodeType
    emit_string_literal(os, I.nodeType); os << ",\n  ";

    // field
    emit_string_literal(os, I.field);    os << ",\n  ";

    // value (delegated to your existing helper)
    emit_value(os, I.value);             os << "\n";
    os << "}";
}

} // anonymous namespace

namespace bucle::cppgen::parsergen {

using bucle::cppgen::parserir::IRProgram;
using bucle::cppgen::parserir::IRRule;
using bucle::cppgen::parserir::IRNode;

static void emit_common_header(const ParserRuleGenOptions& opt) {
    fs::path dst = fs::path(opt.out_dir) / opt.common_header_name;
    const std::string cls = opt.cls.empty() ? "GeneratedParser" : opt.cls;
    
    ensure_dir_or_throw(dst.parent_path());
    std::ostringstream out;

    const std::string guard = [&]{
        std::string g = cls;
        for (auto& c : g) c = (char)std::toupper((unsigned char)c);
        return "BUCLE_GENERATED_" + g + "_COMMON_HPP";
    }();

    out << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_FILE_BANNER_GENERATED,
            {{"FILE_PATH", dst.string()}, {"ACRONYM", opt.acronym}});

    out << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_OPEN, {{"GUARD", guard}});

    if (opt.emit_banner) out << banner("COMMON HEADER");
    out << "// Shared helpers for rule TUs.\n\n";   

    out << "#include <" << ::bucle::gen::to_public_include_path(opt.header_name) << ">\n";
    out << "#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp>\n";
    out << "#include <bucle/compiler/frontend/ast/ast_assembler_exec.hpp>\n\n";
    out << ::bucle::gen::tpl_render(::bucle::gen::tpl::COMMON_GUARD_CLOSE, {{"GUARD", guard}});
    write_or_throw(dst, out.str());
}

// Emit one translation unit containing rule functions for a list of IRRule*
static void emit_rules_tu(const std::vector<const IRRule*>& rules,
                          const IRProgram& /*prog*/,
                          const ParserRuleGenOptions& opt,
                          const fs::path& tuPath,
                          const std::unordered_map<std::string,int>& calleeIndex)
{
    ensure_dir_or_throw(tuPath.parent_path());
    std::ostringstream out;

    out << "// =============================================\n"
            "// File (RULE TU): " <<  tuPath.filename().string() << "\n"
            "// AUTO-GENERATED by BUCLE (scaffold). DO NOT EDIT.\n"
            "// =============================================\n"
            "// This file is part of the Buchar and Bucle Project.\n"
            "// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry\n"
            "// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception\n"
            "// " << opt.acronym << "\n\n";

    // Include common header. If TU is inside a subdir (rules_subdir), include from parent.
    const bool tuInRoot = (tuPath.parent_path() == fs::path(opt.out_dir));
    if (tuInRoot) out << "#include \"" << opt.common_header_name << "\"\n";
    else          out << "#include \"../" << opt.common_header_name << "\"\n";

    out << "#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>\n";
    out << "#include <vector>\n";
    out << "#include <optional>\n\n";

    out << ::bucle::gen::ns_open(opt.ns) << "\n\n";

    // For each rule in this TU, emit node tables + function
    for (const IRRule* rr : rules) {
        if (!rr || !rr->rule) continue;
        const std::string rn  = rr->rule->ruleName;
        const std::string srn = ::bucle::gen::sanitize_ident(rn);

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

            out << "static const ::bucle::ast::assembler::Instr "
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

        // CLI/BUCLE-LAB-4: the grammar site of every node that carries a snippet,
        // announced before the snippet runs exactly as the dynamic CodeParser
        // announces it - the same rule, file leaf and position.
        for (std::size_t i = 0; i < rr->nodes.size(); ++i) {
            const IRNode& n = rr->nodes[i];
            if (n.codeIR.empty()) continue;
            const std::string_view leaf = ::bucle::syntax::grammar_file_leaf(n.origin.fileName);
            out << "static const ::bucle::syntax::SnippetSite g_site_" << srn << "_" << i
                << " = { \"" << ::bucle::gen::cxx_escape(rn) << "\", \""
                << ::bucle::gen::cxx_escape(leaf) << "\", "
                << n.origin.line << "u, " << n.origin.column << "u };\n";
        }

        // SYNERR-3: per-recover-node sync-set arrays (terminal ids to stop at).
        for (std::size_t i = 0; i < rr->nodes.size(); ++i) {
            const IRNode& n = rr->nodes[i];
            if (n.kind != IRNode::Kind::Recover || n.recoverSet.empty()) continue;
            out << "static const int g_sync_" << srn << "_" << i << "[] = {";
            bool first = true;
            for (const auto id : n.recoverSet) {
                if (!first) out << ", ";
                out << (int)id;
                first = false;
            }
            out << "};\n";
        }

        // SYNERR-4: per-Predict-node dispatch arrays — flattened {token, target}
        // pairs (token ids are builtin-mapped so they compare against peek().id).
        // BUCLE/PARSER-2: a Fork node's plan uses the same arrays; its pairs are
        // in branch order, so the first branch a token begins wins.
        bool ruleHasBadPredict = false;
        for (std::size_t i = 0; i < rr->nodes.size(); ++i) {
            const IRNode& n = rr->nodes[i];
            if (n.kind != IRNode::Kind::Predict && n.kind != IRNode::Kind::Fork) continue;
            if (n.kind == IRNode::Kind::Predict && !n.predictLL1) { ruleHasBadPredict = true; continue; }
            bool anyPair = false;
            for (const auto& b : n.predictBranches) if (!b.first.empty()) { anyPair = true; break; }
            if (!anyPair) continue;
            out << "static const int g_pred_" << srn << "_" << i << "[] = {";
            bool first = true;
            for (const auto& b : n.predictBranches) {
                for (const auto tok : b.first) {
                    if (!first) out << ", ";
                    out << (int)tok << ", " << b.target;
                    first = false;
                }
            }
            out << "};\n";

            // SYNERR-8: per-pair "the token leads a name" flags, only where one is set.
            bool anyLead = false;
            for (const auto& b : n.predictBranches)
                for (const auto lead : b.leadsName) if (lead) anyLead = true;
            if (!anyLead) continue;
            out << "static const unsigned char g_predlead_" << srn << "_" << i << "[] = {";
            first = true;
            for (const auto& b : n.predictBranches) {
                for (const auto lead : b.leadsName) {
                    if (!first) out << ", ";
                    out << (lead ? 1 : 0);
                    first = false;
                }
            }
            out << "};\n";
        }

        // Compact node table
        out << "struct _Node_" << srn << " {\n"
            "\tuint8_t kind; /*0=Eps,1=Term,2=Nonterm,3=Cut,4=Recover,5=Predict,6=Fork*/\n"
            "\tint termId;\n\tint next;\n\tint alt;\n"
            "\tconst ::bucle::ast::assembler::Instr* code;\n\tint codeLen;\n"
            "\tint calleeTag; /*-1 if none*/\n\tconst char* expected;\n"
            "\tconst int* syncSet; /*SYNERR-3: recover stop set, null if none*/\n\tint syncLen;\n"
            "\tconst int* predPairs; /*SYNERR-4: {tok,target} pairs, null if none*/\n\tint predPairCount;\n"
            "\tint predEps; /*SYNERR-4: epsilon-branch target, -1 if none*/\n\tconst char* predMsg;\n"
            "\tint predMand; /*SYNERR-4b: 1 if `predict!` (mandatory fork)*/\n"
            "\tint leadsName; /*SYNERR-8: Terminal: the next element begins only with a name*/\n"
            "\tconst unsigned char* predLead; /*SYNERR-8: per predPairs entry, null if none*/\n"
            "\tconst ::bucle::syntax::SnippetSite* site; /*CLI/BUCLE-LAB-4: null when no snippet*/\n"
            "};\n";

        out << "static const _Node_" << srn << " g_nodes_" << srn << "[] = {\n";
        for (std::size_t i = 0; i < rr->nodes.size(); ++i) {
            const IRNode& n = rr->nodes[i];
            int kind = (n.kind == IRNode::Kind::Epsilon) ? 0 :
                    (n.kind == IRNode::Kind::Terminal) ? 1 :
                    (n.kind == IRNode::Kind::Nonterminal) ? 2 :
                    (n.kind == IRNode::Kind::Cut) ? 3 :
                    (n.kind == IRNode::Kind::Recover) ? 4 :
                    (n.kind == IRNode::Kind::Predict) ? 5 : 6; // 5=Predict (SYNERR-4), 6=Fork (BUCLE/PARSER-2)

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
                if (n.terminalId == ::bucle::lex::TK_NEWLINE) {
                    // The `nl` node's spelling is grammar syntax; describe it as
                    // the dynamic CodeParser and the predict messages do.
                    expected = "<newline>";
                } else if (n.src && !n.src->terminalLexeme.empty()) {
                    expected.reserve(n.src->terminalLexeme.size() + 3);
                    expected.push_back('\'');
                    expected += ::bucle::gen::cxx_escape(n.src->terminalLexeme);
                    expected.push_back('\'');
                }
            } else if (n.kind == IRNode::Kind::Nonterminal && n.nonterm) {
                // Record the called rule's name so the nonterminal failure path
                // can tell the user "expected <statement>" instead of nothing.
                expected = "<" + n.nonterm->ruleName + ">";
            }

            std::string syncPtr = "nullptr";
            std::string syncLen = "0";
            if (n.kind == IRNode::Kind::Recover && !n.recoverSet.empty()) {
                std::ostringstream nm; nm << "g_sync_" << srn << "_" << i;
                syncPtr = nm.str();
                syncLen = std::to_string((int)n.recoverSet.size());
            }

            // SYNERR-4: predictive-dispatch columns.
            std::string predPtr = "nullptr";
            std::string predCount = "0";
            std::string predEps = "-1";
            std::string predMsg = "nullptr";
            std::string predLead = "nullptr";
            if ((n.kind == IRNode::Kind::Predict && n.predictLL1) || n.kind == IRNode::Kind::Fork) {
                int pairCount = 0;
                for (const auto& b : n.predictBranches) pairCount += (int)b.first.size();
                if (pairCount > 0) {
                    std::ostringstream nm; nm << "g_pred_" << srn << "_" << i;
                    predPtr = nm.str();
                    predCount = std::to_string(pairCount);
                }
                predEps = std::to_string(n.predictEpsilonTarget);
                for (const auto& b : n.predictBranches) {
                    for (const auto lead : b.leadsName) {
                        if (!lead) continue;
                        std::ostringstream nm; nm << "g_predlead_" << srn << "_" << i;
                        predLead = nm.str();
                    }
                }
                predMsg = "\"" + ::bucle::gen::cxx_escape(n.predictExpectedOneOf) + "\"";
            }

            std::string sitePtr = "nullptr";
            if (!n.codeIR.empty()) {
                std::ostringstream nm; nm << "&g_site_" << srn << "_" << i;
                sitePtr = nm.str();
            }

            out << "  { "
                << kind << ", "
                << (int)n.terminalId << ", "
                << n.next << ", "
                << n.alt  << ", "
                << codePtr << ", "
                << codeLen << ", "
                << calleeTag << ", "
                << (!expected.empty() ? ("\"" + expected + "\"") : "nullptr") << ", "
                << syncPtr << ", "
                << syncLen << ", "
                << predPtr << ", "
                << predCount << ", "
                << predEps << ", "
                << predMsg << ", "
                << (n.kind == IRNode::Kind::Predict && n.predictMandatory ? 1 : 0) << ", "
                << (n.kind == IRNode::Kind::Terminal && n.leadsName ? 1 : 0) << ", "
                << predLead << ", "
                << sitePtr
                << " },\n";
        }
        out << "};\n\n";

        // SYNERR-4: a `predict` fork must be LL(1) (pairwise-disjoint FIRST sets,
        // ≤1 ε-branch). A non-LL(1) marked fork is a grammar authoring error: fail
        // the build loudly here rather than silently mis-dispatching. (The dynamic
        // CodeParser rejects the same fork at init, preserving parity.)
        if (ruleHasBadPredict) {
            out << "#error \"SYNERR-4: predict fork in rule '" << rn
                << "' is not LL(1) (FIRST sets overlap or >1 epsilon branch). "
                   "Left-factor the rule or remove the 'predict' marker.\"\n";
        }

        // Emit the function body
        out << "int " << opt.cls << "::parse_" << srn << "() {\n"
            "  // BUCLE/PARSER-2: the rule-depth limit the dynamic CodeParser shares.\n"
            "  if (this->depthAborted_) return -1;\n"
            "  if (this->ruleStack_.size() >= (std::size_t)::bucle::syntax::kRuleDepthLimit)\n"
            "    return this->ruleDepthExceeded(\"" << rn << "\");\n"
            "  int s = " << rr->entry << ";\n"
            "  if (s < 0) return 1; // empty rule\n"
            "  RuleScope _rs(this, \"" << rn << "\");\n"
            "  bool committed = false; // SYNERR-2: set by a 'cut' node in this rule\n"
            "  int predictEntry = -1; // SYNERR-4b: node a 'predict' committed to (suppress its sibling alt)\n"
            "  // SYNERR-3: panic-mode recovery handler installed by a 'recover(...)' node.\n"
            "  bool hasRecover = false; const int* recSet = nullptr; int recLen = 0;\n"
            "  int recResume = -1; std::size_t recDepth = 0;\n"
            "  for (;;) {\n"
            "    const auto& N = g_nodes_" << srn << "[s];\n"
            "    switch (N.kind) {\n"
            "      case 0: { // Epsilon\n"
            "        this->forgetKeywordWants(); // SYNERR-6\n"
            "        if (N.site && !this->runSnippet(*N.site, N.code, N.codeLen)) return -1;\n"
            "        s = N.next; if (s < 0) return 1; continue;\n"
            "      }\n"
            "      case 3: { // Cut (SYNERR-2): commit this rule; no input consumed.\n"
            "        committed = true;\n"
            "        if (N.site && !this->runSnippet(*N.site, N.code, N.codeLen)) return -1;\n"
            "        s = N.next; if (s < 0) return 1; continue;\n"
            "      }\n"
            "      case 4: { // Recover (SYNERR-3): install sync set + resume; no input consumed.\n"
            "        hasRecover = true; recSet = N.syncSet; recLen = N.syncLen; recResume = N.next;\n"
            "        recDepth = vm_.stackSize();\n"
            "        if (N.site && !this->runSnippet(*N.site, N.code, N.codeLen)) return -1;\n"
            "        s = N.next; if (s < 0) return 1; continue;\n"
            "      }\n"
            "      case 5: { // Predict (SYNERR-4): FIRST-set dispatch; no input consumed.\n"
            "        if (N.site && !this->runSnippet(*N.site, N.code, N.codeLen)) return -1;\n"
            "        const int la = (int)this->peek().id;\n"
            "        int tgt = -1; bool matched = false;\n"
            "        for (int k = 0; k < N.predPairCount; ++k) {\n"
            "          if (N.predPairs[2*k] == la) { tgt = N.predPairs[2*k+1]; matched = true; break; }\n"
            "        }\n"
            "        if (!matched && N.predEps >= 0) { // no token branch: take the ε branch\n"
            "          this->forgetKeywordWants(); // SYNERR-6\n"
            "          s = N.predEps; if (s < 0) return 1; continue;\n"
            "        }\n"
            "        if (!matched) { // localized 'expected one of {…}' at this token\n"
            "          for (int k = 0; k < N.predPairCount; ++k) this->noteKeywordAsName(N.predPairs[2*k], N.predLead && N.predLead[k]); // SYNERR-6\n"
            "          const bool hard = committed || N.predMand; // SYNERR-4b: mandatory fork hard-fails\n"
            "          this->recordExpectedOneOf(N.predMsg, \"" << rn << "\", hard);\n"
            "          return hard ? -1 : 0;\n"
            "        }\n"
            "        // SYNERR-4b commit-after-predict: commit to the chosen branch and\n"
            "        // suppress its sibling alt, so an internal failure localizes there\n"
            "        // instead of walking the remaining (non-matching) alternatives.\n"
            "        committed = true; predictEntry = tgt;\n"
            "        s = tgt; if (s < 0) return 1; continue;\n"
            "      }\n"
            "      case 6: { // Fork (BUCLE/PARSER-2): a choice decided by the next token; no input consumed, nothing committed.\n"
            "        const int la = (int)this->peek().id;\n"
            "        int tgt = -1;\n"
            "        for (int k = 0; k < N.predPairCount; ++k) {\n"
            "          if (N.predPairs[2*k] == la) { tgt = N.predPairs[2*k+1]; break; }\n"
            "        }\n"
            "        if (tgt < 0 && N.predEps >= 0) { this->forgetKeywordWants(); tgt = N.predEps; } // SYNERR-6\n"
            "        if (tgt >= 0) { s = tgt; continue; }\n"
            "        // No branch for this token and no default: fail as a terminal that does not match.\n"
            "        for (int k = 0; k < N.predPairCount; ++k) this->noteKeywordAsName(N.predPairs[2*k], N.predLead && N.predLead[k]); // SYNERR-6\n"
            "        this->recordExpectedOneOf(N.predMsg, \"" << rn << "\", false);\n"
            "        if (N.alt >= 0 && s != predictEntry) { s = N.alt; continue; }\n"
            "        if (committed) { this->recordExpectedOneOf(N.predMsg, \"" << rn << "\", true); return -1; }\n"
            "        return 0;\n"
            "      }\n"
            "      case 1: { // Terminal\n"
            "        if (this->termMatches(N.termId)) {\n"
            "          if (N.site && !this->runSnippet(*N.site, N.code, N.codeLen)) return -1;\n"
            "          this->consume();\n"
            "          s = N.next; if (s < 0) return 1; continue;\n"
            "        } else {\n"
            "          this->rememberMismatch(N.termId, N.expected, \"" << rn << "\", N.leadsName != 0);\n"
            "          if (N.alt >= 0 && s != predictEntry) { s = N.alt; continue; }\n"
            "          if (committed) { this->pinMismatch(N.termId, N.expected, \"" << rn << "\"); return -1; }\n"
            "          return 0;\n"
            "        }\n"
            "      }\n"
            "      case 2: { // Nonterminal\n"
            "        int mr = 0;\n"
            "        const auto seq0 = this->peek().seq; // SYNERR-6: input position before the call\n"
            "        switch (N.calleeTag) {\n";

        // Generate only the cases that actually appear in THIS rule
        std::unordered_set<int> seenCases;
        for (const auto& n : rr->nodes) {
            if (n.kind != IRNode::Kind::Nonterminal || !n.nonterm) continue;
            auto it = calleeIndex.find(n.nonterm->ruleName);
            if (it == calleeIndex.end()) continue;
            int tag = it->second;
            if (!seenCases.insert(tag).second) continue; // avoid dup case
            out << "          case " << tag << ": mr = this->parse_" << ::bucle::gen::sanitize_ident(n.nonterm->ruleName) << "(); break;\n";
        }
        out << "          default: mr = 1; break;\n"
               "        }\n"
               "        // SYNERR-6: the parser never rewinds, so a callee that consumed input\n"
               "        // before failing leaves no position a sibling alternative could start\n"
               "        // from. Fail here and keep the callee's error instead of trying one.\n"
               "        if (mr == 0 && s != predictEntry && this->peek().seq != seq0) {\n"
               "          if (committed) { this->pinMismatch(-1, N.expected, \"" << rn << "\"); return -1; }\n"
               "          mr = -1;\n"
               "        }\n"
               "        // SYNERR-4b: a predicted branch failed internally — keep its deep\n"
               "        // error (do not overwrite with \"expected <branch>\") and fail hard,\n"
               "        // through this rule's recover(...) handler as the dynamic\n"
               "        // CodeParser does (BUCLE/PARSER-2).\n"
               "        if (mr == 0 && s == predictEntry) mr = -1;\n"
               "        if (mr == 1) {\n"
               "          if (N.site && !this->runSnippet(*N.site, N.code, N.codeLen)) return -1;\n"
               "          s = N.next; if (s < 0) return 1; continue;\n"
               "        } else if (mr == 0) {\n"
               "          if (N.alt >= 0) { s = N.alt; continue; }\n"
               "          // No alternative — record rule-level mismatch so the error\n"
               "          // message says \"expected <statement>\" not just the last terminal.\n"
               "          if (committed) { this->pinMismatch(-1, N.expected, \"" << rn << "\"); return -1; }\n"
               "          this->rememberMismatch(-1, N.expected, \"" << rn << "\", false);\n"
               "          return 0;\n"
               "        } else {\n"
               "          // SYNERR-3: a committed (-1) item failed. If a recover(...) handler\n"
               "          // is active and the error budget is not exhausted, emit the pinned\n"
               "          // diagnostic, discard the partial AST, skip to a sync token, and\n"
               "          // resume parsing the next item instead of aborting.\n"
               "          if (hasRecover && !this->depthAborted_ && this->recoveryBudgetLeft()) {\n"
               "            this->emitPendingSyntaxError();\n"
               "            this->unwindAstTo(recDepth);\n"
               "            this->skipToSync(recSet, recLen);\n"
               "            s = recResume; if (s < 0) return 1; continue;\n"
               "          }\n"
               "          return -1;\n"
               "        }\n"
               "      }\n"
               "    } // switch\n"
               "  } // for\n"
               "}\n\n";
    }

    out << ::bucle::gen::ns_close(opt.ns) << "\n";
    write_or_throw(tuPath, out.str());
}

bool emit_parser_rules(const IRProgram& prog,
                       const ParserRuleGenOptions& opt,
                       ParserRuleEmitResult* result,
                       std::string* err)
{
    try {
        // 0) Common header once
        emit_common_header(opt);
        if (result) {
            result->outputs = {
                (fs::path(opt.out_dir) / opt.common_header_name).string()
            };
        }

        // 1) Build a stable callee index over all rules by name (used by emit_rules_tu).
        // prog.byName is a std::unordered_map: walking it directly would assign
        // case-tag integers in an order that depends on which toolchain built
        // bucle.exe (MSVC STL vs. libc++ — BUCLE/TOOLCHAIN), so sort by name first.
        std::unordered_map<std::string,int> calleeIndex;
        {
            int idx = 0;
            for (const auto& [name, rule] : ::bucle::gen::sorted_by_key(prog.byName)) {
                (void)rule;
                calleeIndex.emplace(name, idx++);
            }
        }

        // Helper to generate a unique, clean stem name
        auto unique_stem = [](const std::string& base,
                              std::unordered_map<std::string,int>& used)->std::string {
            std::string stem = base.empty() ? std::string("rules") : ::bucle::gen::sanitize_ident(base);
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
                if (bucle::cppgen::parserir::is_empty(*r)) continue;
                all.push_back(r);
            }
            if (all.empty()) return true; // nothing to emit
            fs::path tu = fs::path(opt.out_dir) / "parser_rules.cpp";
            emit_rules_tu(all, prog, opt, tu, calleeIndex);
            if (result) result->outputs.push_back(tu.string());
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
                if (bucle::cppgen::parserir::is_empty(*p)) continue;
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
            if (result) result->outputs.push_back(tu.string());
        }

        // 3) Fallback pass: any rules not emitted yet → one TU per rule
        for (const auto& up : prog.rules) {
            const IRRule* rr = up.get();
            if (!rr || !rr->rule) continue;
            if (bucle::cppgen::parserir::is_empty(*rr)) continue;
            const std::string& rn = rr->rule->ruleName;
            if (!emittedRuleNames.insert(rn).second) continue; // already emitted

            std::string stem = unique_stem(rn, usedFileStems);
            fs::path tu = rulesDir / (stem + ".cpp");
            std::vector<const IRRule*> single { rr };
            emit_rules_tu(single, prog, opt, tu, calleeIndex);
            if (result) result->outputs.push_back(tu.string());
        }

        return true;
    } catch (const std::exception& e) {
        if (err) *err = e.what();
        return false;
    }
}

} // namespace bucle::cppgen::parsergen
