// =============================================
// File: languages\buchar\sem\src\symbolic_dim.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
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
    // BUCHAR/2-8 (DG-2-8-A): `*`, the separator `print`, `rebase` and the
    // diagnostics already used, so one quantity carries one unit spelling.
    std::string s;
    for (const auto& [k, e] : v) {
        if (!s.empty()) s += '*';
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

// Every name here takes ONE argument and that argument must be dimensionless.
// Both halves of that sentence are load-bearing, and BUCHAR/9-1 made them true:
// the set was written by DIM6 from the mathematical class rather than from the
// callable vocabulary, so it spent its first three phases naming functions no
// call site could reach - `log`, `log2` and `atan2` each answered `is not
// callable` while appearing to be checked. 9-1 bound `log2`, dropped `log` as a
// name BUCHAR does not need beside `ln` and `log10`, and moved `atan2` OUT, to
// the equal-dimension rule below. What remains is exactly the twelve callable
// one-argument functions, so a reader can take the set's name literally.
const std::unordered_set<std::string>& mathFnsRequiringDimensionless() {
    static const std::unordered_set<std::string> s = {
        "sin", "cos", "tan", "asin", "acos", "atan",
        "exp", "ln", "log2", "log10",
        // expm1(x) is exp(x)-1 and log1p(x) is ln(1+x): both add a bare 1 to a
        // dimensioned argument, so they are no more dimensionally admissible
        // than the functions they abbreviate.
        "expm1", "log1p"
    };
    return s;
}

// `atan2(y, x)` is the one checked function whose arguments may carry a
// dimension, and the reason is that they are not two arguments dimensionally -
// they are a ratio. Only y / x has to cancel, so two lengths are admissible and
// the angle that comes back is dimensionless whatever they were. Requiring each
// argument to be dimensionless instead would refuse the very case the function
// exists for: the quadrant-correct angle of a 2-D vector, whose components are
// as dimensioned as any other measurement.
//
// This is `abs`, `min` and `max`'s contract, which both modes already carry, and
// it differs from theirs in the result only: they return their operands'
// dimension, atan2 returns none.
bool mathFnRequiresEqualDimensions(const std::string& name) {
    return name == "atan2";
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
