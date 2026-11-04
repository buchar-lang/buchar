// =============================================
// File: include\bucle\cppgen\parser_ir.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_PARSER_IR_HPP
#define BUCLE_CPPGEN_PARSER_IR_HPP

#include <cstdint>
#include <memory>
#include <string>
#include <string_view>
#include <vector>
#include <unordered_map>
#include <map>

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>
#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_assembler_ir.hpp> // Program, Instr, ...

namespace bucle::cppgen::parserir {

// ---------- Typed, flattened IR nodes (per rule) ----------

// SYNERR-4: one branch of a resolved predictive-dispatch (Predict) node.
// `first` is the per-branch FIRST set (builtin-mapped, sorted); `target` is the
// index of the branch's head node within THIS rule's IR vector.
struct IRPredictBranch {
    std::vector<bucle::lex::TokenId> first;
    std::vector<unsigned char> leadsName; // SYNERR-8: parallel to `first`
    int target{-1};
};

struct IRNode {
    enum class Kind : uint8_t { Terminal, Nonterminal, Epsilon, Cut, Recover, Predict, Fork };

    Kind kind{Kind::Epsilon};

    // Payload (exactly one is active depending on kind)
    bucle::lex::TokenId          terminalId{bucle::lex::TK_INVALID}; // for Terminal
    const bucle::syntax::TRule*  nonterm{nullptr};                     // for Nonterminal

    // SYNERR-3: stop set for a Recover node (copied from TNode::recoverSet).
    // Empty for every other kind.
    std::vector<bucle::lex::TokenId> recoverSet;

    // SYNERR-4: resolved predictive-dispatch plan for a Predict node. `predictLL1`
    // is false when the fork's FIRST sets are not disjoint — the emitter then falls
    // back to plain backtracking (treats the node like Epsilon). Empty for every
    // other kind.
    bool predictLL1{false};
    bool predictMandatory{false};                  // SYNERR-4b: `predict!` (hard no-match)
    std::vector<IRPredictBranch> predictBranches;  // non-ε branches (token set → target)
    int  predictEpsilonTarget{-1};                 // ε-branch head index, or -1
    std::string predictExpectedOneOf;              // rendered "'a', 'b', …" for the message
    // BUCLE/PARSER-2: a Fork node reuses the four fields above for its plan
    // (syntax::analyze_fork): predictBranches holds the branches that take part
    // in matching, in order, predictEpsilonTarget its default branch. A Fork's
    // plan is always usable, so predictLL1 does not gate it.

    // BUCLE/PARSER-2: every branch target of a Fork, default included, in
    // order. Empty for every other kind.
    std::vector<int> forkTargets;

    // SYNERR-8: a Terminal whose next element can begin only with a name
    // (syntax::terminal_leads_name). False for every other kind.
    bool leadsName{false};

    // Original code snippet (for diagnostics / pretty printing only).
    // Semantics:
    //  - Terminal: run BEFORE consume()
    //  - Nonterminal: run AFTER successful child parse
    //  - Epsilon: run immediately
    std::string code;

    // Compiled assembler IR attached to the source grammar node.
    // This is what the generator should embed/call at runtime.
    bucle::ast::assembler::Program codeIR;

    // Provenance of the source node (copied from TNode::origin)
    bucle::syntax::NodeOrigin origin;

    // Graph links within THIS rule’s IR vector (−1 = null)
    int next{-1};
    int alt{-1};

    // Optional back-reference for debugging
    const bucle::syntax::TNode* src{nullptr};
};

struct IRRule {
    // Pointer to the original rule (name, for emission and cross-calls)
    const bucle::syntax::TRule* rule{nullptr};

    // Entry node index into `nodes` (−1 if empty/undefined)
    int entry{-1};

    // Flattened nodes (indices are stable for this build)
    std::vector<IRNode> nodes;

    // Provenance (copied from TRule::origin)
    bucle::syntax::NodeOrigin origin;
};

// Top-level IR program: a set of rules and convenience groupings
struct IRProgram {
    // Stable ownership
    std::vector<std::unique_ptr<IRRule>> rules;

    // Quick lookup by rule name (points into `rules`)
    std::unordered_map<std::string, IRRule*> byName;

    // Group rules by source file (absolute or as captured by SyntaxParser)
    // key: origin.fileName
    std::map<std::string, std::vector<IRRule*>> bySourceFile;
};

// ---------- Builder API ----------

// Build IR for a single rule (follows the rule-local TNode graph).
// Cycles are handled by memoization on TNode*; the IR graph preserves next/alt.
std::unique_ptr<IRRule> build_ir_for_rule(const bucle::syntax::TRule* r);

// Build IR for the whole grammar list (starting at `startRule`, following nextRule chain).
// Populates convenient indices and groups by TRule::origin.fileName.
IRProgram build_ir_program(const bucle::syntax::TRule* startRule);

// Utility: short printable node label (for debugging / traces)
std::string short_label(const IRNode& n);

// Utility: returns true if this IR rule is empty (no entry or no nodes)
inline bool is_empty(const IRRule& irr) { return irr.entry < 0 || irr.nodes.empty(); }

} // namespace bucle::cppgen::parserir

#endif // BUCLE_CPPGEN_PARSER_IR_HPP
