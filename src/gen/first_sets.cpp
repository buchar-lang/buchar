// =============================================
// File: src\core\cppgen\first_sets.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/first_sets.hpp>

#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>   // TNode/TRule classification
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>     // TokenId (for type)
#include <unordered_set>
#include <unordered_map>
#include <vector>
#include <deque>
#include <algorithm>
#include <cassert>

namespace bucle::cppgen {

// -----------------------------------------------------------------------------
// Helpers
// -----------------------------------------------------------------------------

static inline bool set_union_inplace(std::unordered_set<lex::TokenId>& dst,
                                     const std::unordered_set<lex::TokenId>& src)
{
    bool changed = false;
    for (auto id : src) {
        auto [it, inserted] = dst.insert(id);
        if (inserted) changed = true;
    }
    return changed;
}

static inline bool merge_first(FirstSet& dst, const FirstSet& src) {
    bool changed = false;
    changed |= set_union_inplace(dst.tokens, src.tokens);
    if (!dst.hasEpsilon && src.hasEpsilon) { dst.hasEpsilon = true; changed = true; }
    return changed;
}

// A null node (end of sequence) behaves like FIRST(ε): { ε }.
static inline FirstSet first_of_null() {
    FirstSet f;
    f.tokens.clear();
    f.hasEpsilon = true;
    return f;
}

// FIRST(∅) used for missing alt edges: no tokens, no epsilon
static inline const FirstSet& first_empty() {
    static const FirstSet f{};
    return f;
}

// -----------------------------------------------------------------------------
// Graph reachability
// -----------------------------------------------------------------------------

struct WorkGraph {
    // Stable lists for iteration
    std::vector<const syntax::TNode*> nodes;
    std::vector<const syntax::TRule*> rules;

