// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_poly.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_POLY_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_POLY_HPP

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <map>
#include <string>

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

// A product of atoms: atom → exponent. A zero exponent is erased rather than
// stored, so `x * x^-1` leaves no trace and the empty monomial is the constant
// one. Ordering is by atom key, so it is a function of the content alone —
// dynamic and hardcoded mode must synthesise byte-identical trees (rule P6),
// which rules out anything keyed on pointers or insertion order.
using Monomial = std::map<Atom, double>;

// A sum of monomials: monomial → coefficient. A coefficient that reaches zero is
// erased, and that single line is where cancellation actually happens. The empty
// polynomial is the value 0.
struct Poly {
    std::map<Monomial, double> terms;
};

// Every term has a polynomial view, so this is total: whatever cannot be looked
// inside becomes an atom. Two budget limits (product size and expansion
// exponent) cause an oversized subexpression to be taken as an atom as well;
// the result is still *equal* to the input, just less canonical. That is the
// deliberate failure mode — degrade the normalisation, never the meaning.
Poly toPoly(const TermPtr& t);

// Rebuild a term. The result is passed through simplify() on the way out so it
// obeys exactly the ordering and placement conventions every other term in the
// engine obeys (coefficient first, constant summand last, children sorted by
// canonical key) rather than a second set invented here.
TermPtr fromPoly(const Poly& p);

// The canonical form: always fully expanded and canonically ordered. This is
// `@canonical`. Two expressions are algebraically equal (under the domain
// assumptions above) iff their canonical forms have the same canonicalKey.
TermPtr canonicalForm(const TermPtr& t);

// The form to hand to the numerical back end: the cheaper of the structural
// simplify() and the canonical form, by operationCount. This is `@simplify`.
//
// Choosing rather than always expanding is what keeps `(x + y)^2` and
// `3 * (x + y)` intact while still collapsing `(x + y) - (x + y)` to zero: an
// expansion that cancels always wins on cost, and an expansion that merely
// redistributes always loses. A tie keeps the structural form, so whatever
// factoring the programmer wrote survives unless expanding it actually pays.
//
// Provisional by design: BUCHAR/3-2H replaces the two-candidate comparison with
// a real cost-directed rewriter (Horner nesting, common-subexpression
// extraction, cancellation-avoiding identities). The *shape* of this function —
// generate candidates, rank by cost — is the part meant to survive.
TermPtr simplifyForEvaluation(const TermPtr& t);

// Rough count of the floating-point operations evaluating `t` would cost, used
// to rank candidate forms. Not a benchmark and not meant to be one: it has to
// order two spellings of one expression, which needs only that a multiply beat a
// libm call and that expansion be visibly more expensive than not expanding.
int operationCount(const TermPtr& t);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_POLY_HPP
