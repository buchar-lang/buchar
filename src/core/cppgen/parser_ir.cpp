// =============================================
// File: src/core/cppgen/parser_ir.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/cppgen/parser_ir.hpp>

#include <unordered_map>
#include <utility>
#include <cassert>

namespace buchar::cppgen::parserir {

using buchar::syntax::TRule;
using buchar::syntax::TNode;
using buchar::syntax::PNode;
using buchar::lex::TokenId;

// --------- small helpers -------------------------------------------------------

static IRNode make_from_tnode(const TNode* tn) {
    IRNode out;
    out.src    = tn;
    out.origin = tn ? tn->origin : buchar::syntax::NodeOrigin{};

    if (!tn) {
        out.kind = IRNode::Kind::Epsilon;
        out.code.clear();
        out.codeIR.clear();
        out.terminalId = buchar::lex::TK_INVALID;
        out.nonterm = nullptr;
        return out;
    }

    // Copy compiled IR regardless of node kind (may be empty).
    out.codeIR = tn->codeIR;

    if (tn->isEpsilon()) {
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
        return idx;
    }
};

std::unique_ptr<IRRule> build_ir_for_rule(const TRule* r) {
    auto out = std::make_unique<IRRule>();
    out->rule   = r;
    out->origin = r ? r->origin : buchar::syntax::NodeOrigin{};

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
static inline bool is_emittable_rule(const buchar::syntax::TRule* r) {
    if (!r) return false;
    if (!r->inputNode) return false;                   // forward-declared but never defined
    if (r->origin.fileName.empty()) return false;      // no usable source filename
    return true;
}

IRProgram build_ir_program(const TRule* startRule) {
    IRProgram prog;

    // Walk the singly-linked rule list
    for (auto* r = startRule; r != nullptr; r = next_rule(r)) {
        // Build IR; skip rules that are not emittable (forward/undefined or unknown origin)
        if (!is_emittable_rule(r)) continue;

        auto ir = build_ir_for_rule(r);
        if (!ir || is_empty(*ir)) continue;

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

} // namespace buchar::cppgen::parserir
