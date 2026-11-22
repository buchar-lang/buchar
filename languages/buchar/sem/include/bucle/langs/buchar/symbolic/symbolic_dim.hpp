// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_dim.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_DIM_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_DIM_HPP

#include <bucle/compiler/sem/rational.hpp>

#include <map>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// The dimension algebra, shared by the two things in BUCHAR that reason about
// dimensions (BUCHAR/3-2O).
//
// A dimension is a vector of RATIONAL EXPONENTS over a basis of names — a point
// in a Q-vector space, equivalently an element of the free abelian group on
// those names. Nothing here knows or cares what the names mean, and that is the
// whole reason this unit exists rather than living in `json_hooks.cpp`:
//
//   * the CONCRETE basis is base-dimension names (`meter`, `second`), which is
//     what `json_hooks.cpp` checks a materialization site against;
//   * the FORMAL basis is a `derive`'s own formals (`U`, `x`, `p`), which is
//     what `@dimcheck` checks a recipe against, with no unit system in sight.
//
// The operations are identical in both, because multiplying quantities adds
// exponents whatever the exponents count. Only the basis differs.
//
// Exponents are exact `Rational`, never `double`: `x^(1/3)` on a volume is
// ordinary physics, and a floating-point slip in an exactness check produces a
// false OK, which is the one failure a checker may not have.
// ─────────────────────────────────────────────────────────────────────────────

using DimVector = std::map<std::string, ::bucle::sem::Rational>;

// A key whose exponent reaches zero is ERASED rather than stored as zero. The
// representation is therefore canonical, which is what lets `dimEq` be plain
// map comparison and what makes "is this the zero vector" the same question as
// "is this map empty".
inline DimVector dimMul(const DimVector& a, const DimVector& b) {
    DimVector r = a;
    for (const auto& [k, v] : b) {
        r[k] = r[k] + v;
        if (r[k].is_zero()) r.erase(k);
    }
    return r;
}

inline DimVector dimDiv(const DimVector& a, const DimVector& b) {
    DimVector r = a;
    for (const auto& [k, v] : b) {
        r[k] = r[k] - v;
        if (r[k].is_zero()) r.erase(k);
    }
    return r;
}

inline DimVector dimPow(const DimVector& v, ::bucle::sem::Rational r) {
    DimVector result;
    for (const auto& [k, e] : v) {
        ::bucle::sem::Rational ne = e * r;
        if (!ne.is_zero()) result[k] = ne;
    }
    return result;
}

inline bool dimEq(const DimVector& a, const DimVector& b) { return a == b; }

inline bool dimIsZero(const DimVector& a) { return a.empty(); }

// `quantity[meter*second^-2]` — the concrete-basis spelling, used in
// materialization diagnostics.
std::string dimStr(const DimVector& v);

// `kilogram*meter^2*second^-2` — the base-unit formula with no wrapper: the
// unit label of a quantity whose vector no `dim` names, and `.baseunit`.
std::string dimStrDisplay(const DimVector& v);

// `dim(U) / dim(x)^2` — the FORMAL-basis spelling. Written in terms of `dim(n)`
// because the names are a recipe's formals rather than units, and a reader who
// sees `U * x^-2` there would reasonably think it were a value expression.
// Negative exponents move below the solidus so the result reads as the relation
// a programmer would write back into `@dimcheck`.
std::string dimStrFormal(const DimVector& v);

// Transcendental, exponential and logarithmic builtins whose SINGLE argument
// must be dimensionless. Shared for the same reason the algebra is: the concrete
// check at a materialization site and `@dimcheck`'s formal check over a recipe
// must agree about which functions carry the rule, and a second hand-kept list
// would be a second thing to forget. Every member is callable and takes exactly
// one argument; BUCHAR/9-1's comment at the definition says why that was worth
// stating and what it had to remove to make it true.
const std::unordered_set<std::string>& mathFnsRequiringDimensionless();

// Builtins whose arguments must agree with each other rather than each be
// dimensionless, because what has to cancel is their ratio. `atan2` alone, and
// the definition says why it cannot sit in the set above. Split rather than
// folded into that set because the two rules differ in what they check, what
// they report, and what result dimension they leave behind.
bool mathFnRequiresEqualDimensions(const std::string& name);

// ─────────────────────────────────────────────────────────────────────────────
// Relations, and deciding whether one is implied by others.
//
// A relation is "this vector is zero", so a set of relations is a homogeneous
// linear system and the relations it IMPLIES are the span of its rows. Deciding
// an implication is therefore membership in that span: reduce the candidate by
// the row-echelon basis and test for the zero vector.
//
// This is the checking direction and only ever that. INFERRING a dimensional
// signature from code is unification in an abelian group (Kennedy's F# design)
// and is deliberately not here — see `docs/references/phases/buchar-3-2.md`.
// ─────────────────────────────────────────────────────────────────────────────
class DimRelations {
public:
    // Add the relation `v == 0`. A row that is already implied costs nothing and
    // is silently absorbed, so declaring a redundant axiom is not an error.
    void add(const DimVector& v);

    // The residual of `v` modulo the accumulated relations: the zero vector
    // exactly when `v == 0` follows from them. A non-zero residual is what the
    // diagnostic reports, because it names the discrepancy rather than merely
    // announcing one.
    DimVector reduce(const DimVector& v) const;

    // Does `v == 0` follow?
    bool implies(const DimVector& v) const { return reduce(v).empty(); }

    bool empty() const { return rows_.empty(); }

private:
    // Row-echelon form. Each row is normalised so that its pivot key — the
    // smallest key present, `std::map` being ordered — carries exponent 1, which
    // makes reduction a single subtraction per row and keeps the basis
    // deterministic. Determinism is not cosmetic here: both compilation modes
    // must produce byte-identical diagnostics (P6), so an ordering that depended
    // on insertion or on pointers would be a parity defect.
    std::vector<DimVector> rows_;
};

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_DIM_HPP
