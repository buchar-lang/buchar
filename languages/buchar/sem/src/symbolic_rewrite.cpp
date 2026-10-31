// =============================================
// File: languages\buchar\sem\src\symbolic_rewrite.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_rewrite.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_poly.hpp>

#include <bucle/compiler/backend/runtime/libm.hpp>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <map>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// ── Cost weights ─────────────────────────────────────────────────────────────
//
// Only their order matters, not their absolute size. `sqrt` is separated from
// the other calls because it is not one: every target LLVM emits for has a
// square-root instruction, while `sin`/`cos`/`exp`/`log` are genuine calls into
// libm. Ranking them alike would hide a real difference between two spellings
// that differ only in which of the two they use.
constexpr int kCallCost = 10;   // libm call
constexpr int kSqrtCost = 4;    // hardware instruction, not a call
constexpr int kPowCost  = 10;   // pow(), which is a libm call
constexpr int kDivCost  = 3;

// A power is worth inlining as repeated multiplication only for a small integer
// exponent; beyond that the back end emits pow() and the exponent stops
// mattering. strengthReduce uses the same bound, so the model and the rewrite
// cannot disagree about what will actually be emitted.
constexpr double kMaxInlinePower = 4.0;

// Horner nesting recurses into each coefficient, and each level removes one
// variable from consideration, so this bound is never reached by a well-formed
// polynomial. It exists so a pathological input cannot turn a compile into a
// walk of its own variable count.
constexpr int kMaxHornerDepth = 8;

bool isIntegerValue(double v) {
    return std::isfinite(v) && v == std::floor(v);
}

// ── Structural walk ──────────────────────────────────────────────────────────

// Rebuild `t` with `rule` applied to every node after its children, once. The
// single pass is the same discipline @substitute settled on (DG-3-E2): a rule
// never sees its own output, so termination is structural rather than a fuel
// counter, and a rewrite cannot oscillate with its inverse.
template <typename Rule>
TermPtr rewriteBottomUp(const TermPtr& t, const Rule& rule) {
    if (!t) return t;
    if (isUndefined(t)) return t;
    if (t->args.empty()) return rule(t);

    std::vector<TermPtr> args;
    args.reserve(t->args.size());
    bool changed = false;
    for (const auto& a : t->args) {
        args.push_back(rewriteBottomUp(a, rule));
        changed = changed || (args.back() != a);
    }
    if (!changed) return rule(t);

    struct V {
        const Rule& rule;
        std::vector<TermPtr>& args;
        // A leaf has no arguments and is handled above, so the original term is
        // what the rule sees.
        TermPtr onNum(const TermPtr& t) const { return rule(t); }
        TermPtr onCpx(const TermPtr& t) const { return rule(t); }
        TermPtr onSym(const TermPtr& t) const { return rule(t); }
        TermPtr onUndefined(const TermPtr& t) const { return t; }
        TermPtr onAdd(const TermPtr&) const { return rule(makeAdd(std::move(args))); }
        TermPtr onMul(const TermPtr&) const { return rule(makeMul(std::move(args))); }
        TermPtr onPow(const TermPtr&) const { return rule(makePow(args[0], args[1])); }
        TermPtr onCall(const TermPtr& t) const {
            return rule(makeCall(t->name, std::move(args)));
        }
        // Needed for correctness, not for completeness: the old fallthrough
        // returned `rule(t)` on the ORIGINAL term, silently discarding the
        // rewritten `args` computed above. For a listing that would mean
        // `@simplify` appeared to work while changing nothing inside it.
        TermPtr onListing(const TermPtr&) const {
            return rule(makeListing(std::move(args)));
        }
        // A leaf: no arguments were rewritten, so the rule sees the term itself.
        TermPtr onStr(const TermPtr& t) const { return rule(t); }
    };
    return visitTerm(t, V{ rule, args });
}

// ── Cost ─────────────────────────────────────────────────────────────────────

int callCost(const std::string& name) {
    return (name == "sqrt") ? kSqrtCost : kCallCost;
}

