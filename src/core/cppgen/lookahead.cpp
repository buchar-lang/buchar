// =============================================
// File: src/core/cppgen/lookahead.cpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#include <buchar/cppgen/lookahead.hpp>

#include <algorithm>
#include <sstream>

namespace buchar::cppgen {

// -----------------------------------------------------------------------------
// Placeholder ↔ builtin mapping
// -----------------------------------------------------------------------------

lex::TokenId map_placeholder_to_builtin(lex::TokenId id) noexcept {
    using namespace buchar;
    if (id == syntax::TK_IDENT_PLACEHOLDER) return lex::TK_IDENTIFIER;
    if (id == syntax::TK_NUM_PLACEHOLDER)   return lex::TK_NUMBER;
    // TK_EMPTY is epsilon; it should NOT appear in tokens set (tracked via flag)
    return id;
}

// -----------------------------------------------------------------------------
// Predict building
// -----------------------------------------------------------------------------

Predict predict_for_node(const syntax::TNode* n, const FirstTables& f) {
    Predict p;
    if (!n) { p.acceptsEpsilon = true; return p; } // FIRST(null)={ε}
    auto it = f.nodeFirst.find(n);
    if (it != f.nodeFirst.end()) {
        const FirstSet& fs = it->second;
        p.tokens = fs.tokens;
        p.acceptsEpsilon = fs.hasEpsilon;
    }
    return p;
}

Predict normalize_predict_for_lookahead(const Predict& p) {
    Predict out;
    out.acceptsEpsilon = p.acceptsEpsilon;

    // Map placeholders to builtins; drop any syntax-only sentinels if they appear
    for (auto id : p.tokens) {
        if (id == syntax::TK_EMPTY) continue; // defensive
        out.tokens.insert(map_placeholder_to_builtin(id));
    }

    // If mapping caused duplicates (e.g., TK_IDENT_PLACEHOLDER and TK_IDENTIFIER),
    // unordered_set has already deduplicated them.
    return out;
}

std::vector<lex::TokenId>
predict_tokens_sorted(const Predict& p, const syntax::TerminalCatalog* catalog) {
    // Copy to vector
    std::vector<lex::TokenId> v;
    v.reserve(p.tokens.size());
    for (auto id : p.tokens) v.push_back(id);

    if (v.empty()) return v;

    if (!catalog) {
        std::sort(v.begin(), v.end());
        v.erase(std::unique(v.begin(), v.end()), v.end());
        return v;
    }

    // Build id -> order index map from catalog
    std::unordered_map<lex::TokenId, std::size_t> order;
    order.reserve(catalog->size());
    std::size_t idx = 0;
    for (const auto& rec : catalog->list()) {
        order.emplace(rec.id, idx++);
    }

    std::sort(v.begin(), v.end(), [&](lex::TokenId a, lex::TokenId b){
        auto ia = order.find(a), ib = order.find(b);
        const bool ha = (ia != order.end());
        const bool hb = (ib != order.end());
        if (ha && hb) return ia->second < ib->second;
        if (ha != hb) return ha; // known ids first
        return a < b;            // numeric tie-breaker
    });

    v.erase(std::unique(v.begin(), v.end()), v.end());
    return v;
}

std::vector<AltPlan> plan_alternatives(const syntax::TNode* n, const FirstTables& f) {
    std::vector<AltPlan> plans;
    const syntax::TNode* a = n;
    while (a) {
        AltPlan ap;
        ap.start = a;
        ap.predict = predict_for_node(a, f);
        plans.push_back(std::move(ap));
        a = a->altNode.get();
    }
    return plans;
}

// -----------------------------------------------------------------------------
// Guard emission
// -----------------------------------------------------------------------------

// Helper: resolve a displayable/symbolic token for code emission.
// Prefer catalog canonical names for terminals. For lexer builtins, we return
// numeric literal by default; your emitter can remap to a known macro if desired.
static std::string token_symbol(lex::TokenId id, const syntax::TerminalCatalog* catalog) {
    // Catalog covers only grammar-fixed terminals; builtins may not be there.
    if (catalog) {
        if (const auto* rec = catalog->findById(id)) {
            if (!rec->canonicalName.empty()) return rec->canonicalName; // e.g., TOK_PLUS
        }
    }
    // Builtins or unknown: fall back to the numeric id literal
    return std::to_string(id);
}

std::string make_if_guard_expr(const Predict& normalizedPredict,
                               std::string_view lookaheadExpr,
                               const syntax::TerminalCatalog* catalog)
{
    // Expect normalizedPredict: placeholders mapped to builtins, no TK_EMPTY in tokens
    if (normalizedPredict.tokens.empty()) {
        return normalizedPredict.acceptsEpsilon ? "true" : "false";
    }

    // Deterministic order
    Predict tmp = normalizedPredict; // copy for sorting without mutating caller
    std::vector<lex::TokenId> ids = predict_tokens_sorted(tmp, catalog);

    std::ostringstream oss;
    oss << "(";
    for (std::size_t i = 0; i < ids.size(); ++i) {
        if (i) oss << " || ";
        oss << lookaheadExpr << " == " << token_symbol(ids[i], catalog);
    }
    oss << ")";
    return oss.str();
}

} // namespace buchar::cppgen
