// =============================================
// File: languages\buchar\sem\src\symbolic_solve.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_solve.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_poly.hpp>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// How much work a linear solve may do (BUCHAR/3-25, DG-3-25-A). Not a
// correctness parameter — the construction is sound at any size — but a
// compile-time resource guarantee, on the `kMaxListingElements` precedent.
//
// WHY WORK AND NOT A COUNT OF UNKNOWNS. A cap of six unknowns stood here, and
// it measured the wrong thing in both directions: a 6x6 numeric or tridiagonal
// system costs a fraction of a second, while a dense symbolic 6x6 already
// failed verification below the cap. What a cofactor expansion costs is the
// minors it evaluates and the size of each, so that is what is charged: every
// minor evaluated pays the node count of its value, a numeric minor one unit
// and a symbolic one its expression; so does every answer, once composed. The
// sum bounds the minors evaluated and the size of what is emitted alike, and it
// is a property of the terms, never of a clock, so both compilation modes and
// every machine refuse the same system.
//
// The value admits every system the six-unknown cap admitted and could verify:
// a dense symbolic 5x5 charges about 0.09 of it, and the largest dense numeric
// system it admits, 13x13, about 2.5 s of compile time. Beyond it the honest
// answer is a runtime linear solver, and the diagnostic says so.
constexpr std::size_t kMaxSolveWork = 200000;

// Is `t` provably the zero of the term algebra? The one question the whole unit
// turns on, asked in exactly one place. It is the 3-2F decision layer's entire
// reason for existing, so nothing here re-derives it — a `Declined` answer from
// canonicalForm becomes "not provably zero", which is the safe reading for a
// pivot and the unsafe one for a verification, and the two callers below want it
// in opposite directions on purpose.
bool provablyZero(const TermPtr& t) {
    if (!t) return false;
    return isNumValue(canonicalForm(t), 0.0);
}

bool isIntegerValue(double v) {
    return std::isfinite(v) && v == std::floor(v);
}

// The largest magnitude appearing anywhere in a term, used to scale the
// tolerance below. One walk, no allocation; `1` when the term holds no numbers
// at all, so the tolerance never collapses to zero.
double numericScale(const TermPtr& t) {
    if (!t) return 1.0;
    double scale = (t->kind == TermKind::Num && std::isfinite(t->number))
                       ? std::fabs(t->number) : 1.0;
    for (const TermPtr& arg : t->args)
        scale = std::max(scale, numericScale(arg));
    return scale;
}

// Is a fully NUMERIC residual close enough to zero to count as verified?
//
// WHY AN EXACT TEST IS THE WRONG ONE HERE, and only here. Every other zero
// question in this engine is structural — "did these terms cancel" — and
// `isNumValue`'s exact comparison is right for it, because those are
// compiler-synthesised constants rather than measurements. A verified solution
// is different in kind: `@solve[x](tan(x) - 1.)` answers `atan(1.)`, which
// simplify FOLDS to a double, and substituting it back computes
// `tan(0.7853981633974483) - 1` = -1.1e-16. That is the correct answer failing
// its own check, and no amount of care in the solver can change it — a bit-exact
// round trip through libm is not a property floating point has.
//
// Scaled rather than absolute, because a model's constants are not all near one:
// a residual of 1e-13 is noise beside terms of magnitude 1e6 and a real error
// beside terms of magnitude 1e-6. The slack is a few hundred ULP, which is wide
// enough for a round trip through two transcendental calls and far narrower than
// any wrong root of a well-scaled equation, whose residual is O(1).
bool negligible(double value, double scale) {
    return std::isfinite(value) && std::fabs(value) <= 1e-12 * std::max(1.0, scale);
}

// Does one numeric part of a residual let the solution stand (BUCHAR/3-15)?
//
// An exact fraction is decided EXACTLY: it is non-zero by construction (zero is
// an integer), and exact arithmetic put no rounding into it, so no tolerance can
// be owed to it. That is the case the tolerance was introduced for - Cramer's
// rule dividing one determinant by another - and it now cancels to an empty
// residual instead of to a coefficient one ULP off zero.
//
// An integer takes the tolerance, and that is not a loophole. Below a scale of
// 1e12 the tolerance is under one, so a non-zero integer is refused exactly as
// an exact test would refuse it; above it, an integer may be exact only by
// value - rounding at that magnitude lands on integers - and the tolerance is
// then the honest judgement. An inexact coefficient takes the tolerance for the
// reason given above: a round trip through libm is not bit-exact.
bool vanishes(const Real& part, double scale) {
    if (isFraction(part)) return false;
    return negligible(part.value, scale);
}