// Total degree: how much the value has been amplified by multiplication before
// it reaches whatever consumes it. A negative exponent amplifies just as hard as
// a positive one when the base is small, so magnitude is what counts.
double degreeOf(const TermPtr& t) {
    if (!t) return 0.0;
    struct V {
        double worstOf(const TermPtr& t) const {
            double d = 0.0;
            for (const auto& a : t->args) d = std::max(d, degreeOf(a));
            return d;
        }
        double onNum(const TermPtr&)  const { return 0.0; }
        // Degree zero, exactly as a real constant is. A complex constant is a
        // coefficient, not a variable, and giving it a degree would make
        // `I * x` rank as quadratic and lose every cost comparison it enters.
        double onCpx(const TermPtr&)  const { return 0.0; }
        double onSym(const TermPtr&)  const { return 1.0; }
        double onUndefined(const TermPtr&) const { return 0.0; }
        double onCall(const TermPtr&) const { return 1.0; }
        double onAdd(const TermPtr& t) const { return worstOf(t); }
        double onMul(const TermPtr& t) const {
            double d = 0.0;
            for (const auto& a : t->args) d += degreeOf(a);
            return d;
        }
        double onPow(const TermPtr& t) const {
            const double base = degreeOf(t->args[0]);
            if (isNum(t->args[1])) return base * std::abs(t->args[1]->number);
            return base + 1.0;
        }
        // A listing is not multiplied into anything, so it amplifies nothing;
        // its degree is the worst of its elements, which is what a caller
        // ranking a whole listing by cancellation risk needs to see.
        double onListing(const TermPtr& t) const { return worstOf(t); }
        // Zero, like a Num and unlike a Sym: degree measures how far a value has
        // been amplified by multiplication, and a string is never multiplied
        // into anything. Answering 1 would let a string tip `@simplify`'s
        // accuracy ranking between two candidates it has no stake in.
        double onStr(const TermPtr&) const { return 0.0; }
    };
    return visitTerm(t, V{});
}

} // namespace

int operationCount(const TermPtr& t) {
    if (!t) return 0;
    struct V {
        int onNum(const TermPtr&) const { return 0; }
        // A literal costs no operation to evaluate. That is true of a complex
        // literal as well: the backend materialises it as a constant, not as a
        // computation, so charging one here would bias every goal that ranks by
        // evaluation cost against the complex spelling of the same expression.
        int onCpx(const TermPtr&) const { return 0; }
        int onSym(const TermPtr&) const { return 0; }
        int onUndefined(const TermPtr&) const { return 0; }

        int nAry(const TermPtr& t) const {
            int n = static_cast<int>(t->args.size()) - 1;
            for (const auto& a : t->args) n += operationCount(a);
            return n;
        }
        int onAdd(const TermPtr& t) const { return nAry(t); }
        int onMul(const TermPtr& t) const { return nAry(t); }

        int onPow(const TermPtr& t) const {
            const int inner = operationCount(t->args[0]);
            if (isNum(t->args[1])) {
                const double e = t->args[1]->number;
                const double magnitude = std::abs(e);
                // A half power is a square root, which strengthReduce spells as
                // one, so charge what will be emitted rather than what is
                // written.
                if (magnitude == 0.5)
                    return inner + kSqrtCost + (e < 0.0 ? kDivCost : 0);
                if (isIntegerValue(e) && magnitude <= kMaxInlinePower) {
                    const int muls = (magnitude >= 1.0)
                                         ? static_cast<int>(magnitude) - 1 : 0;
                    return inner + muls + (e < 0.0 ? kDivCost : 0);
                }
            }
            return inner + operationCount(t->args[1]) + kPowCost;
        }

        int onCall(const TermPtr& t) const {
            int n = callCost(t->name);
            for (const auto& a : t->args) n += operationCount(a);
            return n;
        }

        // The listing itself costs nothing — it is not evaluated, it is a
        // compile-time container — but its elements each will be, so the cost
        // of the whole is the sum. That keeps `@simplify`'s candidate ranking
        // meaningful when it is handed a listing: the winner is the one whose
        // ELEMENTS are cheapest, which is the only sense the comparison has.
        int onListing(const TermPtr& t) const {
            int n = 0;
            for (const auto& a : t->args) n += operationCount(a);
            return n;
        }

        // Free, like a Num. The whole string was joined at compile time, so
        // nothing about it is evaluated at run time and there is no operation to
        // count.
        int onStr(const TermPtr&) const { return 0; }
    };
    return visitTerm(t, V{});
}

