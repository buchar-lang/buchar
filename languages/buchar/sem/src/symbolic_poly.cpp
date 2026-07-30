// =============================================
// File: languages\buchar\sem\src\symbolic_poly.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_poly.hpp>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <map>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// Budget. Expansion is exponential in the worst case — `(a+b+c)^12` is 91
// monomials, `(a+b+c+d)^12` is 455 — and a compile-time operator must not turn
// a typo into an unbounded compile. Exceeding either limit makes the offending
// subexpression an atom, which keeps the answer equal to the input and merely
// stops normalising inside it.
constexpr std::size_t kMaxMonomials     = 512;
constexpr double      kMaxExpandExponent = 12.0;

// Cost weights. Only their order matters, not their absolute size: a libm call
// must outweigh several multiplies, and a division must outweigh a multiply.
constexpr int kCallCost = 10;
constexpr int kPowCost  = 10;
constexpr int kDivCost  = 3;

// A power is cheap to inline as repeated multiplication only for a small integer
// exponent; beyond that the back end emits a pow() call and the exponent stops
// mattering.
constexpr double kMaxInlinePower = 4.0;

bool isIntegerValue(double v) {
    return std::isfinite(v) && v == std::floor(v);
}

Poly toPolyImpl(const TermPtr& t);

// ── Poly primitives ──────────────────────────────────────────────────────────

Poly numberPoly(double v) {
    Poly p;
    if (v != 0.0) p.terms.emplace(Monomial{}, v);
    return p;
}

// The one place cancellation happens: a coefficient that reaches zero is erased
// rather than stored, so a monomial that cancels leaves the sum entirely instead
// of surviving as a `0 * x` a later pass would have to recognise.
void addInto(Poly& p, const Monomial& m, double c) {
    if (c == 0.0) return;
    const auto it = p.terms.find(m);
    if (it == p.terms.end()) {
        p.terms.emplace(m, c);
        return;
    }
    it->second += c;
    if (it->second == 0.0) p.terms.erase(it);
}

// Exponents of a shared atom add, and a total of zero erases the atom — the same
// rule simplifyMul applies to like bases, applied here to a canonical key.
Monomial multiplyMonomials(const Monomial& a, const Monomial& b) {
    Monomial out = a;
    for (const auto& [atom, exponent] : b) {
        const auto it = out.find(atom);
        if (it == out.end()) {
            out.emplace(atom, exponent);
            continue;
        }
        it->second += exponent;
        if (it->second == 0.0) out.erase(it);
    }
    return out;
}

// False when the product would exceed the budget, leaving `out` untouched.
bool multiplyPolys(const Poly& a, const Poly& b, Poly& out) {
    if (a.terms.size() * b.terms.size() > kMaxMonomials) return false;
    Poly acc;
    for (const auto& [ma, ca] : a.terms)
        for (const auto& [mb, cb] : b.terms)
            addInto(acc, multiplyMonomials(ma, mb), ca * cb);
    out = std::move(acc);
    return true;
}

// ── Atoms ────────────────────────────────────────────────────────────────────

// The opaque factor standing for `t`. Its own structure is preserved — that is
// what makes it opaque — but its subexpressions are canonicalised, so that
// `sin(x + x)` and `sin(2 * x)` produce the same key and can therefore cancel.
// Recursion terminates because only strictly smaller subterms are handed back to
// canonicalForm; the atom itself is never re-entered.
//
// There is no opt-out. A `@expand` that left call arguments as written was
// implemented here and removed: simplify() has normalised them since 3-1 and
// fromPoly ends with simplify(), so the option changed nothing observable.
TermPtr atomTermFor(const TermPtr& t) {
    switch (t->kind) {
        case TermKind::Call: {
            std::vector<TermPtr> args;
            args.reserve(t->args.size());
            for (const auto& a : t->args) args.push_back(canonicalForm(a));
            return makeCall(t->name, std::move(args));
        }
        case TermKind::Pow:
            return makePow(canonicalForm(t->args[0]), canonicalForm(t->args[1]));
        case TermKind::Num:
        case TermKind::Sym:
        case TermKind::Add:
        case TermKind::Mul:
            break;
    }
    // A Sym is already atomic. An Add or Mul reaches here only as a budget
    // fallback, where preserving the subtree verbatim is the whole point.
    return t;
}