// Substitute a whole solution into a residual and ask whether it vanishes. This
// is the verification `@integrate` and `@factor` both perform in their own
// currency, and the reason a cleared denominator cannot smuggle in a spurious
// root: such a root leaves an infinity or a standing quotient behind, and
// neither canonicalises to zero.
bool satisfies(const TermPtr& equation, const std::vector<std::string>& unknowns,
               const Solution& solution) {
    std::map<std::string, TermPtr> bindings;
    // An unknown with no entry stays a free symbol: a block of a decomposed
    // system is verified with the unknowns of earlier blocks unsolved.
    for (std::size_t i = 0; i < unknowns.size() && i < solution.size(); ++i)
        if (solution[i]) bindings.emplace(unknowns[i], solution[i]);
    // Simplified BEFORE the zero test, unlike everywhere else in this engine
    // where the written shape is deliberately preserved. The reason is specific:
    // a candidate root carries `sqrt(disc)`, and only simplify() knows that a
    // squared square root is its own argument. Handing the raw substitution to
    // canonicalForm would file `sqrt(disc)` as an opaque atom and fail to cancel
    // a solution that is exactly right — the false negative the header warns
    // about, arriving at the single most common case rather than at an exotic
    // one.
    const TermPtr substituted = simplify(substituteSymbols(equation, bindings));

    // The divergence test comes FIRST, and the order is the whole reason a
    // cleared denominator is safe: a root that makes a denominator vanish leaves
    // a standing `0^-1` here (simplify declines to fold it, 3-2T), and the
    // numerator taken below would then be zero for the wrong reason.
    if (containsDivergence(substituted)) return false;

    // Over a common denominator before the zero test, through the operators
    // 3-2S built. Not a refinement — the headline case needs it. Cramer's rule
    // answers `(p*d - b*q) / D`, and a residual built from it reads
    // `a*x + b*y - p`, whose last summand carries no `D`. The polynomial view
    // files `D^-1` as an OPAQUE atom, since a negative power of a sum is exactly
    // what it cannot look inside, so that summand can never meet the ones that
    // do carry it and a correct solution fails to cancel. togetherForm puts them
    // over one denominator and the numerator becomes an ordinary polynomial the
    // decision layer settles outright.
    const TermPtr residual = canonicalForm(numeratorOf(togetherForm(substituted)));

    // A residual that reduced to a NUMBER is judged by vanishes() above.
    // Keeping the tolerance on inexact numbers alone is what confines
    // floating-point slack to the one place it is unavoidable.
    const double scale = numericScale(substituted);
    Real value;
    if (realValue(residual, value)) return vanishes(value, scale);
    if (isNumValue(residual, 0.0)) return true;

    // A residual still SYMBOLIC is judged coefficient by coefficient
    // (BUCHAR/3-13, DG-3-13-A option A), and that is the same rule rather than a
    // looser one. A coefficient of the canonical polynomial is a number, and
    // rounding reaches it exactly as it reaches a bare residual: Cramer's rule
    // answers `-0.3333333333333333 / h` because simplify folds `-1/3`, and a row
    // carrying `h^3` substitutes that back as `1.1102230246251565e-16 * h` - one
    // ULP on a coefficient that still multiplies a free symbol. Whether a system
    // hits this depends on how its equations are spelled, not on their size;
    // 3x3 systems do. A wrong solution leaves a coefficient of order one and is
    // refused as before. Since BUCHAR/3-15 the quotient stays the exact `-1/3`,
    // the residual of an exact system cancels to nothing, and a fraction left
    // standing is refused outright; the tolerance survives for the inexact
    // coefficients that a builtin fold or a decimal literal still produce.
    for (const auto& [monomial, coefficient] : toPoly(residual).terms) {
        (void)monomial;
        if (!vanishes(coefficient, scale)) return false;
    }
    return true;
}

// ── The univariate case ──────────────────────────────────────────────────────

// `(-b +/- sqrt(disc)) / (2*a)`, built as written rather than simplified: the
// two branches must remain visibly one formula with one sign flipped, and
// `@simplify` composes over the result to choose a numerically good spelling —
// including the cancellation-safe rearrangement, which is its job and not this
// unit's. Note that the numerically stable form needs the SIGN of `b`, which is
// a branch rather than an expression, so it could not be built here even if this
// were the right place: an expression node holds no conditional. That belongs to
// 3-2R, which materialises statements.
TermPtr quadraticRoot(const TermPtr& a, const TermPtr& b, const TermPtr& disc,
                      bool plus) {
    const TermPtr radical = makeCall("sqrt", { disc });
    const TermPtr numerator =
        makeAdd({ makeNeg(b), plus ? radical : makeNeg(radical) });
    return simplify(makeDiv(numerator, makeMul({ makeNum(2.0), a })));
}

// ── Isolation by inverting a chain ───────────────────────────────────────────

