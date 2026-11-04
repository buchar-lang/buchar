// =============================================
// File: src\core\cppgen\parser_ir.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/parser_ir.hpp>

#include <bucle/compiler/frontend/syntax/predict_dispatch.hpp>

#include <unordered_map>
#include <utility>
#include <cassert>

namespace bucle::cppgen::parserir {

using bucle::syntax::TRule;
using bucle::syntax::TNode;
using bucle::syntax::PNode;
using bucle::lex::TokenId;

// --------- small helpers -------------------------------------------------------

static IRNode make_from_tnode(const TNode* tn) {
    IRNode out;
    out.src    = tn;
    out.origin = tn ? tn->origin : bucle::syntax::NodeOrigin{};

    if (!tn) {
        out.kind = IRNode::Kind::Epsilon;
        out.code.clear();
        out.codeIR.clear();
        out.terminalId = bucle::lex::TK_INVALID;
        out.nonterm = nullptr;
        return out;
    }

    // Copy compiled IR regardless of node kind (may be empty).
    out.codeIR = tn->codeIR;

    if (tn->isCut()) {
        // SYNERR-2: commit marker — consumes no input, sets the per-rule
        // committed flag at runtime, then falls through to `next`.
        out.kind = IRNode::Kind::Cut;
        out.code = tn->codeRaw;
    } else if (tn->isRecover()) {
        // SYNERR-3: recovery boundary — consumes no input, installs a per-rule
        // sync set + resume target at runtime, then falls through to `next`.
        out.kind = IRNode::Kind::Recover;
        out.recoverSet = tn->recoverSet;
        out.code = tn->codeRaw;
    } else if (tn->isFork()) {
        // BUCLE/PARSER-2: a choice decided by the next token - consumes no input
        // and commits nothing. Its plan is resolved in build_ir_program.
        out.kind = IRNode::Kind::Fork;
        out.code.clear();
    } else if (tn->isPredict()) {
        // SYNERR-4: predictive-dispatch marker — consumes no input. The plan
        // (per-branch FIRST + targets) is resolved later in build_ir_program once
        // the whole-grammar FIRST tables and this rule's node indices are known.
        out.kind = IRNode::Kind::Predict;
        out.predictMandatory = tn->predictMandatory; // SYNERR-4b
        out.code = tn->codeRaw;
    } else if (tn->isEpsilon()) {
        out.kind = IRNode::Kind::Epsilon;
        out.code = tn->codeRaw;
    } else if (tn->isNonterminal()) {
        out.kind    = IRNode::Kind::Nonterminal;
        out.nonterm = tn->nonterminalSymbol.get();
        out.code    = tn->codeRaw; // run AFTER successful child parse
    } else {
        out.kind       = IRNode::Kind::Terminal;
        out.terminalId = tn->terminalId;
        out.code       = tn->codeRaw; // run BEFORE consume()
    }
    return out;
}

std::string short_label(const IRNode& n) {
    using K = IRNode::Kind;
    switch (n.kind) {
        case K::Epsilon:      return "ε";
        case K::Cut:          return "cut!";
        case K::Recover:      return "recover!";
        case K::Predict:      return "predict!";
        case K::Fork:         return "fork";
        case K::Terminal:     return "T#" + std::to_string(n.terminalId);
        case K::Nonterminal:  return std::string("NT[") + (n.nonterm ? n.nonterm->ruleName : "?") + "]";
    }
    return "?";
}

// --------- rule-local graph builder -------------------------------------------

struct RuleBuilder {
    const TRule* r{};
    std::vector<IRNode> nodes;
    std::unordered_map<const TNode*, int> memo; // TNode* → index

