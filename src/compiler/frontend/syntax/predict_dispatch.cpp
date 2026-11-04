// =============================================
// File: src/compiler/frontend/syntax/predict_dispatch.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/frontend/syntax/predict_dispatch.hpp>

#include <bucle/compiler/frontend/syntax/syntax_specs.hpp> // TK_EMPTY / TK_NONTERM / placeholders

#include <algorithm>
#include <deque>
#include <functional>

namespace bucle::syntax {

using bucle::lex::TokenId;

// -----------------------------------------------------------------------------
// Small set helpers
// -----------------------------------------------------------------------------

static inline bool set_union_inplace(std::unordered_set<TokenId>& dst,
                                     const std::unordered_set<TokenId>& src) {
    bool changed = false;
    for (auto id : src) {
        if (dst.insert(id).second) changed = true;
    }
    return changed;
}

static inline bool merge_first(FirstSet& dst, const FirstSet& src) {
    bool changed = set_union_inplace(dst.tokens, src.tokens);
    if (!dst.hasEpsilon && src.hasEpsilon) { dst.hasEpsilon = true; changed = true; }
    return changed;
}

static inline FirstSet first_of_null() {
    FirstSet f;
    f.hasEpsilon = true;
    return f;
}

TokenId map_placeholder_to_builtin(TokenId id) noexcept {
    if (id == TK_IDENT_PLACEHOLDER)  return bucle::lex::TK_IDENTIFIER;
    if (id == TK_NUM_PLACEHOLDER)    return bucle::lex::TK_NUMBER;
    if (id == TK_STRING_PLACEHOLDER) return bucle::lex::TK_STRING;
    if (id == TK_CHAR_PLACEHOLDER)   return bucle::lex::TK_CHARLIT;
    return id;
}

// -----------------------------------------------------------------------------
// Reachability
// -----------------------------------------------------------------------------

namespace {

struct WorkGraph {
    std::vector<const TNode*> nodes;
    std::vector<const TRule*> rules;
    std::unordered_set<const TNode*> nodeSeen;
    std::unordered_set<const TRule*> ruleSeen;
};

WorkGraph collect_from_start(const TRule* startRule) {
    WorkGraph g;
    if (!startRule) return g;

    std::deque<const TNode*> qn;
    auto push_node = [&](const TNode* n) {
        if (!n) return;
        if (g.nodeSeen.insert(n).second) { g.nodes.push_back(n); qn.push_back(n); }
    };
    std::function<void(const TRule*)> push_rule = [&](const TRule* r) {
        if (!r) return;
        if (g.ruleSeen.insert(r).second) {
            g.rules.push_back(r);
            push_node(r->inputNode.get());
        }
    };

    push_rule(startRule);
    while (!qn.empty()) {
        const TNode* n = qn.front(); qn.pop_front();
        if (!n) continue;
        if (n->nextNode) push_node(n->nextNode.get());
        if (n->altNode)  push_node(n->altNode.get());
        for (const auto& b : n->forkBranches) push_node(b.get());
        if (n->isNonterminal() && n->nonterminalSymbol)
            push_rule(n->nonterminalSymbol.get());
    }

    std::sort(g.nodes.begin(), g.nodes.end());
    std::sort(g.rules.begin(), g.rules.end());
    return g;
}

// E(n): FIRST of the SEQUENCE starting at node n only (without sibling alt).
FirstSet eval_sequence_head(const TNode* n,
                            const std::unordered_map<const TNode*, FirstSet>& nodeFirst) {
    if (!n) return first_of_null();

    // A Fork reads nothing and continues at one of its branches, each with its
    // own alt chain: what it can begin with is what any branch can.
    if (n->isFork()) {
        FirstSet f;
        for (const auto& b : n->forkBranches) {
            auto it = nodeFirst.find(b.get());
            merge_first(f, it != nodeFirst.end() ? it->second : first_of_null());
        }
        return f;
    }

    // A `cut`/`recover`/`predict` sentinel matches no input and consumes nothing:
    // FIRST(sentinel R) = FIRST(R).
    if (n->isCut() || n->isRecover() || n->terminalId == TK_PREDICT) {
        if (n->nextNode) {
            auto it = nodeFirst.find(n->nextNode.get());
            return (it != nodeFirst.end()) ? it->second : first_of_null();
        }
        return first_of_null();
    }

    if (n->isTerminal()) {
        // Real terminal token id (placeholders are terminals here too).
        FirstSet f;
        f.tokens.insert(n->terminalId);
        f.hasEpsilon = false;
        return f;
    }

    if (n->isEpsilon()) {
        if (n->nextNode) {
            auto it = nodeFirst.find(n->nextNode.get());
            return (it != nodeFirst.end()) ? it->second : first_of_null();
        }
        return first_of_null();
    }

    if (n->isNonterminal() && n->nonterminalSymbol) {
        const TNode* body = n->nonterminalSymbol->inputNode.get();
        FirstSet fx;
        if (body) {
            auto it = nodeFirst.find(body);
            if (it != nodeFirst.end()) fx = it->second;
        }
        if (fx.hasEpsilon) {
            FirstSet fr;
            if (n->nextNode) {
                auto it2 = nodeFirst.find(n->nextNode.get());
                fr = (it2 != nodeFirst.end()) ? it2->second : first_of_null();
            } else {
                fr = first_of_null();
            }
            set_union_inplace(fx.tokens, fr.tokens);
            fx.hasEpsilon = fr.hasEpsilon;
        }
        return fx;
    }

    if (n->nextNode) {
        auto it = nodeFirst.find(n->nextNode.get());
        return (it != nodeFirst.end()) ? it->second : first_of_null();
    }
    return first_of_null();
}

} // namespace

FirstTables compute_first_tables(const TRule* startRule) {
    FirstTables out;
    WorkGraph G = collect_from_start(startRule);

    for (const auto* n : G.nodes) out.nodeFirst.emplace(n, FirstSet{});
    for (const auto* r : G.rules) out.ruleFirst.emplace(r, FirstSet{});

    bool changed = true;
    int safety = 0;
    const int MAX_ITERS = 100000;
    while (changed && safety++ < MAX_ITERS) {
        changed = false;

        for (const auto* n : G.nodes) {
            FirstSet newF = eval_sequence_head(n, out.nodeFirst);
            if (n->altNode) {
                auto it = out.nodeFirst.find(n->altNode.get());
                if (it != out.nodeFirst.end()) merge_first(newF, it->second);
            }
            if (merge_first(out.nodeFirst[n], newF)) changed = true;
        }

        for (const auto* r : G.rules) {
            FirstSet calc;
            if (r->inputNode) {
                auto it = out.nodeFirst.find(r->inputNode.get());
                if (it != out.nodeFirst.end()) calc = it->second;
            } else {
                calc = first_of_null();
            }
            FirstSet& cur = out.ruleFirst[r];
            bool ch = set_union_inplace(cur.tokens, calc.tokens);
            if (!cur.hasEpsilon && calc.hasEpsilon) { cur.hasEpsilon = true; ch = true; }
            if (ch) changed = true;
        }
    }
    return out;
}

FirstSet first_of_sequence_head(const FirstTables& tables, const TNode* node) {
    return eval_sequence_head(node, tables.nodeFirst);
}

// -----------------------------------------------------------------------------
// FOLLOW sets (CLI/BUCLE-LAB-4)
// -----------------------------------------------------------------------------

std::unordered_map<const TRule*, std::unordered_set<TokenId>>
compute_follow_sets(const TRule* startRule, const FirstTables& tables) {
    std::unordered_map<const TRule*, std::unordered_set<TokenId>> follow;
    WorkGraph G = collect_from_start(startRule);
    for (const auto* r : G.rules) follow[r];
    if (startRule) follow[startRule].insert(bucle::lex::TK_EOF);

    // Every reference B in A's body, with what may follow it there. A body's
    // nodes never cross into another rule: a nonterminal node links a rule,
    // not that rule's nodes.
    struct Ref { const TRule* owner; const TRule* callee; const TNode* after; };
    std::vector<Ref> refs;
    for (const auto* r : G.rules) {
        std::unordered_set<const TNode*> seen;
        std::vector<const TNode*> stack{r->inputNode.get()};
        while (!stack.empty()) {
            const TNode* n = stack.back();
            stack.pop_back();
            if (!n || !seen.insert(n).second) continue;
            if (n->isNonterminal() && n->nonterminalSymbol)
                refs.push_back({r, n->nonterminalSymbol.get(), n->nextNode.get()});
            for (const auto& b : n->forkBranches) stack.push_back(b.get());
            stack.push_back(n->altNode.get());
            stack.push_back(n->nextNode.get());
        }
    }

    bool changed = true;
    while (changed) {
        changed = false;
        for (const Ref& ref : refs) {
            auto& dst = follow[ref.callee];
            bool reachesEnd = !ref.after;
            if (ref.after) {
                auto it = tables.nodeFirst.find(ref.after);
                if (it != tables.nodeFirst.end()) {
                    for (auto id : it->second.tokens)
                        if (id != TK_EMPTY && dst.insert(id).second) changed = true;
                    reachesEnd = it->second.hasEpsilon;
                } else {
                    reachesEnd = true;
                }
            }
            if (!reachesEnd || ref.owner == ref.callee) continue;
            const auto src = follow[ref.owner];
            for (auto id : src)
                if (dst.insert(id).second) changed = true;
        }
    }
    return follow;
}

// -----------------------------------------------------------------------------
// Words a name follows (SYNERR-8)
// -----------------------------------------------------------------------------

bool terminal_leads_name(const FirstTables& tables, const TNode* terminal) {
    if (!terminal || !terminal->isTerminal() || !terminal->nextNode) return false;
    auto it = tables.nodeFirst.find(terminal->nextNode.get());
    if (it == tables.nodeFirst.end()) return false;
    const FirstSet& f = it->second;
    if (f.hasEpsilon || f.tokens.empty()) return false;
    for (auto id : f.tokens) {
        if (map_placeholder_to_builtin(id) != bucle::lex::TK_IDENTIFIER) return false;
    }
    return true;
}

namespace {

bool producers_lead_name(const FirstTables& tables, const TNode* n, TokenId tok, bool withAlt,
                         std::unordered_set<const TNode*>& seen, bool& found);

// Every terminal that begins the sequence at `n` (without its sibling alt) with
// `tok` leads a name. Walks the same shape eval_sequence_head does.
bool sequence_producers_lead_name(const FirstTables& tables, const TNode* n, TokenId tok,
                                  std::unordered_set<const TNode*>& seen, bool& found) {
    const TNode* next = n->nextNode.get();
    if (n->isFork()) {
        for (const auto& b : n->forkBranches) {
            if (!producers_lead_name(tables, b.get(), tok, true, seen, found)) return false;
        }
        return true;
    }
    if (n->isCut() || n->isRecover() || n->terminalId == TK_PREDICT || n->isEpsilon())
        return producers_lead_name(tables, next, tok, true, seen, found);
    if (n->isTerminal()) {
        if (map_placeholder_to_builtin(n->terminalId) != tok) return true;
        found = true;
        return terminal_leads_name(tables, n);
    }
    if (n->isNonterminal() && n->nonterminalSymbol) {
        const TRule* r = n->nonterminalSymbol.get();
        if (!producers_lead_name(tables, r->inputNode.get(), tok, true, seen, found)) return false;
        auto it = tables.ruleFirst.find(r);
        const bool nullable = (it == tables.ruleFirst.end()) || it->second.hasEpsilon;
        return !nullable || producers_lead_name(tables, next, tok, true, seen, found);
    }
    return producers_lead_name(tables, next, tok, true, seen, found);
}

// The same over the position at `n`: `n` and, when `withAlt`, its alt chain.
bool producers_lead_name(const FirstTables& tables, const TNode* n, TokenId tok, bool withAlt,
                         std::unordered_set<const TNode*>& seen, bool& found) {
    for (const TNode* a = n; a; a = withAlt ? a->altNode.get() : nullptr) {
        if (!seen.insert(a).second) continue;
        if (!sequence_producers_lead_name(tables, a, tok, seen, found)) return false;
    }
    return true;
}

} // namespace

// -----------------------------------------------------------------------------
// Terminal spellings
// -----------------------------------------------------------------------------

std::unordered_map<TokenId, std::string>
build_terminal_spellings(const TRule* startRule) {
    std::unordered_map<TokenId, std::string> out;
    // Lexer builtins (placeholders map onto these at parse time).
    out.emplace(bucle::lex::TK_IDENTIFIER, "<identifier>");
    out.emplace(bucle::lex::TK_NUMBER,     "<number>");
    out.emplace(bucle::lex::TK_STRING,     "<string>");
    out.emplace(bucle::lex::TK_CHARLIT,    "<char>");
    out.emplace(bucle::lex::TK_NEWLINE,    "<newline>");

    WorkGraph G = collect_from_start(startRule);
    for (const auto* n : G.nodes) {
        if (!n || !n->isTerminal()) continue;
        const TokenId id = map_placeholder_to_builtin(n->terminalId);
        if (out.count(id)) continue;
        if (!n->terminalLexeme.empty()) {
            out.emplace(id, "'" + n->terminalLexeme + "'");
        }
    }
    return out;
}

// -----------------------------------------------------------------------------
// Predictive-dispatch plan
// -----------------------------------------------------------------------------

static std::vector<TokenId> mapped_sorted_unique(const std::unordered_set<TokenId>& in) {
    std::vector<TokenId> v;
    v.reserve(in.size());
    for (auto id : in) {
        if (id == TK_EMPTY) continue; // ε is tracked separately
        v.push_back(map_placeholder_to_builtin(id));
    }
    std::sort(v.begin(), v.end());
    v.erase(std::unique(v.begin(), v.end()), v.end());
    return v;
}

PredictPlan analyze_predict_fork(const TNode* predictNode,
                                 const FirstTables& tables,
                                 const std::unordered_map<TokenId, std::string>& spellings) {
    PredictPlan plan;
    if (!predictNode) return plan;

    // Branch heads: predict->next, then the predict->alt chain.
    std::vector<const TNode*> heads;
    if (predictNode->nextNode) heads.push_back(predictNode->nextNode.get());
    for (const TNode* a = predictNode->altNode.get(); a; a = a->altNode.get())
        heads.push_back(a);
    if (heads.empty()) return plan;

    std::unordered_set<TokenId> unionSet;
    int epsilonCount = 0;
    bool overlap = false;

    for (const TNode* h : heads) {
        FirstSet fs = first_of_sequence_head(tables, h);
        PredictBranch br;
        br.head  = h;
        br.first = mapped_sorted_unique(fs.tokens);
        for (TokenId id : br.first) {
            std::unordered_set<const TNode*> seen;
            bool found = false;
            const bool all = producers_lead_name(tables, h, id, false, seen, found);
            br.leadsName.push_back(all && found ? 1 : 0);
        }

        // Disjointness: any token already claimed by an earlier branch?
        for (TokenId id : br.first) {
            if (!unionSet.insert(id).second) overlap = true;
        }
        if (fs.hasEpsilon) {
            if (epsilonCount == 0) plan.epsilonBranch = static_cast<int>(plan.branches.size());
            ++epsilonCount;
        }
        plan.branches.push_back(std::move(br));
    }

    plan.isLL1 = !overlap && epsilonCount <= 1;

    plan.unionTokens.assign(unionSet.begin(), unionSet.end());
    std::sort(plan.unionTokens.begin(), plan.unionTokens.end());

    if (plan.isLL1) {
        std::string msg;
        for (std::size_t i = 0; i < plan.unionTokens.size(); ++i) {
            if (i) msg += ", ";
            auto it = spellings.find(plan.unionTokens[i]);
            msg += (it != spellings.end()) ? it->second
                                           : ("#" + std::to_string((int)plan.unionTokens[i]));
        }
        plan.expectedOneOf = std::move(msg);
    }

    return plan;
}

PredictPlan analyze_fork(const TNode* forkNode,
                         const FirstTables& tables,
                         const std::unordered_map<TokenId, std::string>& spellings) {
    PredictPlan plan;
    if (!forkNode) return plan;

    std::unordered_set<TokenId> unionSet;
    bool overlap = false;
    int emptyBranches = 0;
    for (std::size_t bi = 0; bi < forkNode->forkBranches.size(); ++bi) {
        const TNode* h = forkNode->forkBranches[bi].get();
        // A branch is entered with its own alt chain, so its FIRST includes it.
        auto it = tables.nodeFirst.find(h);
        const FirstSet fs = it != tables.nodeFirst.end() ? it->second : first_of_null();
        if (fs.hasEpsilon) ++emptyBranches;

        PredictBranch br;
        br.head = h;
        if (static_cast<int>(bi) != forkNode->forkDefault) {
            br.first = mapped_sorted_unique(fs.tokens);
            for (TokenId id : br.first) {
                std::unordered_set<const TNode*> seen;
                bool found = false;
                const bool all = producers_lead_name(tables, h, id, true, seen, found);
                br.leadsName.push_back(all && found ? 1 : 0);
                if (!unionSet.insert(id).second) overlap = true;
            }
        }
        plan.branches.push_back(std::move(br));
    }
    plan.epsilonBranch = forkNode->forkDefault;
    plan.isLL1 = !overlap && emptyBranches <= 1;

    plan.unionTokens.assign(unionSet.begin(), unionSet.end());
    std::sort(plan.unionTokens.begin(), plan.unionTokens.end());
    std::string msg;
    for (std::size_t i = 0; i < plan.unionTokens.size(); ++i) {
        if (i) msg += ", ";
        auto it = spellings.find(plan.unionTokens[i]);
        msg += (it != spellings.end()) ? it->second
                                       : ("#" + std::to_string((int)plan.unionTokens[i]));
    }
    plan.expectedOneOf = std::move(msg);
    return plan;
}

} // namespace bucle::syntax