// The inverse of a single-argument builtin, as a function of the value the call
// is known to take. Deliberately the mirror of symbolic_term's
// builtinDerivative, and deliberately much shorter: a builtin belongs here only
// when its inverse is ITSELF a builtin, because an isolated unknown has to be
// expressible in the language it is being compiled into.
//
// `abs`, `floor`, `ceil`, `round` and `trunc` are absent and stay absent. They
// are not injective, so "the" inverse does not exist — `abs(x) = 3` has two
// solutions and `floor(x) = 3` has an interval of them — and answering with one
// branch would be the invented answer this operator exists not to give.
//
// PRINCIPAL BRANCH ONLY, stated because it is a real limitation rather than a
// detail: `sin(x) = c` has infinitely many solutions and this returns
// `asin(c)`. Every CAS makes this choice; what matters is that it is written
// down, because a model whose parameter belongs on another branch will get a
// silently wrong answer here and the reader has to know to look.
TermPtr builtinInverse(const std::string& fn, const TermPtr& value) {
    if (fn == "sin")   return makeCall("asin", { value });
    if (fn == "cos")   return makeCall("acos", { value });
    if (fn == "tan")   return makeCall("atan", { value });
    if (fn == "asin")  return makeCall("sin", { value });
    if (fn == "acos")  return makeCall("cos", { value });
    if (fn == "atan")  return makeCall("tan", { value });
    if (fn == "exp")   return makeCall("ln", { value });
    if (fn == "ln")    return makeCall("exp", { value });
    if (fn == "sqrt")  return makePow(value, makeNum(2.0));
    // The accuracy pair inverts into the accuracy pair, not into exp/ln. The
    // whole point of expm1 is a small value near zero, and inverting it as
    // `ln(1 + v)` would throw away the cancellation the pair exists to avoid at
    // exactly the argument it exists for.
    if (fn == "expm1") return makeCall("log1p", { value });
    if (fn == "log1p") return makeCall("expm1", { value });
    if (fn == "log10") return makePow(makeNum(10.0), value);
    return nullptr;
}

// Peel one invertible layer off `t`, given that `t` equals `value`.
//
// Returns the inner expression and updates `value` to what that inner
// expression must equal. Handles a call whose inverse is known, and a power
// whose exponent is a numeric constant free of the unknown. Returns nullptr when
// nothing can be peeled, which is the caller's signal to stop.
TermPtr peelLayer(const TermPtr& t, const std::string& unknown, TermPtr& value) {
    if (!t) return nullptr;

    if (t->kind == TermKind::Call && t->args.size() == 1) {
        const TermPtr inverse = builtinInverse(t->name, value);
        if (!inverse) return nullptr;
        value = simplify(inverse);
        return t->args.front();
    }

    // `u^n = v` gives `u = v^(1/n)`, and only for an ODD integer `n` is that the
    // whole truth. An even power loses the sign — `x^2 = 4` has two roots — so
    // it is declined here rather than answered with the positive one; the
    // polynomial path above already solves the square properly, which is where
    // such an equation belongs.
    if (t->kind == TermKind::Pow && t->args.size() == 2) {
        const TermPtr exponent = simplify(t->args[1]);
        if (!isNum(exponent) || referencesSymbol(exponent, unknown)) return nullptr;
        if (!isIntegerValue(exponent->number) ||
            std::fmod(exponent->number, 2.0) == 0.0) return nullptr;
        value = simplify(makePow(value, makeDiv(makeNum(1.0), exponent)));
        return t->args.front();
    }

    return nullptr;
}

// Isolate `unknown` by stripping invertible layers until what is left is a
// polynomial the path above can finish.
//
// WHY IT HANDS BACK rather than solving what it uncovers. Peeling `sin(2*x + 1)`
// down to `2*x + 1` leaves a linear equation, and there is already a correct
// solver for that. The alternative — recognising `a*u + b` here too — would be a
// second, weaker copy of the polynomial path, and the two would drift.
//
// The unknown must occur EXACTLY ONCE. `sin(x) + x` is not isolable by peeling
// at all, and the occurrence count is what says so before any work is done;
// without that guard, peeling would strip one occurrence and silently answer a
// different equation.
bool isolateUnknown(const TermPtr& equation, const std::string& unknown,
                    TermPtr& residual) {
    // Split the residual into the side holding the unknown and the value the
    // other side forces on it. This is the `lhs - rhs` an equation was dissolved
    // into, read back apart: the summands free of the unknown move over with
    // their signs flipped.
    std::vector<TermPtr> holding;
    std::vector<TermPtr> free;
    const TermPtr simplified = simplify(equation);
    const std::vector<TermPtr> summands =
        (simplified->kind == TermKind::Add) ? simplified->args
                                            : std::vector<TermPtr>{ simplified };
    for (const TermPtr& summand : summands) {
        if (referencesSymbol(summand, unknown)) holding.push_back(summand);
        else                                    free.push_back(summand);
    }
    if (holding.size() != 1) return false;

    TermPtr side = holding.front();
    TermPtr value = free.empty()
        ? makeNum(0.0)
        : simplify(makeNeg(free.size() == 1 ? free.front() : makeAdd(free)));

    // A constant factor on the unknown's side divides across before any layer
    // can be peeled: `2*sin(x) = 1` is `sin(x) = 0.5`. Only a factor entirely
    // free of the unknown may move, which the partition above does not
    // guarantee on its own.
    if (side->kind == TermKind::Mul) {
        std::vector<TermPtr> stay;
        std::vector<TermPtr> move;
        for (const TermPtr& factor : side->args) {
            if (referencesSymbol(factor, unknown)) stay.push_back(factor);
            else                                   move.push_back(factor);
        }
        if (stay.size() == 1 && !move.empty()) {
            side  = stay.front();
            value = simplify(makeDiv(value, makeMul(std::move(move))));
        }
    }

    bool peeled = false;
    while (true) {
        const TermPtr inner = peelLayer(side, unknown, value);
        if (!inner) break;
        side = inner;
        peeled = true;
    }
    if (!peeled) return false;

    // Back to a residual, so the polynomial path finishes the job and the answer
    // is verified against the ORIGINAL equation by the caller either way.
    residual = simplify(makeSub(side, value));
    return true;
}

