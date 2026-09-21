// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_ops.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_OPS_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_OPS_HPP

#include <cstddef>
#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// Symbolic operator signature table.
//
// The grammar knows exactly one symbolic form — `@name[params](operands)` — and
// nothing about any individual operator. This table is the sole authority on
// what an operator *is*: how many operands it takes, which parameter keys it
// accepts, and how each key must be bound. Adding an operator is a row here.
//
// Kept deliberately as plain C++ data rather than a generated JSON package: the
// operator set is still moving, and a static table costs no generator, no
// submit-index record, and no dynamic/hardcoded divergence — both modes compile
// against the same array.
// ─────────────────────────────────────────────────────────────────────────────

// How a parameter's value is attached to its key, mirroring the grammar's
// `binder` scalar. Meaning is uniform across every operator:
//   None  — bare key, no value            @d[x]
//   Eq    — key bound to a VALUE          @substitute[x = a]
//   Colon — key bound to a COUNT/modifier @d[x:2]
enum class Binder {
    None,
    Eq,
    Colon
};

// What binders a slot will accept. AnyOf lets `@d[x]` and `@d[x:2]` share one
// slot without duplicating the row.
enum class BinderRule {
    RequireNone,      // bare key only
    RequireEq,        // '=' only
    RequireColon,     // ':' only
    NoneOrColon,      // bare key or ':' (an optional count)
    NoneOrEq          // bare key or '=' (an optional value)
};

// Whether a slot's value may be a closed range (`a..b`).
enum class RangeRule {
    Forbidden,
    Allowed,
    Required
};

// Some named parameters are compile-time enums rather than arbitrary BUCHAR
// expressions. An empty vector accepts any value shape; otherwise the value
// must be an IdentifierASTNode whose spelling occurs in this vector.
struct ParamSlot {
    // Empty name = a positional slot: any key the user writes is accepted and
    // the key itself is the payload (the differentiation variable in `@d[x]`,
    // the unknown in `@solve[x, y]`). A non-empty name must be matched exactly.
    std::string name;
    BinderRule  binder = BinderRule::RequireNone;
    RangeRule   range  = RangeRule::Forbidden;
    bool        required = false;
    // A repeatable slot may appear more than once, in order. This is what makes
    // mixed partials (`@d[x:2, y:3]`) expressible with no extra grammar.
    bool        repeatable = false;
    std::vector<std::string> identifierEnumValues;
};

// Symbolic evaluators return AST-independent values. The bridge uses this
// contract to decide where and as which ordinary AST family a result may be
// materialized.
enum class ResultDomain {
    ValueExpression,
    TypeExpression,
    // Produces nothing at all. The operator is invoked for its compile-time
    // effect and the node is then erased rather than replaced, so it is the one
    // domain for which materializing no AST is success rather than failure.
    Effect
};

enum class ResultRule {
    AlgebraicExpression,
    StringValue,
    DimensionType,
    VoidEffect
};

struct ResultContract {
    ResultDomain domain = ResultDomain::ValueExpression;
    ResultRule rule = ResultRule::AlgebraicExpression;
};

// Where an operator may stand. This is deliberately separate from the result
// contract: `@snapshot` and `@save` do the same work and differ only in whether
// they keep the result, so what distinguishes them is position, not domain.
//
//   Anywhere      — the ordinary case; no position rule at all
//   StatementOnly — produces no value, so only a statement of its own makes
//                   sense (`@log`, `@save`)
//   ValueOnly     — produces a value that a statement slot would discard, and
//                   for an operator with a side effect that discard is a
//                   silent mistake worth naming (`@snapshot`)
//
// A `StatementOnly`/`ValueOnly` pair that share an implementation can name each
// other as the repair, which is what makes the split discoverable rather than a
// second spelling to memorise.
enum class Placement {
    Anywhere,
    StatementOnly,
    ValueOnly
};

struct OperatorSig {
    std::string            name;
    std::size_t            minOperands = 1;
    std::size_t            maxOperands = 1;
    std::vector<ParamSlot> slots;
    ResultContract         result;
    Placement              placement = Placement::Anywhere;
    // The operator to suggest when this one stands in the wrong position: the
    // other half of a snapshot/save-style pair. Empty when there is none.
    std::string            placementSibling;
    // Human-readable one-liner used by diagnostics.
    std::string            summary;
};

// Look up an operator by the name captured after '@'. Returns nullptr when the
// operator is unknown.
const OperatorSig* findOperator(const std::string& name);

// Every registered operator name, in table order. Used to suggest alternatives
// in the "unknown symbolic operator" diagnostic.
const std::vector<OperatorSig>& allOperators();

// Nearest known operator name by edit distance, for "did you mean ...?".
// Returns an empty string when nothing is close enough to be worth suggesting.
std::string closestOperatorName(const std::string& name);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_OPS_HPP
