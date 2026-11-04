// =============================================
// File: include/bucle/compiler/frontend/syntax/predict_dispatch.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SYNTAX_PREDICT_DISPATCH_HPP
#define BUCLE_SYNTAX_PREDICT_DISPATCH_HPP

// SYNERR-4 — predictive (FIRST-set) alternative dispatch.
//
// This is the SHARED parity substrate for the `predict` fork marker. It lives in
// the `syntax` library so that BOTH the generated (hardcoded) parser emitter
// (`bucle_cppgen`) and the dynamic `CodeParser` (`parser`) compute identical
// FIRST sets and identical dispatch plans from the same `syntax::TNode` graph —
// the SYNERR parity fixpoint (rule 8). Neither parser may diverge because both
// call the functions below.

#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>   // lex::TokenId
#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp> // syntax::TNode / TRule / PRule

namespace bucle::syntax {

// -----------------------------------------------------------------------------
// FIRST sets
// -----------------------------------------------------------------------------

/// FIRST set for a grammar element: a set of terminal TokenIds and an ε flag.
struct FirstSet {
    std::unordered_set<bucle::lex::TokenId> tokens; ///< Terminals that can appear first
    bool hasEpsilon = false;                        ///< True if ε (empty) is possible
};

/// FIRST tables for the subgraph reachable from a start rule.
struct FirstTables {
    std::unordered_map<const TNode*, FirstSet> nodeFirst;
    std::unordered_map<const TRule*, FirstSet> ruleFirst;
};

/// Compute FIRST tables (including ε) for every node/rule reachable from
/// `startRule`. Works directly on the NFA-like TNode/TRule graph.
///   FIRST(t)   = { t }            FIRST(ε)     = { ε }
///   FIRST(X R) = FIRST(X)\{ε} ∪ (ε∈FIRST(X) ? FIRST(R) : ∅)
///   FIRST(A|B) = FIRST(A) ∪ FIRST(B)
FirstTables compute_first_tables(const TRule* startRule);

/// FIRST of the SEQUENCE that starts at `node`, EXCLUDING `node->altNode`
/// (the sibling alternative). This is the per-branch FIRST predictive dispatch
/// needs — the cumulative `nodeFirst[node]` (= E(node) ∪ FIRST(alt)) would fold
/// in every later branch and is wrong for choosing one branch.
FirstSet first_of_sequence_head(const FirstTables& tables, const TNode* node);

/// FOLLOW of every rule reachable from `startRule`: the terminals that can come
/// right after the rule, with `bucle::lex::TK_EOF` for the end of the input
/// (always in FOLLOW of the start rule). Ids are as the FIRST tables hold them,
/// placeholders included. Neither parser reads it: it states the LL(1)
/// condition at a fork with an empty branch, for `bglab check --sets`
/// (CLI/BUCLE-LAB-4, DG-BUCLE-LAB-4-B).
///   FOLLOW(B) ⊇ FIRST(β)\{ε}            for every  A → α B β
///   FOLLOW(B) ⊇ FOLLOW(A)               when β is empty or ε ∈ FIRST(β)
std::unordered_map<const TRule*, std::unordered_set<bucle::lex::TokenId>>
compute_follow_sets(const TRule* startRule, const FirstTables& tables);

/// Map grammar placeholders to the lexer builtins they match at parse time so a
/// predicted token compares equal to `peek().id`:
///   TK_IDENT_PLACEHOLDER -> TK_IDENTIFIER, TK_NUM_PLACEHOLDER -> TK_NUMBER,
///   TK_STRING_PLACEHOLDER -> TK_STRING. Everything else passes through.
bucle::lex::TokenId map_placeholder_to_builtin(bucle::lex::TokenId id) noexcept;

// -----------------------------------------------------------------------------
// Words a name follows (SYNERR-8)
// -----------------------------------------------------------------------------

/// True iff the element after `terminal` in its sequence can begin only with an
/// identifier, never with anything else and never empty: the `ref` of
/// `'ref' <ident>`, a word a name follows rather than one that starts a
/// construct of its own. False at the end of a rule, where the follower is not
/// local. Both parsers ask this of the same graph, so they agree on it.
bool terminal_leads_name(const FirstTables& tables, const TNode* terminal);

// -----------------------------------------------------------------------------
// Terminal spellings (for the "expected one of {…}" message)
// -----------------------------------------------------------------------------

/// Build a stable id -> display-spelling map from every terminal reachable from
/// `startRule` (quoted lexeme, e.g. `'let'`), plus the lexer builtins
/// (`<identifier>`, `<number>`, `<string>`, `<newline>`). Both parsers build this
/// from the same grammar, so the rendered message text is identical.
std::unordered_map<bucle::lex::TokenId, std::string>
build_terminal_spellings(const TRule* startRule);

// -----------------------------------------------------------------------------
// Predictive-dispatch plan for a `predict` fork
// -----------------------------------------------------------------------------

/// One branch of a predictive fork.
struct PredictBranch {
    const TNode* head = nullptr;                 ///< branch sequence head node
    std::vector<bucle::lex::TokenId> first;      ///< per-branch FIRST, builtin-mapped, sorted, unique
    std::vector<unsigned char> leadsName;        ///< parallel to `first`: 1 iff every terminal that
                                                 ///< begins the branch with the token leads a name
};

/// Resolved predictive-dispatch plan for a `predict` sentinel node.
struct PredictPlan {
    bool isLL1 = false;            ///< true iff branches are pairwise FIRST-disjoint with ≤1 ε-branch
    std::vector<PredictBranch> branches; ///< source order: predict->next, then predict->alt chain
    int  epsilonBranch = -1;       ///< index of the single ε-accepting branch, or -1
    std::vector<bucle::lex::TokenId> unionTokens; ///< sorted union of all branch FIRSTs (builtin-mapped)
    std::string expectedOneOf;     ///< rendered "'a', 'b', …" for the diagnostic (empty if !isLL1)
};

/// Analyze the fork headed by a `predict` sentinel node (terminalId == TK_PREDICT).
/// Branches are `predictNode->next` followed by the `predictNode->alt` chain. When
/// the branches' FIRST sets are not pairwise disjoint (or more than one accepts ε)
/// the plan is returned with `isLL1 == false` and the caller falls back to plain
/// backtracking. `spellings` is the map from `build_terminal_spellings`.
PredictPlan analyze_predict_fork(const TNode* predictNode,
                                 const FirstTables& tables,
                                 const std::unordered_map<bucle::lex::TokenId, std::string>& spellings);

// BUCLE/PARSER-2: the dispatch plan of a Fork node (TNode::isFork). Its branches
// are the Fork's forkBranches in order, each with the FIRST of the branch it
// enters, own alt chain included. `epsilonBranch` is the Fork's default, taken
// when no other branch's FIRST holds the next token; it takes part in no token
// match. Branches may overlap: the first in order wins, so `isLL1` only reports
// whether the choice is deterministic. `expectedOneOf` is always rendered, from
// the branches that take part in matching.
PredictPlan analyze_fork(const TNode* forkNode,
                         const FirstTables& tables,
                         const std::unordered_map<bucle::lex::TokenId, std::string>& spellings);

} // namespace bucle::syntax

#endif // BUCLE_SYNTAX_PREDICT_DISPATCH_HPP