Poly atomPoly(const TermPtr& raw) {
    const TermPtr term = atomTermFor(raw);
    Poly p;
    p.terms.emplace(Monomial{ { Atom{ term, canonicalKey(term) }, 1.0 } }, 1.0);
    return p;
}

// ── Powers ───────────────────────────────────────────────────────────────────

// Raise a single-monomial polynomial. Licensed only where simplify() would
// already have distributed the same power, so the polynomial view inherits its
// domain assumptions rather than widening them:
//   - an integer exponent distributes over a product (simplifyPow's `(a*b)^n`);
//   - a fractional exponent applies only to a lone atom with unit coefficient,
//     which is exactly simplifyPow's `(b^p)^q → b^(p*q)`.
// `(2*x)^0.5` satisfies neither and stays an atom.
bool raiseMonomial(const Monomial& m, double coeff, double n, Poly& out) {
    const bool licensed = isIntegerValue(n)
                       || (m.size() <= 1 && coeff == 1.0);
    if (!licensed) return false;

    Monomial scaled;
    for (const auto& [atom, exponent] : m) {
        const double e = exponent * n;
        if (e != 0.0) scaled.emplace(atom, e);
    }
    Poly p;
    addInto(p, scaled, std::pow(coeff, n));
    out = std::move(p);
    return true;
}

Poly powerPoly(const TermPtr& t) {
    const TermPtr& base = t->args[0];
    const TermPtr& exponent = t->args[1];

    // A symbolic exponent puts the whole power outside the polynomial view.
    if (exponent->kind != TermKind::Num) return atomPoly(t);
    const double n = exponent->number;

    // Matching simplifyPow, which does not ask whether the base could be zero.
    if (n == 0.0) return numberPoly(1.0);

    const Poly bp = toPolyImpl(base);

    if (bp.terms.empty()) {                          // the base is zero
        if (n > 0.0) return {};                      // 0^n = 0
        return atomPoly(t);                 // 0^-n: leave it alone
    }

    if (bp.terms.size() == 1) {
        const auto& [m, coeff] = *bp.terms.begin();
        Poly raised;
        if (raiseMonomial(m, coeff, n, raised)) return raised;
        return atomPoly(t);
    }

    // A genuine sum. Expanding is what makes cancellation decidable, so it is
    // done for any exponent the budget allows and refused — as an atom — beyond.
    if (!isIntegerValue(n) || n < 0.0 || n > kMaxExpandExponent)
        return atomPoly(t);

    Poly acc = numberPoly(1.0);
    for (int i = 0; i < static_cast<int>(n); ++i) {
        Poly next;
        if (!multiplyPolys(acc, bp, next)) return atomPoly(t);
        acc = std::move(next);
    }
    return acc;
}

// ── Conversion ───────────────────────────────────────────────────────────────

Poly toPolyImpl(const TermPtr& t) {
    if (!t) return {};
    switch (t->kind) {
        case TermKind::Num:
            return numberPoly(t->number);

        case TermKind::Sym:
        case TermKind::Call:
            return atomPoly(t);

        case TermKind::Add: {
            Poly acc;
            for (const auto& a : t->args) {
                const Poly sub = toPolyImpl(a);
                if (acc.terms.size() + sub.terms.size() > kMaxMonomials)
                    return atomPoly(t);
                for (const auto& [m, c] : sub.terms) addInto(acc, m, c);
            }
            return acc;
        }

        case TermKind::Mul: {
            Poly acc = numberPoly(1.0);
            for (const auto& a : t->args) {
                Poly next;
                if (!multiplyPolys(acc, toPolyImpl(a), next))
                    return atomPoly(t);
                acc = std::move(next);
            }
            return acc;
        }

        case TermKind::Pow:
            return powerPoly(t);
    }
    return {};
}