int cancellationRisk(const TermPtr& t) {
    if (!t) return 0;

    int total = 0;
    if (t->kind == TermKind::Add) {
        bool anyPositive = false;
        bool anyNegative = false;
        double top = 0.0;
        for (const auto& a : t->args) {
            TermPtr positive;
            if (negativeSummand(a, positive)) anyNegative = true;
            else                              anyPositive = true;
            top = std::max(top, degreeOf(a));
        }
        // A sum of like signs cannot cancel, whatever its degree.
        if (anyPositive && anyNegative && top > 0.0)
            total += static_cast<int>(std::floor(top));
    }

    for (const auto& a : t->args) total += cancellationRisk(a);
    return total;
}

Cost evaluationCost(const TermPtr& t) {
    return Cost{ operationCount(t), cancellationRisk(t) };
}

namespace {

// Strictly better under the goal's order. Strictness is what makes ties keep the
// incumbent, which is how the written shape survives and how the operator stays
// idempotent.
bool better(const TermPtr& candidate, const TermPtr& incumbent, Goal goal) {
    const Cost a = evaluationCost(candidate);
    const Cost b = evaluationCost(incumbent);
    if (goal == Goal::Accuracy)
        return (a.risk != b.risk) ? (a.risk < b.risk) : (a.ops < b.ops);
    return (a.ops != b.ops) ? (a.ops < b.ops) : (a.risk < b.risk);
}

// ── Identities ───────────────────────────────────────────────────────────────
//
// Each returns the rewritten term, or nullptr when its pattern does not match.
// None of them consults the goal: whether a rewrite is taken is decided by
// ranking it against what it replaced, so a rule that does not pay at this site
// is simply not applied. That is what keeps `sqrt(u) - sqrt(v)` from being
// rationalised into something worse when `u - v` does not fold.

bool isCallOf(const TermPtr& t, const char* name, TermPtr& argument) {
    if (!t || t->kind != TermKind::Call || t->name != name || t->args.size() != 1)
        return false;
    argument = t->args.front();
    return true;
}

// Split a two-summand sum into its positive and its negated part. False unless
// the sum has exactly two summands of opposite sign.
bool splitSignedPair(const TermPtr& t, TermPtr& positive, TermPtr& negated) {
    if (!t || t->kind != TermKind::Add || t->args.size() != 2) return false;

    TermPtr firstPositive;
    TermPtr secondPositive;
    const bool firstNegative  = negativeSummand(t->args[0], firstPositive);
    const bool secondNegative = negativeSummand(t->args[1], secondPositive);
    if (firstNegative == secondNegative) return false;

    if (firstNegative) {
        negated  = firstPositive;
        positive = t->args[1];
    } else {
        positive = t->args[0];
        negated  = secondPositive;
    }
    return true;
}

// exp(u) - 1 → expm1(u). The subtraction annihilates the leading 1 of the
// exponential series exactly where the answer is smallest.
TermPtr tryExpm1(const TermPtr& t) {
    TermPtr positive;
    TermPtr negated;
    if (!splitSignedPair(t, positive, negated)) return nullptr;
    if (!isNumValue(negated, 1.0)) return nullptr;

    TermPtr argument;
    if (!isCallOf(positive, "exp", argument)) return nullptr;
    return makeCall("expm1", { argument });
}

// ln(1 + u) → log1p(u). The 1 swamps a small u before the logarithm ever sees
// it; log1p is the libm function that does not form the sum.
TermPtr tryLog1p(const TermPtr& t) {
    TermPtr argument;
    if (!isCallOf(t, "ln", argument)) return nullptr;
    if (!argument || argument->kind != TermKind::Add) return nullptr;

    std::vector<TermPtr> rest;
    bool foundOne = false;
    for (const auto& a : argument->args) {
        if (!foundOne && isNumValue(a, 1.0)) {
            foundOne = true;
            continue;
        }
        rest.push_back(a);
    }
    if (!foundOne || rest.empty()) return nullptr;

    TermPtr u = (rest.size() == 1) ? rest.front() : makeAdd(std::move(rest));
    return makeCall("log1p", { std::move(u) });
}

// 1 - cos(u) → 2*sin(u/2)^2. The half-angle identity, and the classic worked
// example of trading an operation for every digit of the answer near u = 0.
TermPtr tryHalfAngle(const TermPtr& t) {
    TermPtr positive;
    TermPtr negated;
    if (!splitSignedPair(t, positive, negated)) return nullptr;
    if (!isNumValue(positive, 1.0)) return nullptr;

    TermPtr argument;
    if (!isCallOf(negated, "cos", argument)) return nullptr;

    const TermPtr half = makeMul({ makeNum(0.5), argument });
    return makeMul({ makeNum(2.0),
                     makePow(makeCall("sin", { half }), makeNum(2.0)) });
}

// sqrt(u) - sqrt(v) → (u - v) / (sqrt(u) + sqrt(v)). Multiplying by the
// conjugate moves the subtraction inside the radicals, where the operands are
// not yet nearly equal. The numerator is normalised — for the standard
// `sqrt(x+1) - sqrt(x)` it folds to 1 — because whether it folds is exactly what
// decides whether the rewrite is worth taking, and the ranking cannot see that
// through an unsimplified difference.
TermPtr tryConjugate(const TermPtr& t) {
    TermPtr positive;
    TermPtr negated;
    if (!splitSignedPair(t, positive, negated)) return nullptr;

    TermPtr u;
    TermPtr v;
    if (!isCallOf(positive, "sqrt", u)) return nullptr;
    if (!isCallOf(negated, "sqrt", v)) return nullptr;

    return makeDiv(simplify(makeSub(u, v)),
                   makeAdd({ makeCall("sqrt", { u }), makeCall("sqrt", { v }) }));
}

TermPtr applyIdentities(const TermPtr& t, Goal goal) {
    return rewriteBottomUp(t, [goal](const TermPtr& node) {
        const TermPtr rewrites[] = { tryExpm1(node), tryLog1p(node),
                                     tryHalfAngle(node), tryConjugate(node) };
        TermPtr best = node;
        for (const auto& candidate : rewrites)
            if (candidate && better(candidate, best, goal)) best = candidate;
        return best;
    });
}

// ── Strength reduction ───────────────────────────────────────────────────────
//
// `x^2` is written as a power and lowered as a `pow()` call on the ordinary
// expression path, so spelling it as multiplication is not cosmetic. The result
// is deliberately NOT passed back through simplify(), which collects like bases
// and would put the power straight back.

TermPtr repeatedProduct(const TermPtr& base, int count) {
    if (count == 1) return base;
    std::vector<TermPtr> factors(static_cast<std::size_t>(count), base);
    return makeMul(std::move(factors));
}

TermPtr strengthReduce(const TermPtr& t) {
    return rewriteBottomUp(t, [](const TermPtr& node) -> TermPtr {
        if (node->kind != TermKind::Pow || !isNum(node->args[1])) return node;

        const TermPtr& base = node->args[0];
        const double e = node->args[1]->number;
        const double magnitude = std::abs(e);

        // A half power is a square root: one instruction instead of a call.
        if (magnitude == 0.5) {
            const TermPtr root = makeCall("sqrt", { base });
            return (e > 0.0) ? root : makePow(root, makeNum(-1.0));
        }

        if (!isIntegerValue(e) || magnitude < 1.0 || magnitude > kMaxInlinePower)
            return node;

        const TermPtr product =
            repeatedProduct(base, static_cast<int>(magnitude));
        // A negative exponent stays a power of -1 rather than becoming a
        // division here: astFromTerm and renderText both recover `1 / x` from
        // that shape through splitQuotient, so inventing a second spelling would
        // put a division in two places.
        return (e > 0.0) ? product : makePow(product, makeNum(-1.0));
    });
}

// ── Horner nesting ───────────────────────────────────────────────────────────
//
// A polynomial evaluated as written costs one power per term; nested, it costs
// one multiply and one add per degree and is backward stable into the bargain.
// This is the one rewrite that both goals want for both of their reasons.

// The cancellation rule of symbolic_poly's addInto, which is private to that
// unit: a coefficient reaching zero is erased rather than stored.
void accumulate(Poly& p, const Monomial& m, const Real& c) {
    if (c.value == 0.0) return;
    const auto it = p.terms.find(m);
    if (it == p.terms.end()) {
        p.terms.emplace(m, c);
        return;
    }
    it->second = addReal(it->second, c);
    if (it->second.value == 0.0) p.terms.erase(it);
}

double exponentOf(const Monomial& m, const Atom& atom) {
    const auto it = m.find(atom);
    return (it == m.end()) ? 0.0 : it->second.value;
}

// The variable to nest on: the one carrying the highest power, ties broken by
// canonical key. Both halves are content-determined, which is what keeps the two
// compilation modes synthesising byte-identical trees (rule P6).
bool chooseNestingAtom(const Poly& p, Atom& out, int& degree) {
    bool found = false;
    double best = 0.0;
    for (const auto& [monomial, coefficient] : p.terms) {
        (void)coefficient;
        for (const auto& [atom, exact] : monomial) {
            const double exponent = exact.value;
            if (!isIntegerValue(exponent) || exponent < 2.0) continue;
            if (!found || exponent > best ||
                (exponent == best && atom.key < out.key)) {
                out   = atom;
                best  = exponent;
                found = true;
            }
        }
    }
    degree = found ? static_cast<int>(best) : 0;
    return found;
}

TermPtr hornerOf(const Poly& p, int depth) {
    if (p.terms.empty()) return makeNum(0.0);

    Atom pivot;
    int degree = 0;
    if (depth >= kMaxHornerDepth || !chooseNestingAtom(p, pivot, degree))
        return fromPoly(p);

    // Partition by the power of the pivot. A fractional or negative power of the
    // pivot cannot be nested, so the whole polynomial is left flat rather than
    // nested wrongly.
    std::vector<Poly> byPower(static_cast<std::size_t>(degree) + 1);
    for (const auto& [monomial, coefficient] : p.terms) {
        const double e = exponentOf(monomial, pivot);
        if (!isIntegerValue(e) || e < 0.0 || e > static_cast<double>(degree))
            return fromPoly(p);

        Monomial rest;
        for (const auto& [atom, exponent] : monomial)
            if (atom.key != pivot.key) rest.emplace(atom, exponent);
        accumulate(byPower[static_cast<std::size_t>(e)], rest, coefficient);
    }

    // acc = c[n]; then acc = acc*x + c[i] down to c[0].
    TermPtr acc = hornerOf(byPower[static_cast<std::size_t>(degree)], depth + 1);
    for (int i = degree - 1; i >= 0; --i) {
        acc = isNumValue(acc, 1.0) ? pivot.term : makeMul({ acc, pivot.term });
        const Poly& coefficient = byPower[static_cast<std::size_t>(i)];
        if (!coefficient.terms.empty())
            acc = makeAdd({ acc, hornerOf(coefficient, depth + 1) });
    }
    return acc;
}

// The presentation layer: the rewrites that change the spelling without
// changing the value. Structure asks for none of it by definition.
TermPtr present(const TermPtr& t, Goal goal) {
    if (!t || goal == Goal::Structure) return t;
    return strengthReduce(applyIdentities(t, goal));
}

} // namespace