    // Indices for quick membership checks
    std::unordered_set<const syntax::TNode*> nodeSeen;
    std::unordered_set<const syntax::TRule*> ruleSeen;
};

// Collect all nodes/rules reachable from the START rule body
static WorkGraph collect_from_start(const syntax::PRule& startRule) {
    WorkGraph g;
    if (!startRule) return g;

    // BFS over nodes; when we see a nonterminal, enqueue its rule body
    std::deque<const syntax::TNode*> qn;
    auto push_node = [&](const syntax::TNode* n) {
        if (!n) return;
        if (g.nodeSeen.insert(n).second) {
            g.nodes.push_back(n);
            qn.push_back(n);
        }
    };
    auto push_rule = [&](const syntax::TRule* r) {
        if (!r) return;
        if (g.ruleSeen.insert(r).second) {
            g.rules.push_back(r);
            // also enqueue the rule body head node
            push_node(r->inputNode.get());
        }
    };

    // Seed with the start rule
    push_rule(startRule.get());

    while (!qn.empty()) {
        const syntax::TNode* n = qn.front(); qn.pop_front();
        if (!n) continue;

        // Traverse edges
        if (n->nextNode)  push_node(n->nextNode.get());
        if (n->altNode)   push_node(n->altNode.get());

        // Nonterminal expands into its rule body
        if (n->isNonterminal() && n->nonterminalSymbol) {
            push_rule(n->nonterminalSymbol.get());
        }
    }

    // Keep a stable order for deterministic builds
    std::sort(g.nodes.begin(), g.nodes.end());
    std::sort(g.rules.begin(), g.rules.end());
    return g;
}

// -----------------------------------------------------------------------------
// FIRST fixpoint evaluation
// -----------------------------------------------------------------------------

// Compute E(n): FIRST of the SEQUENCE that starts with node n only,
// i.e. without including the sibling alternative n->altNode.
// Afterwards we do:  FIRST(n) = E(n) ∪ FIRST(n->altNode).
static FirstSet eval_sequence_head(const syntax::TNode* n,
                                   const std::unordered_map<const syntax::TNode*, FirstSet>& nodeFirst)
{
    if (!n) return first_of_null();

    // Terminal?
    if (n->isTerminal()) {
        if (n->terminalId == syntax::TK_EMPTY) {
            // ε → FIRST = FIRST(next)
            if (n->nextNode) {
                auto it = nodeFirst.find(n->nextNode.get());
                return (it != nodeFirst.end()) ? it->second : first_of_null();
            }
            return first_of_null();
        }
        if (n->terminalId == syntax::TK_NONTERM) {
            // Defensive: NONTERM classification should route through isNonterminal()
            // but if this path happens, treat as nonterminal.
        } else {
            // Real terminal token id
            FirstSet f;
            f.tokens.insert(n->terminalId);
            f.hasEpsilon = false;
            return f;
        }
    }

    // Nonterminal: FIRST(X R) = FIRST(X)\{ε} ∪ (ε∈FIRST(X) ? FIRST(R) : ∅)
    if (n->isNonterminal() && n->nonterminalSymbol) {
        const syntax::TNode* body = n->nonterminalSymbol->inputNode.get();
        FirstSet fx;
        if (body) {
            auto it = nodeFirst.find(body);
            if (it != nodeFirst.end()) fx = it->second;
        }
        // If X can ε, include FIRST(next)
        if (fx.hasEpsilon) {
            FirstSet fr;
            if (n->nextNode) {
                auto it2 = nodeFirst.find(n->nextNode.get());
                fr = (it2 != nodeFirst.end()) ? it2->second : first_of_null();
            } else {
                fr = first_of_null();
            }
            // FIRST(XR) tokens = FIRST(X) U FIRST(R)
            set_union_inplace(fx.tokens, fr.tokens);
            // ε in XR only if both X and R can ε
            fx.hasEpsilon = fr.hasEpsilon;
        } else {
            // X cannot ε ⇒ XR cannot ε either; leave fx.hasEpsilon=false
        }
        return fx;
    }

    // Fallback (should not happen): treat as ε then next
    if (n->nextNode) {
        auto it = nodeFirst.find(n->nextNode.get());
        return (it != nodeFirst.end()) ? it->second : first_of_null();
    }
    return first_of_null();
}

FirstTables compute_first_tables(const syntax::PRule& startRule) {
    FirstTables out;

    // Gather reachable subgraph from the start rule
    WorkGraph G = collect_from_start(startRule);

    // Initialize maps (empty FIRST for all nodes)
    for (const auto* n : G.nodes) {
        out.nodeFirst.emplace(n, FirstSet{});
    }
    for (const auto* r : G.rules) {
        out.ruleFirst.emplace(r, FirstSet{});
    }

    // Fixpoint: iteratively apply equations until stable
    bool changed = true;
    int  safety  = 0;
    const int MAX_ITERS = 100000; // hard stop for pathological cases

    while (changed && safety++ < MAX_ITERS) {
        changed = false;

        // 1) Update node FIRST(n) = E(n) ∪ FIRST(alt(n))
        for (const auto* n : G.nodes) {
            FirstSet newF;

            // E(n): FIRST of sequence starting at n (without siblings)
            FirstSet head = eval_sequence_head(n, out.nodeFirst);
            merge_first(newF, head);

            // add FIRST(alt(n))
            if (n->altNode) {
                const auto* a = n->altNode.get();
                auto it = out.nodeFirst.find(a);
                if (it != out.nodeFirst.end()) {
                    merge_first(newF, it->second);
                }
            }

            FirstSet& cur = out.nodeFirst[n];
            if (merge_first(cur, newF)) {
                // merge_first already unioned; but we need to detect a real change
                // The above call uses union into cur from newF, so just mark as changed if any new info
                changed = true;
            }
        }

        // 2) Update rule FIRST(r) = FIRST(r->inputNode)
        for (const auto* r : G.rules) {
            FirstSet calc;
            if (r->inputNode) {
                auto it = out.nodeFirst.find(r->inputNode.get());
                if (it != out.nodeFirst.end()) calc = it->second;
            } else {
                // Empty rule body ⇒ ε
                calc = first_of_null();
            }

            FirstSet& cur = out.ruleFirst[r];
            bool ch = false;
            ch |= set_union_inplace(cur.tokens, calc.tokens);
            if (!cur.hasEpsilon && calc.hasEpsilon) { cur.hasEpsilon = true; ch = true; }
            if (ch) changed = true;
        }
    }

    // Optional: assert convergence
    (void)MAX_ITERS;
    return out;
}

const FirstSet& first_of_node(const FirstTables& t, const syntax::TNode* n) {
    auto it = t.nodeFirst.find(n);
    if (it != t.nodeFirst.end()) return it->second;
    return first_empty();
}

const FirstSet& first_of_rule(const FirstTables& t, const syntax::TRule* r) {
    auto it = t.ruleFirst.find(r);
    if (it != t.ruleFirst.end()) return it->second;
    return first_empty();
}

} // namespace bucle::cppgen