// The atom standing for a named free symbol, used to ask a monomial what power
// of `x` it carries. Built through canonicalKey rather than by spelling the key
// out, so the encoding stays one function's business.
Atom symbolAtom(const std::string& name) {
    const TermPtr s = makeSym(name);
    return Atom{ s, canonicalKey(s) };
}

double exponentOf(const Monomial& m, const Atom& atom) {
    const auto it = m.find(atom);
    return (it == m.end()) ? 0.0 : it->second;
}

// Rebuild the `x^n * y^m` part of a monomial as ordinary factors.
std::vector<TermPtr> powerFactors(const Monomial& m) {
    std::vector<TermPtr> factors;
    factors.reserve(m.size());
    for (const auto& [atom, exponent] : m)
        factors.push_back(exponent == 1.0 ? atom.term
                                          : makePow(atom.term, makeNum(exponent)));
    return factors;
}

} // namespace

Poly toPoly(const TermPtr& t) {
    return toPolyImpl(t);
}

TermPtr fromPoly(const Poly& p) {
    if (p.terms.empty()) return makeNum(0.0);

    std::vector<TermPtr> summands;
    summands.reserve(p.terms.size());
    for (const auto& [monomial, coeff] : p.terms) {
        std::vector<TermPtr> factors;
        factors.reserve(monomial.size() + 1);
        for (const auto& [atom, exponent] : monomial)
            factors.push_back(exponent == 1.0
                                  ? atom.term
                                  : makePow(atom.term, makeNum(exponent)));

        if (factors.empty()) {
            summands.push_back(makeNum(coeff));      // the constant summand
            continue;
        }
        if (coeff != 1.0) factors.insert(factors.begin(), makeNum(coeff));
        summands.push_back(factors.size() == 1 ? factors.front()
                                               : makeMul(std::move(factors)));
    }

    const TermPtr sum = (summands.size() == 1) ? summands.front()
                                               : makeAdd(std::move(summands));
    // One pass of the term-level normaliser. Nothing is left to collect — the
    // monomials are distinct by construction — so this only imposes the engine's
    // existing ordering and placement conventions, which is exactly the point:
    // the two paths must not disagree about where a coefficient goes.
    return simplify(sum);
}

TermPtr canonicalForm(const TermPtr& t) {
    if (!t) return nullptr;
    return fromPoly(toPoly(t));
}

int operationCount(const TermPtr& t) {
    if (!t) return 0;
    switch (t->kind) {
        case TermKind::Num:
        case TermKind::Sym:
            return 0;

        case TermKind::Add:
        case TermKind::Mul: {
            int n = static_cast<int>(t->args.size()) - 1;
            for (const auto& a : t->args) n += operationCount(a);
            return n;
        }

        case TermKind::Pow: {
            const int inner = operationCount(t->args[0]);
            if (isNum(t->args[1]) && isIntegerValue(t->args[1]->number)) {
                const double e = t->args[1]->number;
                const double magnitude = std::abs(e);
                if (magnitude <= kMaxInlinePower) {
                    const int muls = (magnitude >= 1.0)
                                         ? static_cast<int>(magnitude) - 1 : 0;
                    return inner + muls + (e < 0.0 ? kDivCost : 0);
                }
            }
            return inner + operationCount(t->args[1]) + kPowCost;
        }

        case TermKind::Call: {
            int n = kCallCost;
            for (const auto& a : t->args) n += operationCount(a);
            return n;
        }
    }
    return 0;
}

TermPtr simplifyForEvaluation(const TermPtr& t) {
    if (!t) return nullptr;

    const TermPtr structural = simplify(t);
    const TermPtr expanded = canonicalForm(t);
    if (!expanded) return structural;

    // Strictly cheaper wins. A tie keeps the structural form, which is the one
    // that preserves whatever factoring the programmer wrote — and it is what
    // makes this idempotent: re-running on either winner reproduces it.
    return (operationCount(expanded) < operationCount(structural)) ? expanded
                                                                   : structural;
}

// ── Views of the polynomial (BUCHAR/3-2G) ────────────────────────────────────

TermPtr expandedForm(const TermPtr& t) {
    return canonicalForm(t);
}