const std::vector<std::string>& goalSpellings() {
    static const std::vector<std::string> kSpellings = {
        "speed", "accuracy", "structure"
    };
    return kSpellings;
}

Goal goalFromSpelling(const std::string& text) {
    if (text == "speed")     return Goal::Speed;
    if (text == "structure") return Goal::Structure;
    if (text == "accuracy")  return Goal::Accuracy;
    return defaultGoal();
}

TermPtr simplifyForGoal(const TermPtr& t, Goal goal) {
    if (!t) return nullptr;
    if (isUndefined(t)) return t;

    const TermPtr structural = simplify(t);
    const TermPtr expanded   = canonicalForm(t);

    // `structure` is what @simplify meant before this phase, kept verbatim: rank
    // the two available forms by operation count and keep the cheaper, with a
    // tie preserving whatever factoring the programmer wrote.
    if (goal == Goal::Structure) {
        if (!expanded) return structural;
        return (operationCount(expanded) < operationCount(structural)) ? expanded
                                                                       : structural;
    }

    // The structural candidate leads, so a tie keeps the written shape.
    TermPtr best = present(structural, goal);
    if (!expanded) return best;

    // The factored candidate (BUCHAR/3-2K). It enters the ranking rather than
    // being applied as a rewrite because factoring is not an improvement by
    // itself: `(x + 1) * (x - 1)` is one operation dearer than `x^2 - 1` and
    // keeps every digit at `x` near ±1, so which of the two is wanted is exactly
    // what the goal decides. A declined factorisation contributes no candidate —
    // there is nothing to rank, and no diagnostic channel here to report it
    // through; `@factor` is where a decline is worth saying out loud.
    TermPtr factored;
    if (factorForm(t, factored) != FactorOutcome::Factored) factored = nullptr;

    const TermPtr candidates[] = { present(expanded, goal),
                                   present(hornerOf(toPoly(t), 0), goal),
                                   present(factored, goal) };
    for (const auto& candidate : candidates)
        if (candidate && better(candidate, best, goal)) best = candidate;
    return best;
}