// Candidate roots of one residual, WITHOUT verification. Split out from
// solveUnivariate so the isolation path below can feed it a rewritten residual
// while the verification still runs against the equation the programmer wrote —
// which is the only equation an answer is actually required to satisfy.
//
// Degree 1 and 2 only; see the header for why 3 and 4 are excluded on the
// purpose criterion rather than on difficulty.
bool polynomialCandidates(const TermPtr& equation, const std::string& unknown,
                          std::vector<Solution>& out, std::string& error) {
    // Clear denominators first, through the operators 3-2S already built. A
    // residual is zero exactly where its numerator is, PROVIDED the denominator
    // does not vanish there — and that proviso is discharged by verification
    // rather than by a side condition, which is why this is sound and cheap at
    // the same time.
    const TermPtr cleared = numeratorOf(togetherForm(simplify(equation)));

    VarPoly poly;
    if (!asVarPoly(cleared, unknown, poly)) {
        error = "'" + unknown + "' occurs inside something that cannot be "
                "inverted, or occurs more than once, so it cannot be isolated";
        return false;
    }

    double degree = 0.0;
    for (const auto& [exponent, coefficient] : poly) {
        (void)coefficient;
        if (!isIntegerValue(exponent) || exponent < 0.0) {
            error = "the equation is not a polynomial in '" + unknown +
                    "' after clearing denominators";
            return false;
        }
        if (exponent > degree) degree = exponent;
    }

    const auto coefficientAt = [&](double exponent) -> TermPtr {
        const auto it = poly.find(exponent);
        return (it == poly.end()) ? makeNum(0.0) : it->second;
    };

    // A leading coefficient that CANCELS drops the degree, which is why this
    // loops rather than switching once: `a*x^2 + x` with `a` bound to zero is a
    // linear equation, and only the zero test can say so.
    while (degree > 0.0 && provablyZero(coefficientAt(degree))) degree -= 1.0;

    if (degree == 0.0) {
        error = "the equation does not contain '" + unknown +
                "' once it is reduced, so it constrains nothing";
        return false;
    }
    if (degree > 2.0) {
        error = "the equation is of degree " +
                std::to_string(static_cast<long long>(degree)) + " in '" +
                unknown + "', and only degree 1 and 2 have a closed form worth "
                "emitting";
        return false;
    }

    std::vector<Solution> candidates;
    if (degree == 1.0) {
        candidates.push_back({ simplify(makeDiv(makeNeg(coefficientAt(0.0)),
                                                coefficientAt(1.0))) });
    } else {
        const TermPtr a = coefficientAt(2.0);
        const TermPtr b = coefficientAt(1.0);
        const TermPtr c = coefficientAt(0.0);
        const TermPtr disc = simplify(
            makeSub(makePow(b, makeNum(2.0)),
                    makeMul({ makeNum(4.0), a, c })));

        // A negative NUMERIC discriminant now has two COMPLEX roots
        // (BUCHAR/3-11). Until this phase the term algebra had no complex
        // numbers to return one in, and `@solve` said so — a refusal that named
        // its own gap and was the strongest evidence this phase had a consumer.
        //
        // THE PROMOTION IS THE OPERATOR'S, NOT THE FOLDER'S, and the distinction
        // is the phase's inherited constraint rather than an implementation
        // detail. `sqrt(0. - 1.)` still proves Undefined, because the domain
        // follows the operand and a real -1 is a real -1; the runtime agrees, and
        // `sqrt(x)` for `x: float = -1.` really is -nan(ind) there. What is
        // different here is that `@solve` is answering a question about ROOTS OF
        // A POLYNOMIAL, which the fundamental theorem of algebra puts in the
        // complex numbers whatever the coefficients were. So the widening is
        // written at the one site that has the standing to make it, in full
        // sight, rather than being obtained by loosening a fold that other
        // callers depend on.
        //
        // The radical is built as an exact imaginary constant rather than as
        // `sqrt` of a promoted operand: `sqrt(-4)` is `2*I` with no branch to
        // choose, and computing it as a real square root of the negated
        // discriminant keeps whatever exactness the coefficients had.
        if (isNum(disc) && disc->number < 0.0) {
            const TermPtr radical = makeCpx(0.0, std::sqrt(-disc->number));
            const TermPtr twiceA = makeMul({ makeNum(2.0), a });
            // Negative branch first, for the same content-determined stability
            // the real branches below are ordered for (rule P6).
            candidates.push_back({ simplify(makeDiv(
                makeAdd({ makeNeg(b), makeNeg(radical) }), twiceA)) });
            candidates.push_back({ simplify(makeDiv(
                makeAdd({ makeNeg(b), radical }), twiceA)) });
            out = std::move(candidates);
            return true;
        }
        if (provablyZero(disc)) {
            candidates.push_back({ simplify(makeDiv(makeNeg(b),
                                                    makeMul({ makeNum(2.0), a }))) });
        } else {
            // Negative branch first. Content-determined and therefore stable
            // across both compilation modes (rule P6); the alternative — source
            // order, or whichever the algebra happened to build first — is not.
            candidates.push_back({ quadraticRoot(a, b, disc, /*plus=*/false) });
            candidates.push_back({ quadraticRoot(a, b, disc, /*plus=*/true) });
        }
    }

    out = std::move(candidates);
    return true;
}

