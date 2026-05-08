// =============================================
// File: include\bucle\cppgen\lookahead.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CPPGEN_LOOKAHEAD_HPP
#define BUCLE_CPPGEN_LOOKAHEAD_HPP

#include <string>
#include <string_view>
#include <vector>
#include <unordered_set>
#include <unordered_map>

#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>      // lex::TokenId
#include <bucle/compiler/frontend/syntax/syntax_kernel.hpp>    // syntax::TNode/TRule/PRule (+ syntax_specs.hpp via include)
#include <bucle/compiler/frontend/syntax/terminal_catalog.hpp> // TerminalCatalog (for stable token ordering/names)

#include <bucle/gen/first_sets.hpp>       // FirstTables / FirstSet

namespace bucle::cppgen {

/// Prediction set for an alternative/sequence head in LL-style lookahead.
struct Predict {
    std::unordered_set<lex::TokenId> tokens;  ///< Terminals that may start this branch
    bool acceptsEpsilon = false;              ///< True if branch can match ε (empty)

    bool epsilonOnly() const noexcept { return acceptsEpsilon && tokens.empty(); }
    bool empty() const noexcept { return tokens.empty() && !acceptsEpsilon; }
};

/// One planned alternative starting at `start` with its prediction set.
struct AltPlan {
    const syntax::TNode* start = nullptr;
    Predict predict;
};

/// Map grammar placeholders to lexer builtins for lookahead guards.
///   TK_IDENT_PLACEHOLDER -> TK_IDENTIFIER
///   TK_NUM_PLACEHOLDER   -> TK_NUMBER
/// Others (incl. real terminals) pass through unchanged.
lex::TokenId map_placeholder_to_builtin(lex::TokenId id) noexcept;

/// Build a Predict from FIRST(node).
/// - Copies FIRST(node).tokens into Predict.tokens
/// - Predict.acceptsEpsilon = FIRST(node).hasEpsilon
Predict predict_for_node(const syntax::TNode* n, const FirstTables& f);

/// Convenience: normalize a Predict for code-lexer lookahead by mapping
/// placeholders (#/$) to the corresponding lexer builtins (identifier/number),
/// deduplicating, and removing any syntax-only sentinels that shouldn't guard.
Predict normalize_predict_for_lookahead(const Predict& p);

/// Produce a deterministic, human/stable ordering of TokenIds for code
/// generation. If a TerminalCatalog is provided, order tokens by the catalog's
/// first-seen order; otherwise sort numerically. Unknown ids fall back to
/// numeric ordering at the end.
std::vector<lex::TokenId>
predict_tokens_sorted(const Predict& p, const syntax::TerminalCatalog* catalog);

/// Plan all alternatives starting at the given node: n, n->altNode, ...
/// Each plan carries its own Predict (not normalized). You usually want to
/// normalize before emitting guards.
std::vector<AltPlan> plan_alternatives(const syntax::TNode* n, const FirstTables& f);

/// Emit a compact boolean expression for guarding an alternative using a
/// single-token lookahead expression (e.g., "peek().id").
/// - If the normalized token set is empty:
///     * returns "true" if epsilonOnly()  (use as an `else` or final guard)
///     * returns "false" otherwise (dead branch)
/// - Otherwise returns "(LA == TOK_A || LA == TOK_B ...)" (parenthesized).
///
/// NOTE: This produces only the boolean expression. You decide whether to place
/// it in an `if (...)` or fold epsilon-only branches into a final `else`.
std::string make_if_guard_expr(const Predict& normalizedPredict,
                               std::string_view lookaheadExpr,
                               const syntax::TerminalCatalog* catalog);

} // namespace bucle::cppgen

#endif // BUCLE_CPPGEN_LOOKAHEAD_HPP