// ── The complex forms (BUCHAR/3-11) ──────────────────────────────────────────

namespace {

// Is `f` a PURELY IMAGINARY numeric factor, and if so what real magnitude does
// it leave behind? `I` leaves nothing, `2*I` leaves 2, `-I` leaves -1.
//
// The shape test cannot be `isImaginaryUnit` alone, and that is not a detail:
// the algebra folds `3 * I` into ONE constant, so by the time a summand reaches
// either rule below its imaginary unit has been absorbed into its coefficient
// and there is no separate `I` factor left to find. Asking the question this way
// makes the unit the k = 1 case of a rule rather than the only case there is.
bool imaginaryFactor(const TermPtr& f, TermPtr& magnitude) {
    if (!isCpx(f) || f->number != 0.0) return false;
    magnitude = (f->imag == 1.0) ? nullptr : makeNum(f->imag);
    return true;
}

// exp(I*u) -> cos(u) + I*sin(u), and the same for a product carrying it.
// Returns nullptr when the argument has no imaginary part to split on.
//
// The general identity is exp(a + I*b) = exp(a) * (cos b + I*sin b), so the
// argument is partitioned into the summands that carry `I` as a factor and those
// that do not. Partitioning rather than pattern-matching `I * u` is what makes
// `exp(2. + I*t)` work as well as `exp(I*t)`.
TermPtr eulerRectangular(const TermPtr& arg) {
    const TermPtr a = simplify(arg);
    const std::vector<TermPtr> single{ a };
    const std::vector<TermPtr>& summands =
        (a->kind == TermKind::Add) ? a->args : single;

    std::vector<TermPtr> real;
    std::vector<TermPtr> imaginary;   // the coefficient of I, with I removed
    for (const auto& s : summands) {
        // A summand contributes to the imaginary part exactly when its numeric
        // coefficient has one. splitCoefficient is not visible here, so the
        // division is done in the algebra: s / I is real iff s was imaginary.
        std::vector<TermPtr> factors;
        const std::vector<TermPtr> lone{ s };
        const std::vector<TermPtr>& fs = (s->kind == TermKind::Mul) ? s->args : lone;
        bool sawUnit = false;
        for (const auto& f : fs) {
            TermPtr magnitude;
            if (!sawUnit && imaginaryFactor(f, magnitude)) {
                sawUnit = true;
                if (magnitude) factors.push_back(magnitude);
                continue;
            }
            factors.push_back(f);
        }
        if (!sawUnit) { real.push_back(s); continue; }
        imaginary.push_back(factors.empty() ? makeNum(1.0)
                            : (factors.size() == 1 ? factors.front()
                                                   : makeMul(factors)));
    }
    if (imaginary.empty()) return nullptr;

    const TermPtr theta = (imaginary.size() == 1) ? imaginary.front()
                                                  : makeAdd(imaginary);
    TermPtr rotation = makeAdd({ makeCall("cos", { theta }),
                                 makeMul({ makeImaginaryUnit(),
                                           makeCall("sin", { theta }) }) });
    if (real.empty()) return simplify(rotation);
    const TermPtr magnitude = (real.size() == 1) ? real.front() : makeAdd(real);
    return simplify(makeMul({ makeCall("exp", { magnitude }), rotation }));
}

// Multiply a quotient through by the conjugate of its denominator, so that what
// is left under the bar is real. `1 / (a + I*b)` becomes `(a - I*b) / (a^2+b^2)`.
//
// Declines — returns the term unchanged — when the denominator's conjugate does
// not resolve, which under DG-3-11-B is every denominator built from free
// symbols alone. That is the honest answer: rationalising `1/x` would need to
// know that `x` is real.
TermPtr rationaliseQuotient(const TermPtr& t) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(simplify(t), numerator, denominator);
    if (denominator.empty()) return t;