// Solve one residual for one unknown: the polynomial path, and failing that the
// same path again on whatever isolation could uncover.
//
// The ORDER matters and is not arbitrary. Polynomial first means `x^2 - 4` is
// answered with both roots rather than being peeled to one, and it means a
// residual that is already polynomial never pays for a peeling attempt.
bool solveUnivariate(const TermPtr& equation, const std::string& unknown,
                     std::vector<Solution>& out, std::string& error) {
    std::vector<Solution> candidates;
    std::string polynomialError;
    if (!polynomialCandidates(equation, unknown, candidates, polynomialError)) {
        TermPtr isolated;
        if (!isolateUnknown(equation, unknown, isolated)) {
            error = polynomialError;
            return false;
        }
        candidates.clear();
        if (!polynomialCandidates(isolated, unknown, candidates, error))
            return false;
    }

    // Verified against the ORIGINAL equation in both paths. That is what makes
    // the isolation rewrite safe without proving anything about it: a peeled
    // layer that was not really invertible at this point, or a principal branch
    // that does not come back, fails here.
    for (const Solution& candidate : candidates) {
        if (!satisfies(equation, { unknown }, candidate)) {
            error = "a candidate solution could not be verified by substituting "
                    "it back into the equation";
            return false;
        }
    }
    out = std::move(candidates);
    return true;
}

// ── The linear system ────────────────────────────────────────────────────────

// One row of the coefficient matrix, plus the constant that belongs on the other
// side. Reads the equation through the 3-2F polynomial view, exactly as the
// univariate case does, so `(a + b)*x` and `a*x + b*x` are the same row.
//
// Refuses any monomial that carries two unknowns, an unknown to a power, or an
// unknown inside an opaque atom. That is the whole linearity test, and stating it
// over monomials rather than over the written shape is what makes it complete.
bool linearRow(const TermPtr& equation, const std::vector<std::string>& unknowns,
               std::vector<TermPtr>& row, TermPtr& constant, std::string& error) {
    std::map<std::string, std::size_t> columnOf;
    std::map<std::string, std::string> keyOf;
    for (std::size_t j = 0; j < unknowns.size(); ++j) {
        columnOf.emplace(unknowns[j], j);
        keyOf.emplace(canonicalKey(makeSym(unknowns[j])), unknowns[j]);
    }

    row.assign(unknowns.size(), makeNum(0.0));
    constant = makeNum(0.0);

    const TermPtr cleared = numeratorOf(togetherForm(simplify(equation)));
    for (const auto& [monomial, coefficient] : toPoly(cleared).terms) {
        std::vector<TermPtr> factors{ makeReal(coefficient) };
        const std::string* column = nullptr;

        for (const auto& [atom, exponent] : monomial) {
            const auto hit = keyOf.find(atom.key);
            if (hit != keyOf.end()) {
                if (exponent != 1.0 || column) {
                    error = "the system is not linear in its unknowns, and "
                            "nonlinear systems need a runtime solver rather than "
                            "a closed form";
                    return false;
                }
                column = &hit->second;
                continue;
            }
            for (const auto& unknown : unknowns) {
                if (!referencesSymbol(atom.term, unknown)) continue;
                error = "'" + unknown + "' occurs inside something the "
                        "polynomial view cannot look into, such as a call, so "
                        "the system is not linear in it";
                return false;
            }
            factors.push_back(exponent == 1.0
                ? atom.term
                : makePow(atom.term, makeReal(exponent)));
        }

        const TermPtr part = (factors.size() == 1) ? factors.front()
                                                   : makeMul(std::move(factors));
        if (column) {
            const std::size_t j = columnOf.at(*column);
            row[j] = makeAdd({ row[j], part });
        } else {
            constant = makeAdd({ constant, part });
        }
    }

    for (TermPtr& entry : row) entry = simplify(entry);
    constant = simplify(constant);
    return true;
}

// ── The work budget ──────────────────────────────────────────────────────────

// The work one solve has spent, shared by every determinant it evaluates, so
// a system split into many blocks is bounded as a whole rather than per block.
struct SolveBudget {
    std::size_t spent = 0;
    bool exhausted = false;
};

// Count `t`'s nodes into `n`, stopping once `n` passes `limit`. Occurrences are
// counted, not distinct nodes: a shared subterm is emitted once per occurrence,
// so that is the size the budget is about.
void countNodes(const TermPtr& t, std::size_t& n, std::size_t limit) {
    if (!t || n > limit) return;
    ++n;
    for (const TermPtr& arg : t->args) countNodes(arg, n, limit);
}

// Pay for one evaluated value. Returns false, and marks the budget exhausted,
// when the payment overdraws it.
bool charge(SolveBudget& budget, const TermPtr& value) {
    if (budget.exhausted) return false;
    std::size_t n = budget.spent;
    countNodes(value, n, kMaxSolveWork);
    budget.spent = n;
    if (budget.spent > kMaxSolveWork) budget.exhausted = true;
    return !budget.exhausted;
}

// ── The determinant ──────────────────────────────────────────────────────────

using Matrix = std::vector<std::vector<TermPtr>>;

