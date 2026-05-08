// =============================================
// File: include\bucle\cppgen\first_sets.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_FIRST_SETS_HPP
#define BUCLE_CPPGEN_FIRST_SETS_HPP

#include <unordered_map>
#include <unordered_set>

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>   // lex::TokenId
#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp> // syntax::TNode / TRule / PRule

namespace bucle::cppgen {

/// FIRST set for a grammar element: a set of terminal TokenIds and an ε flag.
struct FirstSet {
    std::unordered_set<lex::TokenId> tokens; ///< Terminals that can appear first
    bool hasEpsilon = false;                  ///< True if ε (empty) is possible
};

/// All FIRST sets computed for a reachable subgraph from the start rule.
/// - nodeFirst maps individual NFA-like TNodes to FIRST(node)
/// - ruleFirst maps TRules (by address) to FIRST(rule body)
struct FirstTables {
    std::unordered_map<const syntax::TNode*, FirstSet> nodeFirst;
    std::unordered_map<const syntax::TRule*, FirstSet> ruleFirst;
};

/// Compute FIRST tables (including ε) for all nodes and rules reachable
/// from the provided start rule. Works directly on the NFA-like graph
/// produced by SyntaxParser (TNode/TRule).
///
/// Semantics:
///   - FIRST(terminal t) = { t }
///   - FIRST(ε)          = { ε }
///   - FIRST(X R)        = FIRST(X) \ {ε} ∪ (ε∈FIRST(X) ? FIRST(R) : ∅)
///   - FIRST(A | B)      = FIRST(A) ∪ FIRST(B)
///
/// Notes:
///   - Placeholders such as TK_IDENT_PLACEHOLDER / TK_NUM_PLACEHOLDER
///     appear in the token set as-is. If later you need to treat them
///     as equivalent to lexer builtins (TK_IDENTIFIER / TK_NUMBER),
///     do so at emission-time (like idsEquivalent in dynamic parser).
FirstTables compute_first_tables(const syntax::PRule& startRule);

/// Lookup helpers (return an empty FIRST set reference if missing).
const FirstSet& first_of_node(const FirstTables& t, const syntax::TNode* n);
const FirstSet& first_of_rule(const FirstTables& t, const syntax::TRule* r);

} // namespace bucle::cppgen

#endif // BUCLE_CPPGEN_FIRST_SETS_HPP