    const TermPtr d = (denominator.size() == 1) ? denominator.front()
                                                : makeMul(denominator);
    const TermPtr c = conjugateOf(d);
    if (containsConjugate(c)) return t;
    // Nothing to gain when the denominator was already its own conjugate.
    if (canonicalKey(simplify(c)) == canonicalKey(simplify(d))) return t;

    numerator.push_back(c);
    return simplify(makeDiv(makeMul(numerator), makeMul({ d, c })));
}

// The inverse of eulerRectangular: `a * (cos u + I * sin u)` -> `a * exp(I*u)`.
// Returns nullptr when the term is not in that shape.
//
// Matched on the SIMPLIFIED sum, so the two summands have already been ordered
// canonically and their coefficients folded — which is what lets one comparison
// of canonical keys decide that the cosine and the sine share both an argument
// and a magnitude. Written against the shape rather than through the matcher
// because associative-commutative matching is explicitly out of scope here (see
// reduceFunctionalIdentities in symbolic_poly).
TermPtr eulerPolar(const TermPtr& t) {
    if (!t || t->kind != TermKind::Add || t->args.size() != 2) return nullptr;

    // Split a summand into (numeric-or-symbolic magnitude, the trig call),
    // recording whether the imaginary unit was among its factors.
    struct Part {
        TermPtr magnitude;
        TermPtr call;
        bool    imaginary = false;
        bool    ok = false;
    };
    const auto split = [](const TermPtr& s) {
        Part p;
        std::vector<TermPtr> rest;
        const std::vector<TermPtr> lone{ s };
        const std::vector<TermPtr>& fs = (s->kind == TermKind::Mul) ? s->args : lone;
        for (const auto& f : fs) {
            TermPtr magnitude;
            if (!p.imaginary && imaginaryFactor(f, magnitude)) {
                p.imaginary = true;
                if (magnitude) rest.push_back(magnitude);
                continue;
            }
            if (f->kind == TermKind::Call && f->args.size() == 1
                && (f->name == "cos" || f->name == "sin") && !p.call) {
                p.call = f;
                continue;
            }
            rest.push_back(f);
        }
        if (!p.call) return p;
        p.magnitude = rest.empty() ? makeNum(1.0)
                    : (rest.size() == 1 ? rest.front() : makeMul(rest));
        p.ok = true;
        return p;
    };

    Part a = split(t->args[0]);
    Part b = split(t->args[1]);
    if (!a.ok || !b.ok) return nullptr;
    if (a.imaginary == b.imaginary) return nullptr;
    // Normalise so `a` is the cosine and `b` the sine.
    if (a.imaginary) std::swap(a, b);
    if (a.call->name != "cos" || b.call->name != "sin") return nullptr;

    if (canonicalKey(a.call->args[0]) != canonicalKey(b.call->args[0]))
        return nullptr;
    if (canonicalKey(a.magnitude) != canonicalKey(b.magnitude)) return nullptr;

    const TermPtr rotation =
        makeCall("exp", { makeMul({ makeImaginaryUnit(), a.call->args[0] }) });
    return simplify(isNumValue(a.magnitude, 1.0)
                        ? rotation
                        : makeMul({ a.magnitude, rotation }));
}

} // namespace