// The determinant of a square submatrix, by cofactor expansion.
//
// WHY NOT GAUSSIAN ELIMINATION, which the phase roadmap named. Fraction-free
// (Bareiss) elimination is the standard answer for symbolic entries because it
// keeps them polynomial — but its exact division only cancels if the engine can
// divide polynomials, and simplify() deliberately cannot (polynomial GCD is
// @factor's territory, and 3-2S records that even @together stops short of it).
// An uncancelled Bareiss quotient is a WORSE expression than the cofactor sum it
// was meant to improve on. Elimination on exact NUMERIC pivots has no such
// problem, and is BUCHAR/3-26.
//
// TWO THINGS KEEP THE EXPANSION AFFORDABLE (BUCHAR/3-25). It expands along the
// row or column holding the most provably zero entries, because a zero entry
// skips its whole minor; a tridiagonal row has two non-zero entries however
// large the matrix. And it memoises each minor by the rows and columns it
// keeps, because every expansion order reaches the same minor along many
// paths: memoised, a dense n x n evaluates at most 2^n minors instead of n!.
// On a dense matrix no line holds a zero and the first row wins, so a dense
// expansion is exactly the one this function always performed.
class Determinant {
public:
    Determinant(const Matrix& m, SolveBudget& budget)
        : m_(m), budget_(budget) {
        zero_.resize(m.size());
        for (std::size_t i = 0; i < m.size(); ++i) {
            zero_[i].resize(m[i].size());
            for (std::size_t j = 0; j < m[i].size(); ++j)
                zero_[i][j] = provablyZero(m[i][j]);
        }
    }

    // The whole matrix. Null when the budget is exhausted.
    TermPtr whole() {
        std::vector<std::size_t> all(m_.size());
        for (std::size_t i = 0; i < all.size(); ++i) all[i] = i;
        return of(all, all);
    }

private:
    using Key = std::pair<std::vector<std::size_t>, std::vector<std::size_t>>;

    TermPtr of(const std::vector<std::size_t>& rows,
               const std::vector<std::size_t>& cols) {
        const std::size_t n = rows.size();
        if (n == 0) return makeNum(1.0);
        if (n == 1) return m_[rows[0]][cols[0]];

        Key key{ rows, cols };
        const auto hit = memo_.find(key);
        if (hit != memo_.end()) return hit->second;

        TermPtr value;
        if (n == 2) {
            value = simplify(makeSub(
                makeMul({ m_[rows[0]][cols[0]], m_[rows[1]][cols[1]] }),
                makeMul({ m_[rows[0]][cols[1]], m_[rows[1]][cols[0]] })));
        } else {
            value = expand(rows, cols);
            if (!value) return nullptr;
        }
        if (!charge(budget_, value)) return nullptr;
        memo_.emplace(std::move(key), value);
        return value;
    }

    // Choose the line with the most zeros. Rows are considered before columns
    // and earlier lines before later ones, and only a strictly larger count
    // displaces the choice, so the order is content-determined (rule P6).
    TermPtr expand(const std::vector<std::size_t>& rows,
                   const std::vector<std::size_t>& cols) {
        const std::size_t n = rows.size();
        bool alongRow = true;
        std::size_t line = 0;
        std::size_t mostZeros = 0;
        for (std::size_t p = 0; p < n; ++p) {
            std::size_t zeros = 0;
            for (std::size_t q = 0; q < n; ++q)
                if (zero_[rows[p]][cols[q]]) ++zeros;
            if (p == 0 || zeros > mostZeros) { line = p; mostZeros = zeros; }
        }
        for (std::size_t q = 0; q < n; ++q) {
            std::size_t zeros = 0;
            for (std::size_t p = 0; p < n; ++p)
                if (zero_[rows[p]][cols[q]]) ++zeros;
            if (zeros > mostZeros) { alongRow = false; line = q; mostZeros = zeros; }
        }

        std::vector<TermPtr> summands;
        for (std::size_t k = 0; k < n; ++k) {
            const std::size_t r = alongRow ? rows[line] : rows[k];
            const std::size_t c = alongRow ? cols[k] : cols[line];
            if (zero_[r][c]) continue;   // skip the whole minor, not just its term

            std::vector<std::size_t> minorRows;
            std::vector<std::size_t> minorCols;
            minorRows.reserve(n - 1);
            minorCols.reserve(n - 1);
            for (const std::size_t i : rows) if (i != r) minorRows.push_back(i);
            for (const std::size_t j : cols) if (j != c) minorCols.push_back(j);

            const TermPtr minor = of(minorRows, minorCols);
            if (!minor) return nullptr;
            const TermPtr cofactor = makeMul({ m_[r][c], minor });
            summands.push_back(((line + k) % 2 == 0) ? cofactor : makeNeg(cofactor));
        }
        if (summands.empty()) return makeNum(0.0);
        return simplify(makeAdd(std::move(summands)));
    }

    const Matrix& m_;
    SolveBudget& budget_;
    std::vector<std::vector<bool>> zero_;
    std::map<Key, TermPtr> memo_;
};

// ── The block-triangular decomposition ───────────────────────────────────────

