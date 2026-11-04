// =============================================
// File: src\core\cppgen\parser_ir_dump.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/parser_ir_dump.hpp>

#include <algorithm>
#include <iomanip>
#include <iostream>
#include <sstream>

namespace bucle::cppgen::parserir {

std::string one_line_snippet(std::string_view s, std::size_t maxLen) {
    std::string out;
    out.reserve(std::min<std::size_t>(s.size(), maxLen));
    for (char c : s) {
        if (c == '\r' || c == '\n') {
            if (!out.empty() && out.back() != ' ') out.push_back(' ');
            continue;
        }
        out.push_back(c);
        if (out.size() >= maxLen) break;
    }
    if (s.size() > maxLen) out.append("...");
    return out;
}

static std::string file_leaf(std::string_view path) {
#ifdef _WIN32
    const char sep1 = '\\', sep2 = '/';
#else
    const char sep1 = '/', sep2 = '/';
#endif
    auto pos = path.find_last_of(sep1);
    if (pos == std::string_view::npos) pos = path.find_last_of(sep2);
    return std::string(pos == std::string_view::npos ? path : path.substr(pos + 1));
}

void dump_rule(const IRRule& rule, std::ostream& out, const DumpOptions& opt) {
    if (is_empty(rule)) {
        out << "<" << (rule.rule ? rule.rule->ruleName : std::string("?"))
            << ">  // (empty)\n";
        return;
    }

    const std::string ruleName = rule.rule ? rule.rule->ruleName : std::string("?");
    const std::string srcFile  = rule.origin.fileName.empty() ? std::string("(unknown)")
                                                              : file_leaf(rule.origin.fileName);

    out << "<" << ruleName << ">  // from " << srcFile;
    if (rule.origin.line) out << ":" << rule.origin.line;
    out << "\n";

    // index width for pretty `[nX]`
    int maxIndex = static_cast<int>(rule.nodes.size() - 1);
    int w = 1;
    for (int m = maxIndex; m >= 10; m /= 10) ++w;

    for (int i = 0; i < static_cast<int>(rule.nodes.size()); ++i) {
        const auto& n = rule.nodes[i];

        // [nX] label
        out << "  [n" << std::setw(w) << std::setfill(' ') << i << "] ";

        // kind + payload
        switch (n.kind) {
            case IRNode::Kind::Epsilon:
                out << "eps";
                break;
            case IRNode::Kind::Cut:
                out << "cut!";
                break;
            case IRNode::Kind::Recover:
                out << "recover!{";
                for (std::size_t k = 0; k < n.recoverSet.size(); ++k) {
                    if (k) out << ",";
                    out << "T#" << n.recoverSet[k];
                }
                out << "}";
                break;
            case IRNode::Kind::Predict:
                out << "predict!" << (n.predictLL1 ? "{" : "(backtrack){");
                for (std::size_t b = 0; b < n.predictBranches.size(); ++b) {
                    if (b) out << " | ";
                    out << "->" << n.predictBranches[b].target << " on ";
                    for (std::size_t k = 0; k < n.predictBranches[b].first.size(); ++k) {
                        if (k) out << ",";
                        out << "T#" << n.predictBranches[b].first[k];
                    }
                }
                if (n.predictEpsilonTarget >= 0) out << " | ε->" << n.predictEpsilonTarget;
                out << "}";
                break;
            case IRNode::Kind::Fork:
                // BUCLE/PARSER-2: every branch in order; the default is marked.
                out << "fork{";
                for (std::size_t b = 0; b < n.forkTargets.size(); ++b) {
                    if (b) out << " | ";
                    out << (n.forkTargets[b] == n.predictEpsilonTarget ? "default->" : "->")
                        << n.forkTargets[b];
                }
                out << "}";
                break;
            case IRNode::Kind::Terminal:
                out << "T#" << n.terminalId;
                break;
            case IRNode::Kind::Nonterminal:
                out << "NT[" << (n.nonterm ? n.nonterm->ruleName : "?") << "]";
                break;
        }

        // code preview
        if (opt.showCode && !n.code.empty()) {
            out << " : {" << one_line_snippet(n.code, opt.codeSnippetMax) << "}";
        }

        // links
        if (opt.showLinks) {
            out << "    ";
            out << "next=" << (n.next >= 0 ? ("n" + std::to_string(n.next)) : "0");
            out << "  alt="  << (n.alt  >= 0 ? ("n" + std::to_string(n.alt))  : "0");
        }

        out << "\n";
    }
}

void dump_program(const IRProgram& prog, std::ostream& out, const DumpOptions& opt) {
    if (opt.groupBySource) {
        // Group by source file
        for (const auto& [src, vec] : prog.bySourceFile) {
            const std::string srcDisp = src.empty() ? "(unknown source)" : src;
            out << "=== Source: " << srcDisp << " ===\n";
            for (const IRRule* r : vec) {
                if (!r) continue;
                dump_rule(*r, out, opt);
                out << "\n";
            }
        }
    } else {
        // Flat list by rule order
        for (const auto& up : prog.rules) {
            if (!up) continue;
            dump_rule(*up, out, opt);
            out << "\n";
        }
    }
}

} // namespace bucle::cppgen::parserir
