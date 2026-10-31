// =============================================
// File: languages\buchar\sem\src\symbolic_poly.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_poly.hpp>

#include <bucle/compiler/backend/runtime/libm.hpp>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <iterator>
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

bool isIntegerValue(double v) {
    return std::isfinite(v) && v == std::floor(v);
}

Poly toPolyImpl(const TermPtr& t);

// ── Poly primitives ──────────────────────────────────────────────────────────

Poly numberPoly(const Real& v) {
    Poly p;
    if (v.value != 0.0) p.terms.emplace(Monomial{}, v);
    return p;
}

// The one place cancellation happens: a coefficient that reaches zero is erased
// rather than stored, so a monomial that cancels leaves the sum entirely instead
// of surviving as a `0 * x` a later pass would have to recognise.
void addInto(Poly& p, const Monomial& m, const Real& c) {
    if (c.value == 0.0) return;
    const auto it = p.terms.find(m);
    if (it == p.terms.end()) {
        p.terms.emplace(m, c);
        return;
    }
    it->second = addReal(it->second, c);
    if (it->second.value == 0.0) p.terms.erase(it);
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
        it->second = addReal(it->second, exponent);
        if (it->second == 0.0) out.erase(it);
    }
    return out;
}

// False when the product would exceed the budget, leaving `out` untouched.
bool multiplyPolys(const Poly& a, const Poly& b, Poly& out) {
    if (a.terms.size() * b.terms.size() > kMaxMonomials) return false;
    Poly acc;
    for (const auto& [ma, ca] : a.terms)
        for (const auto& [mb, cb] : b.terms) {
            const Real product = mulReal(ca, cb);
            if (!std::isfinite(product.value)) return false;   // 3-2T, as above
            addInto(acc, multiplyMonomials(ma, mb), product);
        }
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
    struct V {
        // A Sym is already atomic. An Add or Mul reaches here only as a budget
        // fallback, where preserving the subtree verbatim is the whole point —
        // and a Listing only as toPoly's wholesale refusal, where verbatim is
        // likewise exactly what is wanted.
        TermPtr verbatim(const TermPtr& t) const { return t; }
        TermPtr onNum(const TermPtr& t)     const { return verbatim(t); }
        // Reaches here only as the imaginary unit itself — toPolyImpl below
        // decomposes every other complex constant before an atom is ever built
        // — and the unit is as atomic as a Sym.
        TermPtr onCpx(const TermPtr& t)     const { return verbatim(t); }
        TermPtr onSym(const TermPtr& t)     const { return verbatim(t); }
        TermPtr onUndefined(const TermPtr& t) const { return verbatim(t); }
        TermPtr onAdd(const TermPtr& t)     const { return verbatim(t); }
        TermPtr onMul(const TermPtr& t)     const { return verbatim(t); }
        TermPtr onListing(const TermPtr& t) const { return verbatim(t); }
        TermPtr onStr(const TermPtr& t)     const { return verbatim(t); }
        TermPtr onCall(const TermPtr& t) const {
            std::vector<TermPtr> args;
            args.reserve(t->args.size());
            for (const auto& a : t->args) args.push_back(canonicalForm(a));
            return makeCall(t->name, std::move(args));
        }
        TermPtr onPow(const TermPtr& t) const {
            return makePow(canonicalForm(t->args[0]), canonicalForm(t->args[1]));
        }
    };
    return visitTerm(t, V{});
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
bool raiseMonomial(const Monomial& m, const Real& coeff, const Real& n, Poly& out) {
    const bool licensed = isIntegerValue(n.value)
                       || (m.size() <= 1 && coeff.value == 1.0);
    if (!licensed) return false;

    // A coefficient that leaves the reals declines through the same channel an
    // unlicensed exponent uses, so the caller falls back to an atom (3-2T):
    // `(1e200*x)^2` stays a power instead of becoming `inf * x^2`.
    const Real raised = powReal(coeff, n.value);
    if (!std::isfinite(raised.value)) return false;

    Monomial scaled;
    for (const auto& [atom, exponent] : m) {
        const Real e = mulReal(exponent, n);
        if (e != 0.0) scaled.emplace(atom, e);
    }
    Poly p;
    addInto(p, scaled, raised);
    out = std::move(p);
    return true;
}

Poly powerPoly(const TermPtr& t) {
    const TermPtr& base = t->args[0];
    const TermPtr& exponent = t->args[1];

    // A symbolic exponent puts the whole power outside the polynomial view.
    if (exponent->kind != TermKind::Num) return atomPoly(t);
    Real exact;
    realValue(exponent, exact);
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
        if (raiseMonomial(m, coeff, exact, raised)) return raised;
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
    struct V {
        Poly onNum(const TermPtr& t)  const {
            Real value;
            realValue(t, value);
            return numberPoly(value);
        }

        // A complex constant enters the polynomial view as `re + im * I`, with
        // the imaginary unit as ONE shared atom (BUCHAR/3-11).
        //
        // The alternative — taking each complex constant as an atom of its own —
        // would be correct and nearly useless: `1 + I` and `1 - I` would be two
        // unrelated atoms, so `(1 + I) * (1 - I)` would expand to four monomials
        // that cancel nothing, and the canonical form would stop deciding
        // equality for any expression carrying complex literals. Decomposed, the
        // product is `1 - I^2` — a polynomial in one atom — and fromPoly's
        // closing simplify() folds `I^2` to the exact -1.
        //
        // The coefficient map stays `double`, which is what makes this the right
        // shape rather than a workaround: the imaginary part is a COEFFICIENT of
        // a real polynomial in `I`, and `I` is algebraic over the reals with
        // `I^2 + 1 = 0`. Nothing here is approximated.
        Poly onCpx(const TermPtr& t) const {
            Poly imaginary;
            if (!multiplyPolys(numberPoly(t->imag),
                               atomPoly(makeImaginaryUnit()), imaginary))
                return atomPoly(t);
            Poly acc = numberPoly(t->number);
            for (const auto& [m, c] : imaginary.terms) addInto(acc, m, c);
            return acc;
        }

        Poly onSym(const TermPtr& t)  const { return atomPoly(t); }
        Poly onUndefined(const TermPtr& t) const { return atomPoly(t); }
        Poly onCall(const TermPtr& t) const { return atomPoly(t); }

        Poly onAdd(const TermPtr& t) const {
            Poly acc;
            for (const auto& a : t->args) {
                const Poly sub = toPolyImpl(a);
                if (acc.terms.size() + sub.terms.size() > kMaxMonomials)
                    return atomPoly(t);
                for (const auto& [m, c] : sub.terms) addInto(acc, m, c);
            }
            return acc;
        }

        Poly onMul(const TermPtr& t) const {
            Poly acc = numberPoly(1.0);
            for (const auto& a : t->args) {
                Poly next;
                if (!multiplyPolys(acc, toPolyImpl(a), next))
                    return atomPoly(t);
                acc = std::move(next);
            }
            return acc;
        }

        Poly onPow(const TermPtr& t) const { return powerPoly(t); }

        // Unreachable in practice — toPoly refuses any term containing a
        // non-algebraic subterm before the recursion starts — but stated rather
        // than left to a fallthrough returning an EMPTY polynomial. An empty
        // Poly means zero, so a listing arriving here by some future path would
        // not fail, it would silently become 0. That is precisely the class of
        // defect 3-2T was about, and one explicit line closes it.
        Poly onListing(const TermPtr& t) const { return atomPoly(t); }
        // Unreachable for the same reason, and stated for the same one. The
        // fallthrough would have made a string an EMPTY polynomial, which means
        // zero -- so `"a" * x` would have simplified to 0 rather than being
        // refused. An empty Poly is the silent wrong answer this arm exists to
        // prevent.
        Poly onStr(const TermPtr& t) const { return atomPoly(t); }
    };
    return visitTerm(t, V{});
}

// The atom standing for a named free symbol, used to ask a monomial what power
// of `x` it carries. Built through canonicalKey rather than by spelling the key
// out, so the encoding stays one function's business.
Atom symbolAtom(const std::string& name) {
    const TermPtr s = makeSym(name);
    return Atom{ s, canonicalKey(s) };
}

Real exponentOf(const Monomial& m, const Atom& atom) {
    const auto it = m.find(atom);
    return (it == m.end()) ? Real(0.0) : it->second;
}

// Rebuild the `x^n * y^m` part of a monomial as ordinary factors.
std::vector<TermPtr> powerFactors(const Monomial& m) {
    std::vector<TermPtr> factors;
    factors.reserve(m.size());
    for (const auto& [atom, exponent] : m)
        factors.push_back(exponent == 1.0 ? atom.term
                                          : makePow(atom.term, makeReal(exponent)));
    return factors;
}

// The single-argument call `name(u)` an atom stands for, or null when the atom
// is anything else. A trigonometric identity is about the *function*, so this is
// the only thing it needs to look at.
TermPtr callArgumentOf(const TermPtr& atom, const char* name) {
    if (!atom || atom->kind != TermKind::Call || atom->name != name ||
        atom->args.size() != 1)
        return nullptr;
    return atom->args.front();
}

// One Pythagorean reduction, or false when the map has none left.
//
// The pair must share *everything but* the trigonometric factor: the same
// remaining monomial and the same coefficient. That is what makes
// `a*sin(x)^2 + a*cos(x)^2` reduce to `a` while `a*sin(x)^2 + b*cos(x)^2` is
// left alone, which is correct — the second is not 1 by any reading.
//
// Only an exponent of exactly 2 participates. `sin(u)^4 + cos(u)^4` is not the
// identity and must not be treated as one, and a half-angle or fourth-power
// rewrite is a different rule that would have to earn its own place.
bool reduceOnce(Poly& p) {
    for (const auto& [monomial, coefficient] : p.terms) {
        for (const auto& [atom, exponent] : monomial) {
            if (exponent != 2.0) continue;
            const TermPtr argument = callArgumentOf(atom.term, "sin");
            if (!argument) continue;

            // Copies, taken before anything is erased: `monomial` and `atom` are
            // references into the nodes about to be destroyed.
            const Monomial victim = monomial;
            const Real     coeff  = coefficient;

            Monomial rest = victim;
            rest.erase(atom);

            const TermPtr cosTerm = makeCall("cos", { argument });
            const Atom cosAtom{ cosTerm, canonicalKey(cosTerm) };
            // A monomial already carrying `cos(u)^2` beside `sin(u)^2` is the
            // product `sin(u)^2 * cos(u)^2`, which is not the identity and whose
            // partner would be itself.
            if (rest.count(cosAtom) != 0) continue;

            Monomial partner = rest;
            partner.emplace(cosAtom, 2.0);

            const auto it = p.terms.find(partner);
            if (it == p.terms.end() || it->second.value != coeff.value) continue;

            p.terms.erase(victim);
            p.terms.erase(partner);
            addInto(p, rest, coeff);
            return true;
        }
    }
    return false;
}

} // namespace

