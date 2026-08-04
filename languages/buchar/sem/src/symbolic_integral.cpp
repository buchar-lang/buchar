// =============================================
// File: languages\buchar\sem\src\symbolic_integral.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_integral.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_poly.hpp>

#include <cmath>
#include <cstddef>
#include <map>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// A polynomial in ONE variable: exponent → coefficient term. The coefficient is
// an ordinary term that does not mention the variable, so `a*x^2 + sin(k)*x`
// is { 2: a, 1: sin(k) }. Ordered by exponent, which is what makes the
// term-by-term power rule emit its summands in ascending degree deterministically
// (rule P6: both compilation modes must synthesise byte-identical trees).
using VarPoly = std::map<double, TermPtr>;

bool isIntegerValue(double v) {
    return std::isfinite(v) && v == std::floor(v);
}

TermPtr productOf(std::vector<TermPtr> factors) {
    if (factors.empty())      return makeNum(1.0);
    if (factors.size() == 1)  return factors.front();
    return makeMul(std::move(factors));
}

// Negation that distributes over a sum.
//
// makeNeg alone would be correct and unreadable here. simplify() deliberately
// leaves `(-1) * (a + b)` standing — that is the documented limitation 3-2F
// records, and the reason the canonical form exists as a separate layer — so a
// by-parts chain built with makeSub renders as `-(-2 * cos(x) - 2 * sin(x) * x)`
// instead of the alternating sum it actually is. Integration by parts PRODUCES
// an alternating sum, and an operator whose output shape is its product imposes
// that shape itself, exactly as @collect and @series do. One level is enough:
// the recursion negates at every step, so the summands are already flat.
TermPtr negated(const TermPtr& t) {
    if (t->kind != TermKind::Add) return makeNeg(t);
    std::vector<TermPtr> parts;
    parts.reserve(t->args.size());
    for (const auto& summand : t->args) parts.push_back(makeNeg(summand));
    return makeAdd(std::move(parts));
}

