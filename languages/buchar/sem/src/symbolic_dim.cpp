// =============================================
// File: languages\buchar\sem\src\symbolic_dim.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_dim.hpp>

#include <algorithm>
#include <string>
#include <unordered_set>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// `name`, `name^3`, `name^(1/2)`. Shared by all three renderers so an exponent
// cannot be spelled two different ways in two different diagnostics.
void appendFactor(std::string& out, const std::string& name,
                  ::bucle::sem::Rational e) {
    out += name;
    if (e == ::bucle::sem::Rational(1)) return;
    if (e.is_integer()) out += '^' + std::to_string(e.num);
    else                out += "^(" + e.to_string() + ')';
}

} // namespace

std::string dimStr(const DimVector& v) {
    if (v.empty()) return "dimensionless";
    std::string s;
    for (const auto& [k, e] : v) {
        if (!s.empty()) s += '*';
        appendFactor(s, k, e);
    }
    return "quantity[" + s + "]";
}

std::string dimStrDisplay(const DimVector& v) {
    if (v.empty()) return "dimensionless";
    std::string s;
    for (const auto& [k, e] : v) {
        if (!s.empty()) s += ' ';
        appendFactor(s, k, e);
    }
    return s;
}

std::string dimStrFormal(const DimVector& v) {
    if (v.empty()) return "dimensionless";

    // Negative exponents move below a solidus rather than being printed as
    // `dim(x)^-1`, because the point of this spelling is that the programmer can
    // paste it back into `@dimcheck` as a relation, and `dim(U) / dim(x)` is how
    // they would have written it.
    std::string num;
    std::string den;
    for (const auto& [k, e] : v) {
        const bool negative = e.num < 0;
        std::string& side = negative ? den : num;
        if (!side.empty()) side += " * ";
        appendFactor(side, "dim(" + k + ")", negative ? -e : e);
    }

    if (den.empty()) return num;
    if (num.empty()) num = "1";
    return num + " / " + den;
}

const std::unordered_set<std::string>& mathFnsRequiringDimensionless() {
    static const std::unordered_set<std::string> s = {
        "sin", "cos", "tan", "asin", "acos", "atan", "atan2",
        "exp", "ln", "log", "log2", "log10",
        // expm1(x) is exp(x)-1 and log1p(x) is ln(1+x): both add a bare 1 to a
        // dimensioned argument, so they are no more dimensionally admissible
        // than the functions they abbreviate.
        "expm1", "log1p"
    };
    return s;
}

// ── DimRelations ─────────────────────────────────────────────────────────────

DimVector DimRelations::reduce(const DimVector& v) const {
    DimVector r = v;
    // One pass is exact because `rows_` is kept in REDUCED row-echelon form: a
    // row's pivot key occurs in no other row, so subtracting one row can never
    // reintroduce another's pivot. `add` below is what maintains that.
    for (const auto& row : rows_) {
        const auto it = r.find(row.begin()->first);
        if (it == r.end()) continue;
        r = dimDiv(r, dimPow(row, it->second));
    }
    return r;
}

void DimRelations::add(const DimVector& v) {
    const DimVector residual = reduce(v);
    // Already implied by what is here. Declaring a redundant axiom is allowed
    // and costs nothing — the programmer stating a relation twice, or stating
    // one the body already forced, is not an error worth raising.
    if (residual.empty()) return;

    // Normalise so the pivot carries exponent 1. The pivot is the SMALLEST key,
    // because `DimVector` is an ordered map and taking `begin()` makes the
    // choice deterministic. That matters beyond tidiness: both compilation modes
    // must emit byte-identical diagnostics (P6), and a pivot chosen by insertion
    // order or by hash would differ between them.
    const DimVector row = dimPow(residual,
                                 ::bucle::sem::Rational(1) / residual.begin()->second);
    const std::string pivot = row.begin()->first;

    // Eliminate the new pivot from every existing row, which is what keeps the
    // form REDUCED rather than merely echelon, and what lets `reduce` above be a
    // single pass.
    for (DimVector& existing : rows_) {
        const auto it = existing.find(pivot);
        if (it == existing.end()) continue;
        existing = dimDiv(existing, dimPow(row, it->second));
    }

    rows_.push_back(row);
    std::sort(rows_.begin(), rows_.end(),
              [](const DimVector& a, const DimVector& b) {
                  return a.begin()->first < b.begin()->first;
              });
}

} // namespace bucle::langs::buchar::symbolic
