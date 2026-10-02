// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_poly.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_POLY_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_POLY_HPP

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <map>
#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// The algebraic decision layer (BUCHAR/3-2F, decision gate DG-3-F option C).
//
// WHY THIS EXISTS. simplify() in symbolic_term collects like terms by the
// *syntactic* key of each summand, which cannot decide equality: it flattens a
// nested Add into its parent sum but leaves `(-1) * (x + y)` intact, so the two
// sides of `(x + y) - (x + y)` are filed under different keys and never cancel.
// The deeper symptom is that `(x+y) + (x+y)` and `3 * (x+y)` — the same kind of
// expression — reached two structurally different answers, which is what having
// no normal form looks like. Deciding "is this zero" needs a canonical form, and
// for +, *, ^ over a commutative ring that form is the fully expanded, ordered
// sum of monomials built here.
//
// WHY IT IS NOT THE OUTPUT. The Symbolic VM exists to prepare expressions for
// *numerical evaluation*, ranked by evaluation speed and floating-point
// accuracy. The expanded form is usually the worst answer by both measures:
// `(x + y)^2` is one add and one multiply and is cancellation-safe, while
// `x^2 + 2*x*y + y^2` is two adds, three multiplies, and a catastrophic
// cancellation when `x ≈ -y`. So the canonical form is used as a *decision
// procedure* and the answer is chosen by cost — see simplifyForEvaluation.
//
// DOMAIN ASSUMPTIONS. Exactly those simplify() already makes, deliberately not
// one more: exponents of a common base add, and `(b^p)^q` is `b^(p*q)`. Any
// power the existing simplifier would not distribute becomes an opaque atom
// here rather than being distributed under a weaker precondition.
// ─────────────────────────────────────────────────────────────────────────────

// An opaque factor: anything the polynomial view cannot look inside. A free
// symbol, a call (`sin(x)`), or a power the domain assumptions do not license
// (`x^y`, `(2*x)^0.5`). The key is canonicalKey(term), cached because it both
// orders the monomial and decides atom identity — two spellings of the same
// atom must share a key or they cannot cancel.
struct Atom {
    TermPtr     term;
    std::string key;
};

inline bool operator<(const Atom& a, const Atom& b) {
    return a.key < b.key;
}

// An exponent is a Real since BUCHAR/3-16 (DG-3-15-B reopened), so it carries
// its exactness as a coefficient does: `x^(1/3) * x^(1/3)` is the exact
// `x^(2/3)` here, as it is in simplify. Two exponents are alike, and order, by
// VALUE - the double an exact exponent rounds to - which is the identity the
// view always used, so an exponent's exactness never decides which monomials
// combine. These comparisons exist for that one purpose.
inline bool operator<(const Real& a, const Real& b) { return a.value < b.value; }
inline bool operator==(const Real& a, const Real& b) { return a.value == b.value; }
inline bool operator!=(const Real& a, const Real& b) { return !(a == b); }

// A product of atoms: atom → exponent. A zero exponent is erased rather than
// stored, so `x * x^-1` leaves no trace and the empty monomial is the constant
// one. Ordering is by atom key, so it is a function of the content alone —
// dynamic and hardcoded mode must synthesise byte-identical trees (rule P6),
// which rules out anything keyed on pointers or insertion order.
using Monomial = std::map<Atom, Real>;

// A sum of monomials: monomial → coefficient. A coefficient that reaches zero is
// erased, and that single line is where cancellation actually happens. The empty
// polynomial is the value 0.
//
// A coefficient is a Real since BUCHAR/3-15, so it carries its exactness: the
// canonical form of `x/3 + x/6` is the exact `x/2`, and a residual built from an
// exact solution cancels to an empty map rather than to a coefficient one ULP
// off zero. Exponents are exact too since BUCHAR/3-16, so this view and
// simplify add the same exact rationals.
struct Poly {
    std::map<Monomial, Real> terms;
};

// Every term has a polynomial view, so this is total: whatever cannot be looked
// inside becomes an atom. Two budget limits (product size and expansion
// exponent) cause an oversized subexpression to be taken as an atom as well;
// the result is still *equal* to the input, just less canonical. That is the
// deliberate failure mode — degrade the normalisation, never the meaning.
//
// Since BUCHAR/3-2I this entry point also applies the functional identities
// below, so every consumer of the polynomial view agrees about what is equal to
// what. See reduceFunctionalIdentities.
Poly toPoly(const TermPtr& t);