TermPtr collectBySymbols(const TermPtr& t, const std::vector<std::string>& names) {
    if (!t) return nullptr;

    std::vector<Atom> collected;
    collected.reserve(names.size());
    for (const auto& n : names) collected.push_back(symbolAtom(n));

    // Group key = the monomial restricted to the named symbols; group value =
    // everything else, accumulated as a polynomial of its own. Keying on a
    // Monomial rather than on a rendered string keeps the grouping ordered by
    // content, which is what makes the output deterministic (rule P6).
    std::map<Monomial, Poly> groups;
    for (const auto& [monomial, coeff] : toPoly(t).terms) {
        Monomial key;
        Monomial rest;
        for (const auto& [atom, exponent] : monomial) {
            const bool named = std::find_if(collected.begin(), collected.end(),
                                            [&](const Atom& a) {
                                                return a.key == atom.key;
                                            }) != collected.end();
            (named ? key : rest).emplace(atom, exponent);
        }
        addInto(groups[key], rest, coeff);
    }

    // The result is assembled by hand and deliberately NOT passed through
    // simplify(). simplify() sorts a product's factors by canonical key, which
    // would put the power before the coefficient whenever the key happens to
    // sort that way — `x^2 * a` beside `b * x` in one answer. The shape
    // `(coefficient) * x^n` is what the operator is *for*, so it is imposed
    // here rather than left to an ordering rule that knows nothing about it.
    // Determinism is unaffected: the group order is the Monomial order, which
    // is content-determined (rule P6).
    std::vector<TermPtr> summands;
    TermPtr constantGroup;
    summands.reserve(groups.size());
    for (const auto& [key, coefficient] : groups) {
        const TermPtr coeffTerm = fromPoly(coefficient);
        if (key.empty()) {
            constantGroup = coeffTerm;               // the zeroth-power group
            continue;
        }

        std::vector<TermPtr> factors;
        // A coefficient that is itself a product is spliced rather than nested,
        // so the result is a flat Mul — what every other term in the engine is,
        // and what a later @collect or the 3-2H rewriter can walk.
        if (coeffTerm->kind == TermKind::Mul)
            factors.insert(factors.end(), coeffTerm->args.begin(), coeffTerm->args.end());
        else if (!isNumValue(coeffTerm, 1.0))
            factors.push_back(coeffTerm);

        const std::vector<TermPtr> powers = powerFactors(key);
        factors.insert(factors.end(), powers.begin(), powers.end());
        summands.push_back(factors.size() == 1 ? factors.front()
                                               : makeMul(std::move(factors)));
    }

    // The constant group reads last, the one convention worth keeping from
    // simplify(): a trailing `+ c` is where a reader looks for it.
    if (constantGroup && !isNumValue(constantGroup, 0.0))
        summands.push_back(constantGroup);

    if (summands.empty()) return makeNum(0.0);
    if (summands.size() == 1) return summands.front();
    return makeAdd(std::move(summands));
}

TermPtr coefficientOf(const TermPtr& t,
                      const std::map<std::string, double>& powers) {
    if (!t) return nullptr;

    std::map<std::string, Atom> wanted;
    for (const auto& [name, exponent] : powers) {
        (void)exponent;
        wanted.emplace(name, symbolAtom(name));
    }

    Poly out;
    for (const auto& [monomial, coeff] : toPoly(t).terms) {
        // Every requested power must be matched exactly. A symbol absent from
        // the monomial carries exponent zero, which is what makes `[x:0]` select
        // precisely the terms free of x rather than selecting nothing.
        bool matches = true;
        for (const auto& [name, exponent] : powers) {
            if (exponentOf(monomial, wanted.at(name)) != exponent) {
                matches = false;
                break;
            }
        }
        if (!matches) continue;

        Monomial rest;
        for (const auto& [atom, exponent] : monomial) {
            const bool requested =
                std::find_if(wanted.begin(), wanted.end(),
                             [&](const std::pair<const std::string, Atom>& w) {
                                 return w.second.key == atom.key;
                             }) != wanted.end();
            if (!requested) rest.emplace(atom, exponent);
        }
        addInto(out, rest, coeff);
    }
    return fromPoly(out);
}

} // namespace bucle::langs::buchar::symbolic