void reduceFunctionalIdentities(Poly& p) {
    // Each reduction removes two monomials and adds at most one, so the map
    // strictly shrinks and this cannot spin. Restarting rather than continuing
    // is deliberate: the remainder just added may itself be half of another
    // pair, as in `sin(x)^2*sin(y)^2 + sin(x)^2*cos(y)^2 + cos(x)^2`.
    while (reduceOnce(p)) {
    }
}

Poly toPoly(const TermPtr& t) {
    // A term containing an infinity has NO polynomial view, and this is the one
    // place that can say so (BUCHAR/3-2T). `0^-1` would otherwise enter as an
    // ordinary opaque atom, and the representation then draws two conclusions it
    // is only entitled to draw about finite values: zero annihilates it, so
    // `0 * (1/0)` reduced to `0`, and an identical atom cancels against it, so
    // `(1/0)/(1/0)` reduced to `1`. Both are wrong, and the second is worse for
    // looking right. The view is refused wholesale rather than repaired factor
    // by factor: an empty term set cannot represent an infinity, so there is no
    // repair — and refusing here rather than inside the recursion keeps it to
    // one linear scan per public entry, on a path @expand and @canonical share.
    if (containsDivergence(t)) return atomPoly(t);

    // A listing has no polynomial view either, and for the same reason and with
    // the same repair (BUCHAR/3-2P). It is not an algebraic value: it has no
    // sum, no product and no degree, so admitting it to the view would let the
    // representation draw exactly the conclusions it drew about infinities —
    // `0 * {a, b}` annihilating to `0`, and `{a} / {a}` cancelling to `1`, both
    // of which are meaningless rather than merely imprecise. Refusing wholesale
    // at the public entry keeps it to the one linear scan already paid for
    // above, and preserves the term verbatim as a single opaque atom.
    if (containsNonAlgebraic(t)) return atomPoly(t);

    Poly p = toPolyImpl(t);
    // Applied at the public entry rather than inside the recursion: the internal
    // product and power paths would pay for it at every step and cannot benefit,
    // while every *consumer* of the view — canonicalForm, @collect,
    // @coefficient, and the 3-2H Horner candidate — asks an algebraic question
    // and must get the same answer. Subterms taken as atoms are reduced too,
    // because atomTermFor canonicalises them through this same entry.
    reduceFunctionalIdentities(p);
    return p;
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
                                  : makePow(atom.term, makeReal(exponent)));

        if (factors.empty()) {
            summands.push_back(makeReal(coeff));     // the constant summand
            continue;
        }
        if (coeff.value != 1.0) factors.insert(factors.begin(), makeReal(coeff));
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