// The built-in identity table (BUCHAR/3-2I, decision gate DG-3-L option B).
//
// WHY IT IS HERE AND NOT IN THE MATCHER. `sin(u)^2 + cos(u)^2 → 1` looks like a
// pattern-matching problem and is not one: finding those two summands among the
// summands of a larger sum is associative-commutative matching, which is
// exponential in general and explicitly out of scope for symbolic_match. Over
// the monomial map it is a lookup — erase `R*sin(u)^2` and `R*cos(u)^2` when
// they share a remainder and a coefficient, and add `R` — which is why
// `a*sin(x)^2 + a*cos(x)^2 + b` reduces here and could not there.
//
// WHY IT IS IN THE DECISION LAYER RATHER THAN THE PRESENTATION LAYER. Because
// the question it answers is "are these equal", not "how should this be
// spelled". `@canonical` is documented as the equality test, and an equality
// test that cannot see the Pythagorean identity is wrong about a class of
// expressions rather than merely conservative about them. `@expand` follows it,
// as the note above requires anything changing the canonical form to consider.
//
// Applied to a fixed point: each reduction removes two monomials and adds one,
// so the map strictly shrinks and the loop terminates, and a second call finds
// nothing left to do — which is what keeps `@simplify` idempotent.
void reduceFunctionalIdentities(Poly& p);

// Rebuild a term. The result is passed through simplify() on the way out so it
// obeys exactly the ordering and placement conventions every other term in the
// engine obeys (coefficient first, constant summand last, children sorted by
// canonical key) rather than a second set invented here.
TermPtr fromPoly(const Poly& p);

// The canonical form: always fully expanded and canonically ordered. This is
// `@canonical`. Two expressions are algebraically equal (under the domain
// assumptions above) iff their canonical forms have the same canonicalKey.
TermPtr canonicalForm(const TermPtr& t);

// `@simplify` itself lives in symbolic_rewrite: choosing a spelling is a
// different question from deciding equality, and BUCHAR/3-2H made the split
// physical. The prediction recorded here when the two-candidate comparison
// first shipped held — the *shape* survived, "generate candidates and rank by
// cost", and only the candidate set and the cost model grew. What did not
// survive is the assumption that one cost model can rank for every caller; see
// symbolic_rewrite's Goal.
//
// This unit stays the decision procedure and keeps no opinion about output.

// ── Views of the polynomial (BUCHAR/3-2G) ────────────────────────────────────
//
// Three operators, no new algebra: each reads the structure above differently.
// They live here rather than in the pass because they are policy-free — no
// diagnostics, no operator rules — exactly as substituteSymbols is.

// The expanded form — and in this engine that IS the canonical form, so
// `@expand` and `@canonical` return the same term. This is stated rather than
// hidden behind two functions: an attempt to give `@expand` a weaker meaning (to
// distribute over sums without normalising the insides of a call) was
// implemented and then removed, because simplify() has normalised call arguments
// since 3-1 and fromPoly ends with simplify() — the distinction was
// unobservable, and a knob that does nothing is worse than a documented
// coincidence.
//
// The two operators stay separate because they answer different questions and
// will diverge in their neighbours rather than in themselves: `@canonical` is
// the equality test, and `@expand` is the named inverse of `@factor`
// (BUCHAR/3-2K). Anything that changes the canonical form must consider whether
// `@expand` should follow it.
TermPtr expandedForm(const TermPtr& t);

// Group by the powers of the named symbols: every monomial carrying the same
// `x^n * y^m` is gathered under one coefficient. `@collect[x](a*x + b*x + c)`
// is `(a + b) * x + c`.
//
// A name that occurs nowhere contributes only the zeroth-power group, which
// makes the whole call a no-op — the same "a key that binds nothing does
// nothing" rule @substitute settled on (DG-3-E3, revised). Names that are not
// plain symbols in the expression simply never match.
//
// The grouped coefficient stays a sum rather than being redistributed, which is
// the point of the operator and also the precursor of Horner form (BUCHAR/3-2H).
TermPtr collectBySymbols(const TermPtr& t, const std::vector<std::string>& names);