// Which unknowns each equation actually contains, read from the coefficient
// matrix rather than from the written equations: a coefficient that cancels
// to zero is no occurrence, exactly as it is no term of the determinant.
using Incidence = std::vector<std::vector<std::size_t>>;

// One augmenting-path step of Kuhn's matching. Unknowns are tried in column
// order and equations in row order, so the matching is content-determined.
bool augment(std::size_t equation, const Incidence& uses,
             std::vector<char>& visited, std::vector<std::size_t>& equationOf,
             std::vector<std::size_t>& unknownOf, std::size_t none) {
    for (const std::size_t unknown : uses[equation]) {
        if (visited[unknown]) continue;
        visited[unknown] = 1;
        if (equationOf[unknown] == none ||
            augment(equationOf[unknown], uses, visited, equationOf, unknownOf,
                    none)) {
            equationOf[unknown] = equation;
            unknownOf[equation] = unknown;
            return true;
        }
    }
    return false;
}

// Tarjan's strongly connected components over equations, where an equation
// depends on the equation matched to each other unknown it contains. Tarjan
// completes a component only after every component it reaches, so the order
// it emits them in is the order they can be solved in.
class BlockOrder {
public:
    BlockOrder(const Incidence& uses, const std::vector<std::size_t>& unknownOf,
               const std::vector<std::size_t>& equationOf)
        : uses_(uses), unknownOf_(unknownOf), equationOf_(equationOf),
          index_(uses.size(), kUnvisited), low_(uses.size(), 0),
          onStack_(uses.size(), 0) {}

    std::vector<std::vector<std::size_t>> blocks() {
        for (std::size_t e = 0; e < uses_.size(); ++e)
            if (index_[e] == kUnvisited) visit(e);
        return std::move(blocks_);
    }

private:
    static constexpr std::size_t kUnvisited = static_cast<std::size_t>(-1);

    void visit(std::size_t e) {
        index_[e] = low_[e] = next_++;
        stack_.push_back(e);
        onStack_[e] = 1;
        for (const std::size_t unknown : uses_[e]) {
            if (unknown == unknownOf_[e]) continue;
            const std::size_t d = equationOf_[unknown];
            if (index_[d] == kUnvisited) {
                visit(d);
                low_[e] = std::min(low_[e], low_[d]);
            } else if (onStack_[d]) {
                low_[e] = std::min(low_[e], index_[d]);
            }
        }
        if (low_[e] != index_[e]) return;

        std::vector<std::size_t> block;
        while (true) {
            const std::size_t top = stack_.back();
            stack_.pop_back();
            onStack_[top] = 0;
            block.push_back(top);
            if (top == e) break;
        }
        std::sort(block.begin(), block.end());
        blocks_.push_back(std::move(block));
    }

    const Incidence& uses_;
    const std::vector<std::size_t>& unknownOf_;
    const std::vector<std::size_t>& equationOf_;
    std::vector<std::size_t> index_;
    std::vector<std::size_t> low_;
    std::vector<char> onStack_;
    std::vector<std::size_t> stack_;
    std::vector<std::vector<std::size_t>> blocks_;
    std::size_t next_ = 0;
};

// ── The linear system ────────────────────────────────────────────────────────

std::string budgetError(std::size_t coupled) {
    return "solving for the " + std::to_string(coupled) +
           " unknowns this system couples together would cost more than the "
           "work budget of " + std::to_string(kMaxSolveWork) +
           ", which is beyond what a closed form is worth emitting; assemble "
           "the system and call a runtime solver instead";
}