    int intern(const TNode* tn) {
        if (!tn) return -1;
        auto it = memo.find(tn);
        if (it != memo.end()) return it->second;

        const int idx = static_cast<int>(nodes.size());
        memo.emplace(tn, idx);
        nodes.push_back(make_from_tnode(tn));

        // placeholders; fill after interning children to avoid deep recursion loops
        nodes[idx].next = -1;
        nodes[idx].alt  = -1;

        // Recurse (safe due to memo above)
        nodes[idx].next = intern(tn->nextNode.get());
        nodes[idx].alt  = intern(tn->altNode.get());
        // A Fork's branches come after next and alt, so a graph with no Fork
        // numbers its nodes as it always did (BUCLE/PARSER-2).
        for (const auto& b : tn->forkBranches) {
            const int target = intern(b.get());
            nodes[idx].forkTargets.push_back(target);
        }
        return idx;
    }
};

std::unique_ptr<IRRule> build_ir_for_rule(const TRule* r) {
    auto out = std::make_unique<IRRule>();
    out->rule   = r;
    out->origin = r ? r->origin : bucle::syntax::NodeOrigin{};

    if (!r || !r->inputNode) {
        out->entry = -1;
        return out;
    }

    RuleBuilder rb;
    rb.r = r;
    out->entry = rb.intern(r->inputNode.get());
    out->nodes = std::move(rb.nodes);
    return out;
}

// --------- whole-program builder ----------------------------------------------

static const TRule* next_rule(const TRule* r) {
    return r ? r->nextRule.get() : nullptr;
}

// Helper: returns true iff rule is “real” (defined) and has a source file
static inline bool is_emittable_rule(const bucle::syntax::TRule* r) {
    if (!r) return false;
    if (!r->inputNode) return false;                   // forward-declared but never defined
    if (r->origin.fileName.empty()) return false;      // no usable source filename
    return true;
}

// SYNERR-4: resolve every Predict node in `ir` to a concrete dispatch plan, and
// (BUCLE/PARSER-2) every Fork node.
// Uses the whole-grammar FIRST tables and a TNode*→IR-index map for this rule.
static void resolve_predict_nodes(
    IRRule& ir,
    const bucle::syntax::FirstTables& tables,
    const std::unordered_map<bucle::lex::TokenId, std::string>& spellings)
{
    bool anyPredict = false;
    for (auto& n : ir.nodes) {
        if (n.kind == IRNode::Kind::Predict) anyPredict = true;
        if (n.kind != IRNode::Kind::Fork || !n.src) continue;

        // BUCLE/PARSER-2: a Fork's plan, over the targets interning recorded.
        const bucle::syntax::PredictPlan plan =
            bucle::syntax::analyze_fork(n.src, tables, spellings);
        n.predictLL1 = plan.isLL1;
        n.predictBranches.clear();
        n.predictEpsilonTarget = -1;
        for (int bi = 0; bi < (int)plan.branches.size(); ++bi) {
            const int target = n.forkTargets[bi];
            if (bi == plan.epsilonBranch) {
                n.predictEpsilonTarget = target;
                continue;
            }
            IRPredictBranch irb;
            irb.first     = plan.branches[bi].first;
            irb.leadsName = plan.branches[bi].leadsName;
            irb.target    = target;
            n.predictBranches.push_back(std::move(irb));
        }
        n.predictExpectedOneOf = plan.expectedOneOf;
    }
    if (!anyPredict) return;

    // Map original TNode* → IR node index for this rule.
    std::unordered_map<const bucle::syntax::TNode*, int> srcToIdx;
    srcToIdx.reserve(ir.nodes.size());
    for (int i = 0; i < (int)ir.nodes.size(); ++i) {
        if (ir.nodes[i].src) srcToIdx.emplace(ir.nodes[i].src, i);
    }

    for (auto& n : ir.nodes) {
        if (n.kind != IRNode::Kind::Predict || !n.src) continue;

        bucle::syntax::PredictPlan plan =
            bucle::syntax::analyze_predict_fork(n.src, tables, spellings);

        n.predictLL1 = plan.isLL1;
        n.predictBranches.clear();
        n.predictEpsilonTarget = -1;
        n.predictExpectedOneOf.clear();
        if (!plan.isLL1) continue; // fall back to backtracking (emitter treats as Epsilon)

        for (int bi = 0; bi < (int)plan.branches.size(); ++bi) {
            const auto& b = plan.branches[bi];
            int target = -1;
            auto it = srcToIdx.find(b.head);
            if (it != srcToIdx.end()) target = it->second;

            if (bi == plan.epsilonBranch) {
                n.predictEpsilonTarget = target;
            } else {
                IRPredictBranch irb;
                irb.first  = b.first;
                irb.leadsName = b.leadsName;
                irb.target = target;
                n.predictBranches.push_back(std::move(irb));
            }
        }
        n.predictExpectedOneOf = plan.expectedOneOf;
    }
}

IRProgram build_ir_program(const TRule* startRule) {
    IRProgram prog;

    // SYNERR-4: compute FIRST tables + terminal spellings once over the whole
    // grammar so Predict forks can be resolved per rule below.
    const bucle::syntax::FirstTables firstTables =
        bucle::syntax::compute_first_tables(startRule);
    const std::unordered_map<bucle::lex::TokenId, std::string> spellings =
        bucle::syntax::build_terminal_spellings(startRule);

    // Walk the singly-linked rule list
    for (auto* r = startRule; r != nullptr; r = next_rule(r)) {
        // Build IR; skip rules that are not emittable (forward/undefined or unknown origin)
        if (!is_emittable_rule(r)) continue;

        auto ir = build_ir_for_rule(r);
        if (!ir || is_empty(*ir)) continue;

        resolve_predict_nodes(*ir, firstTables, spellings);
        for (auto& n : ir->nodes) { // SYNERR-8
            if (n.kind == IRNode::Kind::Terminal)
                n.leadsName = bucle::syntax::terminal_leads_name(firstTables, n.src);
        }

        IRRule* raw = ir.get();
        prog.byName[r->ruleName] = raw;

        // Group by source file (non-empty only)
        const std::string key = r->origin.fileName;
        if (!key.empty()) {
            prog.bySourceFile[key].push_back(raw);
        }

        prog.rules.push_back(std::move(ir));
    }

    return prog;
}

} // namespace bucle::cppgen::parserir