// ── The univariate view ──────────────────────────────────────────────────────
//
// A polynomial in ONE variable: exponent → coefficient term. The coefficient is
// an ordinary term that does not mention the variable, so `a*x^2 + sin(k)*x` is
// { 2: a, 1: sin(k) }. Ordered by exponent, which makes any term-by-term walk
// emit its summands in ascending degree deterministically (rule P6: both
// compilation modes must synthesise byte-identical trees).
using VarPoly = std::map<double, TermPtr>;

// Read `t` as a polynomial in `var`. Built on toPoly rather than beside it: that
// is what sees `(x + 1)^2` and `x*(x + 1)` as polynomials at all, since
// expansion is toPoly's whole job and re-deriving it would be a second, weaker
// copy of it.
//
// Fails when any atom other than the variable itself mentions the variable:
// `sin(x)` and `(x + 1)^-1` are atoms the polynomial view cannot look inside,
// and an expression containing one is not a polynomial however its coefficients
// read. That is exactly the boundary the callers need — each falls through to
// its own rule table instead.
//
// Negative and fractional exponents are REPORTED, not refused: this answers what
// the expression is, and which degrees a caller can use is that caller's policy.
// `@integrate`'s power rule wants non-negative integers; `@solve` multiplies
// through by the denominator first and then wants the same. Two customers, one
// view — which is why it lives here and not in either of them.
bool asVarPoly(const TermPtr& t, const std::string& var, VarPoly& out);

// The coefficient of one power product: `powers` maps a symbol name to the
// exponent it must carry *exactly*. `@coefficient[x:2](a*x^2 + b*x)` is `a`.
// A symbol absent from a monomial counts as exponent zero, so `[x:0]` selects
// precisely the terms free of `x`. Monomials that do not match contribute
// nothing, so an absent power product yields 0.
TermPtr coefficientOf(const TermPtr& t, const std::map<std::string, double>& powers);

// ── Factoring (BUCHAR/3-2K) ──────────────────────────────────────────────────
//
// `@expand`'s named inverse, and the one operator here that is allowed to fail.
//
// WHAT IS IN SCOPE, AND WHY THAT IS THE WHOLE LIST. Expansion is total: every
// expression has exactly one expanded form and toPoly computes it by
// distribution. Factoring is the inverse of a map that is neither injective nor
// surjective, so it is a search that can come back empty. Full multivariate
// factorisation over the integers is square-free decomposition followed by
// Hensel lifting and a combinatorial recombination that is exponential in the
// number of modular factors — a computer-algebra subsystem in its own right,
// permanently out of scope. There is a second reason it could not be built here
// even if it were wanted: a Poly's exponents are `double` and its coefficients
// are exact only as rationals bounded by 2^53 (BUCHAR/3-15), so there is no
// unbounded integer domain to lift in. What is implemented is exactly
// what survives floating-point coefficients, each step either guarded on exact
// integers or a pure structural pattern:
//
//   - the numeric content: the GCD of integral coefficients;
//   - the common monomial factor: the least exponent each atom carries;
//   - univariate square-free and rational-root factorisation, over an exact
//     integer coefficient vector, verified by re-multiplication;
//   - the two-term special forms, difference of squares and difference or sum
//     of cubes, which are patterns rather than searches and therefore work
//     multivariately where nothing else here does.
//
// WHY THREE OUTCOMES RATHER THAN A TERM. A factorisation that was not found and
// an operand that was already factored return the same thing — the input — and
// the caller must be able to tell them apart. `@factor` turns Declined into a
// positioned error, because a silent return would leave the reader unable to
// distinguish "this is irreducible" from "this engine does not factor that";
// simplifyForGoal turns it into no candidate at all. AlreadyFactored is not a
// decline but a decided answer: a single monomial is already a product, and a
// polynomial of total degree at most one has no non-trivial factorisation over
// any ring, so `@factor(x + y)` succeeds and returns its operand.
enum class FactorOutcome {
    Factored,          // `out` is a product of two or more non-trivial factors
    AlreadyFactored,   // `out` is the operand, and that is provably the answer
    Declined           // `out` is the operand, and no rule could decide
};

// The result is assembled by hand and deliberately NOT passed through
// simplify(), for collectBySymbols' reason: simplify() orders a product's
// factors by canonical key, and the reading order here — numeric content, then
// the common monomial, then the polynomial factors — is what the operator is
// for. Determinism is unaffected; every ordering below is content-determined
// (rule P6).
FactorOutcome factorForm(const TermPtr& t, TermPtr& out);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_POLY_HPP