// Solve the system block by block (BUCHAR/3-25, DG-3-25-A).
//
// WHY DECOMPOSE FIRST. A model is large mostly because of bookkeeping: an
// equation such as `v3 = r3 * i3` couples two unknowns, and a network of a few
// dozen of them has a coupled core of two or three. Matching every equation to
// an unknown and taking the strongly connected components of what remains is
// the block lower triangular (BLT) ordering equation-based modelling compilers
// use. Each block is a small square system, solved by Cramer's rule with the
// unknowns of earlier blocks already known; a system that does not decompose
// is one block, and solved exactly as before.
//
// A STRUCTURALLY singular system has no perfect matching — some set of
// equations contains fewer unknowns than it has members — and is refused here
// with the same reason as a numerically singular block: no unique solution.
//
// Cramer's rule within a block. The singular case is a decline rather than an
// answer: a zero determinant means the tangent system has no unique solution,
// and inventing one would compile a wrong update into a Newton iteration.
bool solveLinearSystem(const std::vector<TermPtr>& equations,
                       const std::vector<std::string>& unknowns,
                       std::vector<Solution>& out, std::string& error) {
    const std::size_t n = unknowns.size();
    Matrix a;
    std::vector<TermPtr> rhs;
    a.reserve(n);
    rhs.reserve(n);

    for (const TermPtr& equation : equations) {
        std::vector<TermPtr> row;
        TermPtr constant;
        if (!linearRow(equation, unknowns, row, constant, error)) return false;
        a.push_back(std::move(row));
        // The residual is `A*u + c`, so the right-hand side of `A*u = ...` is
        // the negated constant. Done once here rather than at each column
        // replacement below, where it would be four chances to forget a sign.
        rhs.push_back(simplify(makeNeg(constant)));
    }

    Incidence uses(n);
    for (std::size_t i = 0; i < n; ++i)
        for (std::size_t j = 0; j < n; ++j)
            if (!provablyZero(a[i][j])) uses[i].push_back(j);

    const std::size_t none = n;
    std::vector<std::size_t> equationOf(n, none);
    std::vector<std::size_t> unknownOf(n, none);
    for (std::size_t i = 0; i < n; ++i) {
        std::vector<char> visited(n, 0);
        if (augment(i, uses, visited, equationOf, unknownOf, none)) continue;
        error = "the system is singular, so it has no unique solution";
        return false;
    }

    // Each block is solved, and verified, with the unknowns of earlier blocks
    // left as FREE SYMBOLS, and only then are their answers substituted in.
    //
    // WHY NOT SUBSTITUTE FIRST. Carrying an earlier block's answer into a later
    // block's right-hand side makes every later determinant, and every later
    // verification, work on an expression that grows along the chain: a chain
    // of twenty one-unknown blocks took 87 s that way. Solved in its own terms
    // each block is as small as it is written.
    //
    // WHY THIS IS STILL A PROOF. A block's equations contain only its own
    // unknowns and earlier ones - the ordering guarantees it - so a block
    // answer verified with the earlier unknowns free satisfies its equations
    // IDENTICALLY in them, and therefore at the values the earlier blocks
    // verified for them. Substituting introduces no new division: a block's
    // denominator is its determinant, which holds coefficients only.
    SolveBudget budget;
    Solution solution(n);
    std::map<std::string, TermPtr> known;
    for (const std::vector<std::size_t>& block :
         BlockOrder(uses, unknownOf, equationOf).blocks()) {
        std::vector<std::size_t> columns;
        columns.reserve(block.size());
        for (const std::size_t e : block) columns.push_back(unknownOf[e]);
        std::sort(columns.begin(), columns.end());

        // The block's own matrix, and its right-hand side with every unknown
        // an earlier block solved moved across, still as a symbol. A block
        // never contains an unknown a LATER block solves: that is what the
        // ordering guarantees.
        Matrix sub;
        std::vector<TermPtr> subRhs;
        sub.reserve(block.size());
        subRhs.reserve(block.size());
        for (const std::size_t e : block) {
            std::vector<TermPtr> line;
            line.reserve(columns.size());
            for (const std::size_t j : columns) line.push_back(a[e][j]);
            sub.push_back(std::move(line));

            std::vector<TermPtr> parts{ rhs[e] };
            for (const std::size_t j : uses[e]) {
                if (std::binary_search(columns.begin(), columns.end(), j))
                    continue;
                parts.push_back(makeNeg(makeMul({ a[e][j], makeSym(unknowns[j]) })));
            }
            subRhs.push_back(parts.size() == 1 ? parts.front()
                                               : simplify(makeAdd(std::move(parts))));
        }

        const TermPtr det = Determinant(sub, budget).whole();
        if (!det) {
            error = budgetError(block.size());
            return false;
        }
        if (provablyZero(det)) {
            error = "the system is singular, so it has no unique solution";
            return false;
        }

        Solution local(n);
        for (std::size_t k = 0; k < columns.size(); ++k) {
            Matrix replaced = sub;
            for (std::size_t i = 0; i < replaced.size(); ++i)
                replaced[i][k] = subRhs[i];
            const TermPtr numerator = Determinant(replaced, budget).whole();
            if (!numerator) {
                error = budgetError(block.size());
                return false;
            }
            local[columns[k]] = simplify(makeDiv(numerator, det));
        }

        for (const std::size_t e : block) {
            if (satisfies(equations[e], unknowns, local)) continue;
            error = "a candidate solution could not be verified by substituting "
                    "it back into the system";
            return false;
        }

        // Charged after composition, because the composed answer is what is
        // emitted: a chain whose blocks are each one unknown still pays for
        // the expression its last answer has grown into.
        for (const std::size_t j : columns) {
            solution[j] = known.empty()
                ? local[j]
                : simplify(substituteSymbols(local[j], known));
            if (!charge(budget, solution[j])) {
                error = budgetError(block.size());
                return false;
            }
        }
        for (const std::size_t j : columns) known.emplace(unknowns[j], solution[j]);
    }

    out.clear();
    out.push_back(std::move(solution));
    return true;
}

} // namespace

bool solveSystem(const std::vector<TermPtr>& equations,
                 const std::vector<std::string>& unknowns,
                 std::vector<Solution>& out, std::string& error) {
    if (unknowns.empty() || equations.empty()) {
        error = "there is nothing to solve";
        return false;
    }
    if (equations.size() != unknowns.size()) {
        error = "the system has " + std::to_string(equations.size()) +
                " equation(s) and " + std::to_string(unknowns.size()) +
                " unknown(s); a solution needs exactly as many equations as "
                "unknowns";
        return false;
    }

    // One unknown takes the univariate path even though the linear one would
    // also accept it, because only the univariate path can return the SECOND
    // root of a quadratic. The linear reading would silently answer a strictly
    // smaller question.
    if (unknowns.size() == 1)
        return solveUnivariate(equations.front(), unknowns.front(), out, error);

    return solveLinearSystem(equations, unknowns, out, error);
}

} // namespace bucle::langs::buchar::symbolic