// Read `t` as a polynomial in `var`, through the 3-2F polynomial view.
//
// Going through toPoly() rather than walking the term is what makes this see
// `(x + 1)^2` and `x*(x + 1)` as polynomials at all — expansion is toPoly's
// whole job, and re-deriving it here would be a second, weaker copy of it.
//
// Fails when any atom other than the variable itself mentions the variable:
// `sin(x)` and `(x + 1)^-1` are atoms the polynomial view cannot look inside,
// and an integrand containing one is not a polynomial however its coefficients
// read. That is exactly the boundary the caller needs — it falls through to the
// rule table instead.
bool asVarPoly(const TermPtr& t, const std::string& var, VarPoly& out) {
    const std::string varKey = canonicalKey(makeSym(var));
    const Poly p = toPoly(t);

    for (const auto& [monomial, coefficient] : p.terms) {
        double degree = 0.0;
        std::vector<TermPtr> factors{ makeNum(coefficient) };

        for (const auto& [atom, exponent] : monomial) {
            if (atom.key == varKey) {
                degree = exponent;
                continue;
            }
            if (referencesSymbol(atom.term, var)) return false;
            factors.push_back(exponent == 1.0
                ? atom.term
                : makePow(atom.term, makeNum(exponent)));
        }

        const TermPtr part = productOf(std::move(factors));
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

// Is `t` a polynomial in `var` with non-negative integer exponents — the shape
// the power rule integrates term by term?
bool asIntegerVarPoly(const TermPtr& t, const std::string& var, VarPoly& out) {
    VarPoly raw;
    if (!asVarPoly(t, var, raw)) return false;
    for (const auto& [degree, coefficient] : raw) {
        (void)coefficient;
        if (!isIntegerValue(degree) || degree < 0.0) return false;
    }
    out = std::move(raw);
    return true;
}

// `t == a*var + b` with `a` and `b` free of `var` and `a` not the zero constant.
//
// `a` is allowed to be a symbolic term that cannot be PROVEN non-zero — `k` in
// `exp(k*x)`. Every rule below divides by it, which is the standard assumption a
// computer algebra system makes and the only one that keeps the useful cases
// expressible; a caller wanting the `k = 0` reading has written a constant and
// gets the constant rule instead.
bool linearIn(const TermPtr& t, const std::string& var, TermPtr& a, TermPtr& b) {
    VarPoly poly;
    if (!asVarPoly(t, var, poly)) return false;

    a = nullptr;
    b = makeNum(0.0);
    for (const auto& [degree, coefficient] : poly) {
        if (degree == 1.0)      a = coefficient;
        else if (degree == 0.0) b = coefficient;
        else                    return false;
    }
    return a != nullptr && !isNumValue(a, 0.0);
}

// The antiderivative of a single-argument builtin with a LINEAR argument, as a
// function of that argument. Returns nullptr when the builtin has no rule here.
//
// Deliberately the mirror of symbolic_term's builtinDerivative, and deliberately
// much shorter than it: `tan` and `sqrt` differentiate to something inside this
// table but do not integrate back into it (`∫tan(u)` needs `ln(cos(u))` and
// `∫sqrt(u)` is the power rule in disguise, reached through the Pow arm), and
// `expm1`/`log1p` exist to preserve a small VALUE rather than a shape, which an
// antiderivative does not preserve. A shorter table is the honest one.
TermPtr builtinAntiderivative(const std::string& fn, const TermPtr& u) {
    if (fn == "exp") return makeCall("exp", { u });
    if (fn == "sin") return makeNeg(makeCall("cos", { u }));
    if (fn == "cos") return makeCall("sin", { u });
    return nullptr;
}

TermPtr integrateImpl(const TermPtr& t, const std::string& var, std::string& error);

// ∫ P(x) * H dx by parts, where P is a polynomial and H is a term this unit can
// integrate — in practice a constant multiple of `exp`, `sin` or `cos` at a
// linear argument.
//
//     ∫ P*H = P*G - ∫ P'*G,   G = ∫H
//
// TERMINATION IS STRUCTURAL, not budgeted. Each round differentiates P, which
// lowers its degree by one, so the recursion is bounded by the degree P had on
// entry. That is why there is no fuel counter here and why there is one in
// limitAt: L'Hopital can reproduce its own input, and this cannot. `depth` is a
// belt-and-braces guard against a future rule that breaks the degree argument,
// not a correctness parameter.
TermPtr byParts(const TermPtr& p, const TermPtr& h, const std::string& var,
                int depth, std::string& error) {
    if (depth < 0) {
        error = "integration by parts did not terminate";
        return nullptr;
    }

    const TermPtr g = integrateImpl(h, var, error);
    if (!g) return nullptr;

    if (!referencesSymbol(p, var)) return simplify(makeMul({ p, g }));

    const TermPtr dp = differentiate(p, var, error);
    if (!dp) return nullptr;

    const TermPtr rest = byParts(simplify(dp), g, var, depth - 1, error);
    if (!rest) return nullptr;

    return simplify(makeAdd({ makeMul({ p, g }), negated(simplify(rest)) }));
}

// The product arm: pull out every factor free of the variable, then decide what
// is left.
TermPtr integrateProduct(const TermPtr& t, const std::string& var,
                         std::string& error) {
    std::vector<TermPtr> constants;
    std::vector<TermPtr> dependent;
    for (const auto& factor : t->args) {
        if (referencesSymbol(factor, var)) dependent.push_back(factor);
        else                               constants.push_back(factor);
    }

    // Nothing depends on the variable: the whole product is a constant, and the
    // Add/constant arms above should already have taken it. Reached only when
    // simplify has left a shape those arms did not recognise.
    if (dependent.empty())
        return simplify(makeMul({ t, makeSym(var) }));

    const TermPtr constant = productOf(constants);

    if (dependent.size() == 1) {
        const TermPtr inner = integrateImpl(dependent.front(), var, error);
        if (!inner) return nullptr;
        return simplify(makeMul({ constant, inner }));
    }

    // Two or more variable factors. The one shape this phase resolves is
    // polynomial x one integrable call — integration by parts. Anything else
    // (a product of two calls, a product of two non-polynomial powers) is a
    // genuine search and is declined.
    TermPtr callFactor;
    std::vector<TermPtr> polynomialFactors;
    for (const auto& factor : dependent) {
        VarPoly ignored;
        if (asIntegerVarPoly(factor, var, ignored)) {
            polynomialFactors.push_back(factor);
            continue;
        }
        if (callFactor) {
            error = "no rule for a product of '" + renderText(callFactor) +
                    "' and '" + renderText(factor) + "' in '" + var + "'";
            return nullptr;
        }
        callFactor = factor;
    }

    if (!callFactor || polynomialFactors.empty()) {
        error = "no rule for the product '" + renderText(t) + "' in '" + var + "'";
        return nullptr;
    }

    const TermPtr polynomial = simplify(productOf(std::move(polynomialFactors)));
    // The degree bounds the recursion; asIntegerVarPoly has already proven every
    // exponent is a non-negative integer, so the last key is that degree.
    VarPoly degrees;
    if (!asIntegerVarPoly(polynomial, var, degrees)) {
        error = "no rule for the product '" + renderText(t) + "' in '" + var + "'";
        return nullptr;
    }
    const int depth = degrees.empty()
        ? 0
        : static_cast<int>(degrees.rbegin()->first) + 1;

    const TermPtr parts = byParts(polynomial, callFactor, var, depth, error);
    if (!parts) return nullptr;
    return simplify(makeMul({ constant, parts }));
}

// The power arm: `(a*x + b)^n`, which subsumes the bare power rule at a = 1,
// b = 0 and the reciprocal at n = -1.
TermPtr integratePower(const TermPtr& t, const std::string& var,
                       std::string& error) {
    const TermPtr base = t->args[0];
    const TermPtr exponent = t->args[1];

    if (!isNum(exponent)) {
        error = "cannot integrate a power whose exponent is not a numeric "
                "constant (got '" + renderText(exponent) + "')";
        return nullptr;
    }
    if (referencesSymbol(exponent, var)) {
        error = "cannot integrate a power whose exponent mentions '" + var + "'";
        return nullptr;
    }

    TermPtr a;
    TermPtr b;
    if (!linearIn(base, var, a, b)) {
        error = "no rule for the power '" + renderText(t) +
                "': its base is not linear in '" + var + "'";
        return nullptr;
    }

    const double n = exponent->number;
    if (n == -1.0) {
        // ln(u)/a, not ln(|u|)/a — see the header. The absolute value is a
        // language feature this rule may not invent.
        return simplify(makeDiv(makeCall("ln", { base }), a));
    }
    return simplify(makeDiv(makePow(base, makeNum(n + 1.0)),
                            makeMul({ a, makeNum(n + 1.0) })));
}

// The call arm: `exp`, `sin` and `cos` at a linear argument.
TermPtr integrateCall(const TermPtr& t, const std::string& var,
                      std::string& error) {
    if (t->args.size() != 1) {
        error = "cannot integrate '" + t->name +
                "': only single-argument builtins have an integration rule";
        return nullptr;
    }

    const TermPtr u = t->args[0];
    TermPtr a;
    TermPtr b;
    if (!linearIn(u, var, a, b)) {
        error = "cannot integrate '" + renderText(t) + "': its argument is not "
                "linear in '" + var + "'";
        return nullptr;
    }

    const TermPtr antiderivative = builtinAntiderivative(t->name, u);
    if (!antiderivative) {
        error = "'" + t->name + "' has no integration rule";
        return nullptr;
    }
    return simplify(makeDiv(antiderivative, a));
}

TermPtr integrateImpl(const TermPtr& t, const std::string& var, std::string& error) {
    if (!t) return nullptr;

    // A constant integrand. Taken first because it is the one case every other
    // arm would otherwise have to exclude, and because it is what makes
    // `@integrate[x](k)` mean `k*x` rather than a decline.
    if (!referencesSymbol(t, var))
        return simplify(makeMul({ t, makeSym(var) }));

    // A polynomial in the variable, integrated term by term. Before the Add and
    // Mul arms deliberately: it is what lets `(x + 1)^2` and `x*(x + 1)` be
    // integrated at all, since the polynomial view expands them and the
    // structural arms would see a power of a sum and a product of two variable
    // factors respectively.
    VarPoly poly;
    if (asIntegerVarPoly(t, var, poly)) {
        std::vector<TermPtr> summands;
        for (const auto& [degree, coefficient] : poly) {
            if (isNumValue(coefficient, 0.0)) continue;
            const double next = degree + 1.0;
            summands.push_back(makeDiv(
                makeMul({ coefficient, makePow(makeSym(var), makeNum(next)) }),
                makeNum(next)));
        }
        if (summands.empty()) return makeNum(0.0);
        return simplify(makeAdd(std::move(summands)));
    }

    switch (t->kind) {
        case TermKind::Num:
        case TermKind::Sym:
            // Unreachable: a Num does not reference the variable and a Sym that
            // does is the degree-one polynomial. Listed so the switch stays
            // exhaustive and a new TermKind is a compile error rather than a
            // silent decline (3-2U will add one).
            break;

        case TermKind::Add: {
            std::vector<TermPtr> parts;
            parts.reserve(t->args.size());
            for (const auto& summand : t->args) {
                const TermPtr part = integrateImpl(summand, var, error);
                if (!part) return nullptr;
                parts.push_back(part);
            }
            return simplify(makeAdd(std::move(parts)));
        }

        case TermKind::Mul:
            return integrateProduct(t, var, error);

        case TermKind::Pow:
            return integratePower(t, var, error);

        case TermKind::Call:
            return integrateCall(t, var, error);

        // Declined with its own wording rather than through the generic
        // "no rule for ..." below, which would print the whole listing and
        // suggest that some rule might one day cover it. Integration is
        // per-expression by definition; the repair is to pick an element.
        case TermKind::Listing:
            error = "cannot integrate a listing; apply '@integrate' to a single "
                    "expression (use '@part' to select one)";
            return nullptr;
    }

    error = "no rule for '" + renderText(t) + "' in '" + var + "'";
    return nullptr;
}

} // namespace

TermPtr integrateTerm(const TermPtr& t, const std::string& var, std::string& error) {
    if (!t) return nullptr;

    // Integrating the SIMPLIFIED form, departing from @substitute and @text for
    // the reason @numerator and @denominator do (3-2S): makeMul does not
    // flatten, so `2 * (3 * x)` as written is a product of a number and a
    // product, and every arm below that partitions a product's factors would
    // read it wrongly. Reading the normalised shape is not a convenience here,
    // it is what makes the partition correct.
    const TermPtr operand = simplify(t);

    const TermPtr result = integrateImpl(operand, var, error);
    if (!result) {
        // The scope sentence is attached HERE rather than at the call site, so
        // that `@integrate`'s indefinite and definite arms — and any later
        // caller — cannot describe the same boundary in two different ways.
        error = "no antiderivative within the supported scope (linearity, the "
                "power rule, '1/u', and 'exp', 'sin' and 'cos' at a linear "
                "argument, with integration by parts for a polynomial times one "
                "of those; numeric quadrature is deliberately not a silent "
                "fallback, BUCHAR-3-2L/DG-3-H) - " + error;
        return nullptr;
    }

    // The verification net (see the header). Differentiating the answer must
    // reproduce the integrand, decided in canonical form because two correct
    // spellings need not agree syntactically.
    std::string ignored;
    const TermPtr back = differentiate(result, var, ignored);
    if (!back || canonicalKey(canonicalForm(back)) !=
                 canonicalKey(canonicalForm(operand))) {
        error = "the antiderivative found for '" + renderText(operand) +
                "' does not differentiate back to it, so it was rejected";
        return nullptr;
    }
    return result;
}

TermPtr definiteIntegral(const TermPtr& t, const std::string& var,
                         const TermPtr& lower, const TermPtr& upper,
                         std::string& error) {
    const TermPtr antiderivative = integrateTerm(t, var, error);
    if (!antiderivative) return nullptr;

    const TermPtr atUpper = limitAt(antiderivative, var, upper, error);
    if (!atUpper) return nullptr;
    const TermPtr atLower = limitAt(antiderivative, var, lower, error);
    if (!atLower) return nullptr;

    return simplify(makeSub(atUpper, atLower));
}

} // namespace bucle::langs::buchar::symbolic