// The canonical form, taken to a FIXED POINT rather than in one pass.
//
// WHY ONE PASS IS NOT ENOUGH, found by BUCHAR/3-2X. An atom can DISSOLVE: a
// monomial holding `sqrt(u)` at exponent 2 is opaque to this layer, but
// fromPoly ends with simplify(), which knows a squared square root is its own
// argument — so the term coming out contains a polynomial the map going in did
// not. The measured case is the general quadratic, where `@canonical` returned
// `-0.25*b^2/a + 0.25*(-4*a*c + b^2)/a + c` and answered `0` when fed its own
// output. That is not a conservative answer, it is a WRONG one: this function's
// documented contract is that equal expressions share a canonicalKey, and one
// pass silently broke it for every expression containing a radical.
//
// Bounded rather than unbounded, and the bound is not a guess about termination.
// Each round either reaches a fixed point or replaces an opaque atom by its
// contents, which strictly reduces the nesting available to dissolve, so the
// loop terminates on its own; the counter is a resource guarantee against a
// pathological input, in the same spirit as kMaxExpandExponent. Two rounds is
// the common case and costs one extra toPoly on expressions that have no
// radical in them at all — measured as unobservable beside the expansion itself.
constexpr int kMaxCanonicalRounds = 4;

TermPtr canonicalForm(const TermPtr& t) {
    if (!t) return nullptr;
    if (isUndefined(t)) return t;

    TermPtr current = fromPoly(toPoly(t));
    std::string key = canonicalKey(current);
    for (int round = 1; round < kMaxCanonicalRounds; ++round) {
        const TermPtr next = fromPoly(toPoly(current));
        const std::string nextKey = canonicalKey(next);
        if (nextKey == key) break;
        current = next;
        key = nextKey;
    }
    return current;
}

// ── Views of the polynomial (BUCHAR/3-2G) ────────────────────────────────────

TermPtr expandedForm(const TermPtr& t) {
    return canonicalForm(t);
}