const std::vector<std::string>& expandFormSpellings() {
    // `rectangular` is the default and is spelled out so that a reader who sees
    // `form = complex` at one call site can find out what the other value is
    // without reading the implementation.
    static const std::vector<std::string> kSpellings = {
        "rectangular", "complex"
    };
    return kSpellings;
}

TermPtr complexExpandForm(const TermPtr& t) {
    if (!t) return nullptr;
    // Euler first, then the polynomial expansion, then rationalisation. The
    // order matters and is not arbitrary: expanding first would leave
    // `exp(I*x)` as an opaque atom that the rewrite below could no longer see
    // into, and rationalising first would be undone by the expansion.
    const TermPtr euler = rewriteBottomUp(simplify(t), [](const TermPtr& n) {
        if (n->kind == TermKind::Call && n->name == "exp" && n->args.size() == 1)
            if (const TermPtr r = eulerRectangular(n->args[0])) return r;
        return n;
    });
    return rationaliseQuotient(expandedForm(euler));
}

TermPtr polarForm(const TermPtr& t, std::string& error) {
    if (!t) return nullptr;
    const TermPtr e = simplify(t);

    // A numeric constant has an exact polar form: r * exp(I * theta), with r and
    // theta the magnitude and the principal argument (DG-1-3-B: `arg` follows
    // atan2). A real constant is already in polar form with theta = 0, and
    // wrapping it in `exp(I * 0)` would be a worse spelling of itself.
    std::complex<double> z;
    if (numericValue(e, z)) {
        if (z.imag() == 0.0) return e;
        // NOT simplified, and that is the whole of the numeric case.
        //
        // `exp(I * 1.5707963267948966)` is a fold away from the constant it came
        // from, and simplify() would take it — returning `2 * I` written as
        // `1.2246467991473532e-16 + 2 * I`, which is both not a polar form and
        // less accurate than the operand. An operator whose OUTPUT SHAPE is its
        // product imposes that shape itself and does not re-normalise, exactly as
        // taylorSeries does with its factorials and ascending degrees.
        //
        // The angle is a plain double because the algebra has no exact `pi`:
        // foldBuiltinCall leaves `pi` a Sym precisely so that `sin(pi)` stays
        // exact, and there is no representation here in which `arg(2*I)` is
        // exactly a quarter turn. The magnitude, by contrast, is exact whenever
        // the operand's is.
        const TermPtr rotation =
            makeCall("exp", { makeMul({ makeImaginaryUnit(),
                                        makeNum(::bucle::runtime::libm::atan2(
                                            z.imag(), z.real())) }) });
        const double r = ::bucle::runtime::libm::hypot(z.real(), z.imag());
        return (r == 1.0) ? rotation : makeMul({ makeNum(r), rotation });
    }

    // The symbolic case: `a*cos(u) + a*I*sin(u)` is `a*exp(I*u)`. This is the
    // exact inverse of eulerRectangular above, and it is deliberately the ONLY
    // symbolic pattern recognised.
    //
    // The temptation is to answer for any expression by emitting
    // `abs(e) * exp(I * arg(e))`, which is true for every `e` and is worth
    // nothing: it names the polar form rather than computing it, and it would
    // make `@polar` a function that never fails and never helps. Worse, it would
    // invite the multiplicativity rule `arg(z*w) = arg z + arg w` to make it
    // useful — and that identity holds only modulo 2*pi, so the engine would
    // start returning expressions off by a full turn with nothing to show for it.
    if (const TermPtr folded = eulerPolar(e)) return folded;

    error = "'@polar' cannot put this in polar form: it recognises a numeric "
            "constant and the rectangular form 'cos(u) + I * sin(u)', and this "
            "is neither";
    return nullptr;
}

} // namespace bucle::langs::buchar::symbolic
