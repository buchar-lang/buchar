// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_integral.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_INTEGRAL_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_INTEGRAL_HPP

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <string>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// Antidifferentiation (BUCHAR/3-2L, decision gate DG-3-H).
//
// WHY THIS IS ITS OWN UNIT. Every other calculus operation in the engine is a
// structural recursion that always answers: differentiate() maps each node kind
// to one rule, and the only way it fails is by meeting a construct whose
// derivative is not expressible. Integration is not that shape. It is a SEARCH
// over a rule table, it is the inverse of a map that is neither injective nor
// surjective, and it can come back empty for an integrand that has a perfectly
// good antiderivative this table does not know. That is a different kind of
// object from `differentiate`, and it earns the separation symbolic_poly,
// symbolic_rewrite and symbolic_match already have — one unit per question.
//
// WHY IT DECLINES RATHER THAN APPROXIMATING (DG-3-H, resolved 2026-08-03). The
// tempting fallback is numeric quadrature when everything is a number, and it
// would not even cost a runtime call — `@integrate[x = 0..1](exp(-x^2.))` has
// numeric bounds and no free symbols, so quadrature would fold to a literal
// double at compile time. It is refused anyway, because it would silently
// change the KIND of answer the operator returns: `@text` would show a number
// where the reader expects a formula, and the approximation error would be
// invisible at the call site. An explicit `method = numeric, points = n` opt-in
// is a later, separately gated phase. Until then a decline is a positioned
// error naming the supported scope, in `@factor`'s voice.
//
// WHAT IS IN SCOPE, and why that is the whole list:
//
//   - linearity: a sum integrates term by term, and a factor free of the
//     variable comes out;
//   - the power rule over the polynomial view, `x^n -> x^(n+1)/(n+1)`, for any
//     exponent except -1;
//   - `1/u -> ln(u)/a` for a linear `u`. Deliberately `ln(u)` and not
//     `ln(|u|)`: BUCHAR has no symbolic absolute value in the term algebra, and
//     inventing one for this rule alone would be a language feature smuggled in
//     as an integration rule. Standard CAS behaviour, and stated rather than
//     hidden;
//   - the linear-argument chain rule for `(a*x+b)^n`, `exp(u)`, `sin(u)` and
//     `cos(u)`, each divided by `a`;
//   - integration by parts for polynomial x {`exp`, `sin`, `cos`} of a linear
//     argument, which terminates STRUCTURALLY — differentiating the polynomial
//     factor lowers its degree, so the recursion is bounded by that degree and
//     needs no fuel counter, unlike limitAt's kMaxLHopital.
//
// LINEARITY OF THE ARGUMENT IS A POLYNOMIAL QUESTION, NOT A MATCHING ONE. The
// roadmap for this phase predicted symbolic_match would be the rule table's
// customer. It is not, for the reason the 3-2I identity table was not either:
// matchTerm binds a pattern variable to any subterm and supports no side
// conditions, so `exp(A*x + B)` cannot express its own precondition (`A` and `B`
// free of `x`), and Add/Mul matching is first-fit with no backtracking. Reading
// the coefficients out of toPoly() answers the question exactly and cheaply.
//
// EVERY ANSWER IS VERIFIED BY DIFFERENTIATION. Before returning, the
// antiderivative is differentiated and compared against the integrand in
// canonical form — the same discipline factorForm applies when it verifies by
// re-multiplication. It is nearly free and it converts every rule-table slip
// into a decline instead of a wrong formula compiled into a numerical model.
// The price is stated rather than discovered: the check can produce false
// NEGATIVES where canonicalForm cannot prove a correct antiderivative equal, so
// a decline does not always mean "unsupported". That is the safe direction.
// ─────────────────────────────────────────────────────────────────────────────

// The indefinite integral of `t` with respect to `var`.
//
// NO CONSTANT OF INTEGRATION. `@integrate[x](2.*x)` is `x^2`, not `x^2 + C`:
// there is no way to bind `C` at the call site, and materialising a free symbol
// the programmer never wrote would be reported as an unknown identifier by name
// resolution. Standard CAS behaviour, and the only one that composes here.
//
// Returns nullptr and writes `error` when no rule applies, following
// differentiate()'s convention rather than inventing a second one.
TermPtr integrateTerm(const TermPtr& t, const std::string& var, std::string& error);

// The definite integral of `t` over `lower .. upper`.
//
// EVALUATED THROUGH limitAt, NEVER THROUGH substituteSymbols. This is 3-2J's
// lesson applied rather than relearned: substituting a bound into `-1/x` at 0
// hits the same simplifyPow/simplifyMul path that once returned `0` for
// `sin(x)/x`. Going through limitAt makes this inherit every honest decline
// `@limit` already knows, and it costs nothing in the ordinary case — limitAt
// returns simplify(substituted) outright when nothing hazardous is in there, so
// the L'Hopital machinery engages only where it is actually needed.
//
// A bound may be any expression, including one mentioning OTHER integration
// variables — that is what makes an iterated integral over a variable region
// expressible. It may not mention `var` itself; limitAt already refuses that.
TermPtr definiteIntegral(const TermPtr& t, const std::string& var,
                         const TermPtr& lower, const TermPtr& upper,
                         std::string& error);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_INTEGRAL_HPP