TermPtr collectBySymbols(const TermPtr& t, const std::vector<std::string>& names) {
    if (!t) return nullptr;
    if (isUndefined(t)) return t;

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
    if (isUndefined(t)) return t;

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

// ── The univariate view ──────────────────────────────────────────────────────
//
// Promoted here from symbolic_integral's anonymous namespace when `@solve`
// became its second customer (BUCHAR/3-2X). Two copies of "read this as a
// polynomial in one variable" would have had to agree about which atoms are
// opaque and which exponents are reported, and that is exactly the kind of
// agreement that drifts.
bool asVarPoly(const TermPtr& t, const std::string& var, VarPoly& out) {
    const std::string varKey = canonicalKey(makeSym(var));
    const Poly p = toPoly(t);

    for (const auto& [monomial, coefficient] : p.terms) {
        double degree = 0.0;
        std::vector<TermPtr> factors{ makeReal(coefficient) };

        for (const auto& [atom, exponent] : monomial) {
            if (atom.key == varKey) {
                degree = exponent.value;
                continue;
            }
            if (referencesSymbol(atom.term, var)) return false;
            factors.push_back(exponent == 1.0
                ? atom.term
                : makePow(atom.term, makeReal(exponent)));
        }

        const TermPtr part = (factors.size() == 1) ? factors.front()
                                                   : makeMul(std::move(factors));
        const auto it = out.find(degree);
        if (it == out.end()) out.emplace(degree, part);
        else                 it->second = makeAdd({ it->second, part });
    }

    for (auto& [degree, coefficient] : out) {
        (void)degree;
        coefficient = simplify(coefficient);
    }
    return true;
}

// ── Factoring (BUCHAR/3-2K) ──────────────────────────────────────────────────

namespace {

// Budgets. Since this phase `@factor` also runs inside every `@simplify` as one
// of the ranked candidates, so each search below is bounded by a constant rather
// than by the size of the input. Exceeding a bound abandons the search, which
// costs a factorisation and never an answer.
constexpr int       kMaxFactorDegree      = 16;          // univariate degree
constexpr int       kMaxFactorDepth       = 8;           // recursive splits
constexpr long long kMaxDivisorSearch     = 1000000LL;   // |c0| and |cn|
constexpr double    kMaxExactInteger      = 1e15;        // safely below 2^53
constexpr long long kExactGuard           = 1LL << 45;   // product headroom

// ── Exact integer arithmetic ─────────────────────────────────────────────────
//
// Everything in the univariate path is done over `long long` and every step is
// checked, because the point of this operator is that its output re-expands to
// its input. A factorisation computed in floating point would not: it is exactly
// why `x^2. - 2.` is declined instead of acquiring two irrational factors.

long long gcdOf(long long a, long long b) {
    while (b != 0) {
        const long long r = a % b;
        a = b;
        b = r;
    }
    return a < 0 ? -a : a;
}

long long absOf(long long a) {
    return a < 0 ? -a : a;
}

bool safeMul(long long a, long long b, long long& out) {
    if (a == 0 || b == 0) {
        out = 0;
        return true;
    }
    if (absOf(a) > kExactGuard / absOf(b)) return false;
    out = a * b;
    return true;
}

// A Poly coefficient as an exact integer, or false when it is not one. This
// single guard is what keeps `0.3*x + 0.6*y` out of the content rule: 0.3 is not
// exact in binary, so a content of 0.3 would not multiply back.
bool asExactInteger(double v, long long& out) {
    if (!isIntegerValue(v) || std::abs(v) > kMaxExactInteger) return false;
    out = static_cast<long long>(v);
    return true;
}

// ── Content and the common monomial ──────────────────────────────────────────

// The GCD of the coefficients, negated when every one of them is. A content of
// magnitude 1 is not extracted even when the sign could be: `-x - y` factored as
// `-1 * (x + y)` is a factorisation in name only.
double numericContent(const Poly& p) {
    long long g = 0;
    bool allNegative = true;
    for (const auto& [monomial, coefficient] : p.terms) {
        (void)monomial;
        long long v = 0;
        if (!asExactInteger(coefficient.value, v)) return 1.0;
        if (coefficient.value > 0.0) allNegative = false;
        g = gcdOf(g, absOf(v));
    }
    if (g <= 1) return 1.0;
    return allNegative ? -static_cast<double>(g) : static_cast<double>(g);
}

Poly scaleCoefficients(const Poly& p, double divisor) {
    Poly out;
    for (const auto& [monomial, coefficient] : p.terms)
        out.terms.emplace(monomial, divReal(coefficient, Real(divisor)));
    return out;
}

// The least exponent each atom carries across every monomial. An atom missing
// from one monomial has exponent zero there, so its minimum is zero and it is
// not extracted — which is the entire rule, with no separate test for "occurs
// everywhere". A negative minimum is extracted too, so `1./x + x` factors as
// `x^-1 * (1 + x^2)`; that is the same common denominator `@together` computes,
// reached from the other side.
Monomial commonMonomial(const Poly& p) {
    if (p.terms.empty()) return {};
    Monomial least = p.terms.begin()->first;
    for (auto it = std::next(p.terms.begin());
         it != p.terms.end() && !least.empty(); ++it) {
        Monomial next;
        for (const auto& [atom, exponent] : least) {
            const Real other = exponentOf(it->first, atom);
            const Real shared = (other < exponent) ? other : exponent;
            if (shared != 0.0) next.emplace(atom, shared);
        }
        least = std::move(next);
    }
    return least;
}

// Dividing by a common monomial is a bijection on the monomial set, so distinct
// keys stay distinct and no coefficient can collide.
Poly divideByMonomial(const Poly& p, const Monomial& divisor) {
    if (divisor.empty()) return p;
    Poly out;
    for (const auto& [monomial, coefficient] : p.terms) {
        Monomial rest = monomial;
        for (const auto& [atom, exponent] : divisor) {
            const Real remaining =
                addReal(exponentOf(monomial, atom), negReal(exponent));
            rest.erase(atom);
            if (remaining != 0.0) rest.emplace(atom, remaining);
        }
        out.terms.emplace(std::move(rest), coefficient);
    }
    return out;
}

// The highest total degree of any monomial. This is what decides that an operand
// is provably finished rather than declined: over any ring a polynomial of total
// degree at most one has no non-trivial factorisation.
double totalDegree(const Poly& p) {
    double best = 0.0;
    for (const auto& [monomial, coefficient] : p.terms) {
        (void)coefficient;
        double degree = 0.0;
        for (const auto& [atom, exponent] : monomial) {
            (void)atom;
            degree += exponent.value;
        }
        best = std::max(best, degree);
    }
    return best;
}

// ── Univariate integer polynomials ───────────────────────────────────────────
//
// Represented as a coefficient vector indexed by power, so `v[i]` multiplies
// `x^i`. The zero polynomial has degree -1.

int polyDegree(const std::vector<long long>& v) {
    for (std::size_t i = v.size(); i-- > 0;)
        if (v[i] != 0) return static_cast<int>(i);
    return -1;
}

void trimPoly(std::vector<long long>& v) {
    const int degree = polyDegree(v);
    v.resize(static_cast<std::size_t>(degree < 0 ? 1 : degree + 1));
}

// Divide out the integer content and force a positive leading coefficient. Every
// factor produced below is primitive in this sense, which by Gauss's lemma makes
// their product primitive too — so the constant left over at the end is ±1.
void makePrimitive(std::vector<long long>& v) {
    const int degree = polyDegree(v);
    if (degree < 0) {
        v.assign(1, 0);
        return;
    }
    v.resize(static_cast<std::size_t>(degree) + 1);
    long long g = 0;
    for (const long long c : v) g = gcdOf(g, absOf(c));
    if (g == 0) g = 1;
    const bool negate = v.back() < 0;
    for (auto& c : v) {
        c /= g;
        if (negate) c = -c;
    }
}

bool polyMul(const std::vector<long long>& a, const std::vector<long long>& b,
             std::vector<long long>& out) {
    const int da = polyDegree(a);
    const int db = polyDegree(b);
    if (da < 0 || db < 0) {
        out.assign(1, 0);
        return true;
    }
    out.assign(static_cast<std::size_t>(da + db) + 1, 0);
    for (int i = 0; i <= da; ++i)
        for (int j = 0; j <= db; ++j) {
            long long product = 0;
            if (!safeMul(a[static_cast<std::size_t>(i)],
                         b[static_cast<std::size_t>(j)], product))
                return false;
            long long& slot = out[static_cast<std::size_t>(i + j)];
            if (absOf(slot) > kExactGuard - absOf(product)) return false;
            slot += product;
        }
    return true;
}

std::vector<long long> polyDerivative(const std::vector<long long>& v) {
    const int degree = polyDegree(v);
    if (degree < 1) return std::vector<long long>(1, 0);
    std::vector<long long> out(static_cast<std::size_t>(degree), 0);
    for (int i = 1; i <= degree; ++i)
        out[static_cast<std::size_t>(i - 1)] =
            v[static_cast<std::size_t>(i)] * static_cast<long long>(i);
    return out;
}

// Division in Z[x], false when `b` does not divide `a` there. Exactness is the
// point: an inexact division is not a factorisation.
bool polyDivExact(const std::vector<long long>& a, const std::vector<long long>& b,
                  std::vector<long long>& quotient) {
    const int da = polyDegree(a);
    const int db = polyDegree(b);
    if (db < 0 || da < db) return false;

    std::vector<long long> rest(a.begin(),
                                a.begin() + static_cast<std::ptrdiff_t>(da) + 1);
    quotient.assign(static_cast<std::size_t>(da - db) + 1, 0);
    for (int i = da - db; i >= 0; --i) {
        const long long lead = rest[static_cast<std::size_t>(i + db)];
        if (lead == 0) continue;
        if (lead % b[static_cast<std::size_t>(db)] != 0) return false;
        const long long factor = lead / b[static_cast<std::size_t>(db)];
        quotient[static_cast<std::size_t>(i)] = factor;
        for (int j = 0; j <= db; ++j) {
            long long product = 0;
            if (!safeMul(factor, b[static_cast<std::size_t>(j)], product))
                return false;
            rest[static_cast<std::size_t>(i + j)] -= product;
        }
    }
    for (int i = 0; i < db; ++i)
        if (rest[static_cast<std::size_t>(i)] != 0) return false;
    return true;
}

// The pseudo-remainder of a by b: lc(b)^(da-db+1) * a, reduced. Scaling by the
// leading coefficient is what keeps the whole Euclidean chain in the integers.
bool polyPseudoRemainder(std::vector<long long> a, const std::vector<long long>& b,
                         std::vector<long long>& out) {
    const int db = polyDegree(b);
    if (db < 0) return false;
    const long long lead = b[static_cast<std::size_t>(db)];

    int da = polyDegree(a);
    while (da >= db) {
        const long long top = a[static_cast<std::size_t>(da)];
        for (auto& c : a)
            if (!safeMul(c, lead, c)) return false;
        for (int j = 0; j <= db; ++j) {
            long long product = 0;
            if (!safeMul(top, b[static_cast<std::size_t>(j)], product))
                return false;
            a[static_cast<std::size_t>(da - db + j)] -= product;
        }
        const int next = polyDegree(a);
        if (next >= da) return false;          // no progress: abandon
        da = next;
        if (da < 0) break;
    }
    trimPoly(a);
    out = std::move(a);
    return true;
}

// gcd in Z[x] by the primitive Euclidean algorithm: take the primitive part
// after every remainder, which is what stops the coefficients growing through
// the chain. False when any step leaves the exact range — the caller then simply
// does not split, which loses a factorisation and never invents one.
bool polyGcd(std::vector<long long> a, std::vector<long long> b,
             std::vector<long long>& out) {
    makePrimitive(a);
    makePrimitive(b);
    while (polyDegree(b) >= 0) {
        std::vector<long long> remainder;
        if (!polyPseudoRemainder(a, b, remainder)) return false;
        a = std::move(b);
        makePrimitive(remainder);
        b = std::move(remainder);
        if (polyDegree(b) < 0) break;
    }
    out = std::move(a);
    return true;
}

std::vector<long long> divisorsOf(long long n) {
    std::vector<long long> out;
    for (long long d = 1; d * d <= n; ++d) {
        if (n % d != 0) continue;
        out.push_back(d);
        if (d != n / d) out.push_back(n / d);
    }
    std::sort(out.begin(), out.end());
    return out;
}

// Is p/q a root of v? Answered by synthetic division rather than by evaluation:
// v = (q*x - p) * b must hold with b integral, and every step below either
// divides exactly or fails. Nothing is evaluated in floating point.
bool dividesByRoot(const std::vector<long long>& v, long long p, long long q,
                   std::vector<long long>& b) {
    const int n = polyDegree(v);
    if (n < 1) return false;
    if (v[static_cast<std::size_t>(n)] % q != 0) return false;

    b.assign(static_cast<std::size_t>(n), 0);
    b[static_cast<std::size_t>(n - 1)] = v[static_cast<std::size_t>(n)] / q;
    for (int i = n - 1; i >= 1; --i) {
        long long carried = 0;
        if (!safeMul(p, b[static_cast<std::size_t>(i)], carried)) return false;
        const long long total = v[static_cast<std::size_t>(i)] + carried;
        if (total % q != 0) return false;
        b[static_cast<std::size_t>(i - 1)] = total / q;
    }
    long long constant = 0;
    if (!safeMul(p, b[0], constant)) return false;
    return v[0] == -constant;
}

// The rational root theorem: p divides the constant term, q the leading one.
// Candidates are tried in a content-determined order (ascending q, then
// ascending |p|, positive before negative), so the factorisation both
// compilation modes synthesise is byte-identical (rule P6).
bool findRationalRoot(const std::vector<long long>& v, long long& rootP,
                      long long& rootQ, std::vector<long long>& quotient) {
    const int n = polyDegree(v);
    if (n < 1) return false;

    const long long constant = absOf(v[0]);
    const long long leading = absOf(v[static_cast<std::size_t>(n)]);
    // A zero constant term means x itself is a factor, which the common-monomial
    // step has already taken out — so reaching here with one is impossible, and
    // the guard is for the recursive callers rather than for the operator.
    if (constant == 0 || leading == 0) return false;
    if (constant > kMaxDivisorSearch || leading > kMaxDivisorSearch) return false;

    for (const long long q : divisorsOf(leading))
        for (const long long magnitude : divisorsOf(constant)) {
            if (gcdOf(magnitude, q) != 1) continue;
            for (const long long p : { magnitude, -magnitude })
                if (dividesByRoot(v, p, q, quotient)) {
                    rootP = p;
                    rootQ = q;
                    return true;
                }
        }
    return false;
}

// One univariate polynomial, split as far as the rules go. Two rules, tried in
// this order because the first is cheap and the second is the fallback:
//
//   a rational root gives a linear factor and a quotient of lower degree;
//   otherwise gcd(v, v') is a proper divisor exactly when v has a repeated
//   factor, which is the square-free split — it catches `(x^2 + 1)^2`, which no
//   rational root can see, without any of the machinery a full factorisation
//   would need.
//
// Both branches strictly lower the degree of what recurses, so this terminates
// on structure and the depth bound is only there for a pathological input.
void splitInteger(const std::vector<long long>& v, int depth,
                  std::vector<std::vector<long long>>& out) {
    std::vector<long long> work = v;
    makePrimitive(work);
    const int degree = polyDegree(work);
    if (degree <= 1 || degree > kMaxFactorDegree || depth >= kMaxFactorDepth) {
        out.push_back(std::move(work));
        return;
    }

    long long p = 0;
    long long q = 0;
    std::vector<long long> quotient;
    if (findRationalRoot(work, p, q, quotient)) {
        out.push_back({ -p, q });                 // the linear factor q*x - p
        splitInteger(quotient, depth + 1, out);
        return;
    }

    std::vector<long long> shared;
    if (polyGcd(work, polyDerivative(work), shared)) {
        const int sharedDegree = polyDegree(shared);
        std::vector<long long> rest;
        if (sharedDegree >= 1 && sharedDegree < degree &&
            polyDivExact(work, shared, rest)) {
            splitInteger(shared, depth + 1, out);
            splitInteger(rest, depth + 1, out);
            return;
        }
    }
    out.push_back(std::move(work));
}

bool lessByDegreeThenCoefficients(const std::vector<long long>& a,
                                  const std::vector<long long>& b) {
    const int da = polyDegree(a);
    const int db = polyDegree(b);
    if (da != db) return da < db;
    for (int i = da; i >= 0; --i) {
        const long long ca = a[static_cast<std::size_t>(i)];
        const long long cb = b[static_cast<std::size_t>(i)];
        if (ca != cb) return ca < cb;
    }
    return false;
}

TermPtr termFromCoefficients(const Atom& variable, const std::vector<long long>& v) {
    Poly p;
    const int degree = polyDegree(v);
    for (int i = 0; i <= degree; ++i) {
        const long long c = v[static_cast<std::size_t>(i)];
        if (c == 0) continue;
        Monomial m;
        if (i > 0) m.emplace(variable, static_cast<double>(i));
        p.terms.emplace(std::move(m), static_cast<double>(c));
    }
    return fromPoly(p);
}

// The univariate view: one atom, non-negative integer exponents, exact integer
// coefficients. Anything else is not converted, which is how a fractional or
// symbolic exponent stays out of the integer path rather than being rounded into
// it.
bool univariateCoefficients(const Poly& p, Atom& variable,
                            std::vector<long long>& out) {
    bool named = false;
    int degree = 0;
    for (const auto& [monomial, coefficient] : p.terms) {
        long long value = 0;
        if (monomial.size() > 1 || !asExactInteger(coefficient.value, value)) return false;
        if (monomial.empty()) continue;

        const Atom& atom = monomial.begin()->first;
        const double exponent = monomial.begin()->second.value;
        if (!isIntegerValue(exponent) || exponent < 1.0 ||
            exponent > static_cast<double>(kMaxFactorDegree))
            return false;
        if (!named) {
            variable = atom;
            named = true;
        } else if (variable.key != atom.key) {
            return false;
        }
        degree = std::max(degree, static_cast<int>(exponent));
    }
    if (!named) return false;

    out.assign(static_cast<std::size_t>(degree) + 1, 0);
    for (const auto& [monomial, coefficient] : p.terms) {
        const std::size_t power =
            monomial.empty() ? 0u
                             : static_cast<std::size_t>(monomial.begin()->second.value);
        out[power] = static_cast<long long>(coefficient.value);
    }
    return true;
}

// The whole univariate attempt, or false when it found nothing or could not
// verify what it found. The verification is not paranoia: every step above
// discards integer content through makePrimitive, and re-multiplying the factors
// is a cheaper way to be certain the product is the input than proving each step
// preserved it. `leftover` absorbs the ±1 Gauss's lemma leaves behind.
bool factorUnivariate(const Atom& variable, const std::vector<long long>& coefficients,
                      std::vector<TermPtr>& out, double& leftover) {
    std::vector<std::vector<long long>> parts;
    splitInteger(coefficients, 0, parts);
    if (parts.size() < 2) return false;

    std::vector<long long> product{ 1 };
    for (const auto& part : parts) {
        std::vector<long long> next;
        if (!polyMul(product, part, next)) return false;
        product = std::move(next);
    }

    const int expected = polyDegree(coefficients);
    if (polyDegree(product) != expected || expected < 0) return false;
    const long long lead = product[static_cast<std::size_t>(expected)];
    if (lead == 0 ||
        coefficients[static_cast<std::size_t>(expected)] % lead != 0)
        return false;
    const long long scale = coefficients[static_cast<std::size_t>(expected)] / lead;
    for (int i = 0; i <= expected; ++i) {
        long long check = 0;
        if (!safeMul(scale, product[static_cast<std::size_t>(i)], check)) return false;
        if (check != coefficients[static_cast<std::size_t>(i)]) return false;
    }

    // Repeated factors become one power. Ordering is by degree then coefficients,
    // both content-determined, so the product reads low degree first.
    std::sort(parts.begin(), parts.end(), lessByDegreeThenCoefficients);
    for (std::size_t i = 0; i < parts.size();) {
        std::size_t run = i + 1;
        while (run < parts.size() && parts[run] == parts[i]) ++run;
        const TermPtr base = termFromCoefficients(variable, parts[i]);
        const std::size_t multiplicity = run - i;
        out.push_back(multiplicity == 1
                          ? base
                          : makePow(base, makeNum(static_cast<double>(multiplicity))));
        i = run;
    }
    leftover = static_cast<double>(scale);
    return true;
}

// ── The two-term special forms ───────────────────────────────────────────────

// The k-th root of a monomial with its coefficient: `4*x^2` is `(2*x)^2`. The
// coefficient test is exact — the root multiplied back out must reproduce the
// coefficient bit for bit — so `0.25*x^2` is a square and `2*x^2` is not.
bool nthRootOfMonomial(const Monomial& m, double coefficient, int k,
                       Monomial& root, double& rootCoefficient) {
    const double magnitude = std::abs(coefficient);
    double r = (k == 2) ? std::sqrt(magnitude)
                         : ::bucle::runtime::libm::cbrt(magnitude);
    double back = r;
    for (int i = 1; i < k; ++i) back *= r;
    if (back != magnitude) return false;

    Monomial out;
    for (const auto& [atom, exponent] : m) {
        const double reduced = exponent.value / static_cast<double>(k);
        if (!isIntegerValue(reduced) || reduced < 1.0) return false;
        out.emplace(atom, reduced);
    }
    root = std::move(out);
    rootCoefficient = r;
    return true;
}

Poly monomialPoly(const Monomial& m, double coefficient) {
    Poly p;
    addInto(p, m, coefficient);
    return p;
}

Poly addPolys(const Poly& a, const Poly& b) {
    Poly out = a;
    for (const auto& [monomial, coefficient] : b.terms)
        addInto(out, monomial, coefficient);
    return out;
}

// `a^2 - b^2 -> (a - b)*(a + b)`, `a^3 -+ b^3 -> (a -+ b)*(a^2 +- a*b + b^2)`.
//
// These are patterns, not searches, which is why they are not contradicted by
// the multivariate refusal above: recognising `E^2 - p^2*c^2` reads the shape of
// two monomials and never factors a polynomial in two variables. Both terms
// negative is not matched — the content rule only pulls a sign out when it also
// pulls a magnitude, so `-x^3 - y^3` declines rather than growing a rule for a
// case the sign convention could have removed.
bool splitTwoTermForm(const Poly& p, Poly& left, Poly& right) {
    if (p.terms.size() != 2) return false;

    const auto first = p.terms.begin();
    const auto second = std::next(first);
    const bool firstNegative = first->second.value < 0.0;
    const bool secondNegative = second->second.value < 0.0;
    if (firstNegative && secondNegative) return false;

    // The positive term leads; a difference puts the negated one second.
    const auto& hi = firstNegative ? *second : *first;
    const auto& lo = firstNegative ? *first : *second;
    const bool difference = firstNegative || secondNegative;

    Monomial rootA;
    Monomial rootB;
    double coefficientA = 0.0;
    double coefficientB = 0.0;

    if (difference &&
        nthRootOfMonomial(hi.first, hi.second.value, 2, rootA, coefficientA) &&
        nthRootOfMonomial(lo.first, lo.second.value, 2, rootB, coefficientB)) {
        const Poly a = monomialPoly(rootA, coefficientA);
        const Poly b = monomialPoly(rootB, coefficientB);
        left  = addPolys(a, monomialPoly(rootB, -coefficientB));
        right = addPolys(a, b);
        return true;
    }

    if (!nthRootOfMonomial(hi.first, hi.second.value, 3, rootA, coefficientA) ||
        !nthRootOfMonomial(lo.first, lo.second.value, 3, rootB, coefficientB))
        return false;

    const Poly a = monomialPoly(rootA, coefficientA);
    const Poly b = monomialPoly(rootB, difference ? -coefficientB : coefficientB);
    Poly square;
    Poly cross;
    Poly other;
    if (!multiplyPolys(a, a, square) || !multiplyPolys(a, b, cross) ||
        !multiplyPolys(b, b, other))
        return false;

    left  = addPolys(a, b);
    right = addPolys(addPolys(square, scaleCoefficients(cross, -1.0)), other);
    return true;
}

// ── The pipeline ─────────────────────────────────────────────────────────────

// Append every factor of `p` to `out`, reporting whether any rule applied.
//
// The answer is reported rather than inferred from how many factors came back,
// because the two differ: `x^2. + 2.*x + 1.` factors as the single term
// `(x + 1)^2`, and counting would read that one element as "nothing found".
bool collectFactors(const Poly& p, int depth, std::vector<TermPtr>& out) {
    Poly work = p;
    bool found = false;

    const double content = numericContent(work);
    if (content != 1.0) {
        out.push_back(makeNum(content));
        work = scaleCoefficients(work, content);
        found = true;
    }

    const Monomial common = commonMonomial(work);
    if (!common.empty()) {
        for (const auto& [atom, exponent] : common)
            out.push_back(exponent == 1.0 ? atom.term
                                          : makePow(atom.term, makeReal(exponent)));
        work = divideByMonomial(work, common);
        found = true;
    }

    // What is left after a full extraction is the constant 1, which is a factor
    // of everything and belongs in no product.
    if (work.terms.size() == 1 && work.terms.begin()->first.empty() &&
        work.terms.begin()->second.value == 1.0)
        return found;

    if (work.terms.size() > 1 && depth < kMaxFactorDepth) {
        Atom variable;
        std::vector<long long> coefficients;
        if (univariateCoefficients(work, variable, coefficients)) {
            std::vector<TermPtr> parts;
            double leftover = 1.0;
            if (factorUnivariate(variable, coefficients, parts, leftover)) {
                if (leftover != 1.0) out.push_back(makeNum(leftover));
                out.insert(out.end(), parts.begin(), parts.end());
                return true;
            }
        }

        Poly left;
        Poly right;
        if (splitTwoTermForm(work, left, right)) {
            collectFactors(left, depth + 1, out);
            collectFactors(right, depth + 1, out);
            return true;
        }
    }

    out.push_back(fromPoly(work));
    return found;
}

} // namespace

FactorOutcome factorForm(const TermPtr& t, TermPtr& out) {
    if (!t) {
        out = nullptr;
        return FactorOutcome::Declined;
    }
    if (isUndefined(t)) {
        out = t;
        return FactorOutcome::AlreadyFactored;
    }

    const Poly p = toPoly(t);
    // A single monomial is already a product, and the empty polynomial is zero.
    // Neither is a decline: both are decided answers.
    if (p.terms.size() <= 1) {
        out = fromPoly(p);
        return FactorOutcome::AlreadyFactored;
    }

    std::vector<TermPtr> factors;
    if (collectFactors(p, 0, factors) && !factors.empty()) {
        // Flat, like every other product in the engine: a factor that is itself a
        // product is spliced rather than nested, so a later pass walks one level.
        std::vector<TermPtr> flat;
        flat.reserve(factors.size());
        for (const auto& factor : factors) {
            if (factor->kind == TermKind::Mul)
                flat.insert(flat.end(), factor->args.begin(), factor->args.end());
            else
                flat.push_back(factor);
        }
        out = (flat.size() == 1) ? flat.front() : makeMul(std::move(flat));
        return FactorOutcome::Factored;
    }

    out = fromPoly(p);
    return (totalDegree(p) <= 1.0) ? FactorOutcome::AlreadyFactored
                                   : FactorOutcome::Declined;
}

} // namespace bucle::langs::buchar::symbolic
