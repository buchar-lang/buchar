// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_solve.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_SOLVE_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_SOLVE_HPP

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// Equation solving (BUCHAR/3-2X, decision gate DG-3-S).
//
// WHY THIS IS ITS OWN UNIT, on symbolic_integral's reasoning. Solving is a
// SEARCH over a rule table that can come back empty, not a structural recursion
// that always answers, and it is the inverse of a map that is neither injective
// nor surjective. It also has something no other operator here has: a solution
// SET, whose size is a property of the equation rather than of the caller.
//
// WHY IT IS MOSTLY A CONSUMER. The load-bearing operation of every elimination
// algorithm is the zero test — "did this coefficient cancel" — and that is
// exactly what the 3-2F decision layer was built to answer. Nothing here
// re-derives it, and nothing here decides how an answer should be SPELLED
// either: the results come back simplified because elimination has to simplify
// as it goes to bound expression swell, and `@simplify[goal = ...]` composes
// over them to choose a numerically good shape. Deciding and presenting stay
// split, as they have since 3-2F.
//
// WHAT IS IN SCOPE, and why that is the whole list. The purpose criterion is
// evaluation speed and floating-point accuracy in emitted code, not coverage of
// a textbook:
//
//   - a LINEAR SYSTEM of n equations in n unknowns, which is the tangent solve
//     a Newton step needs and the reason the phase exists. It is split into
//     its block-triangular order first and each block solved by Cramer's rule,
//     bounded by a work budget rather than by a count of unknowns
//     (BUCHAR/3-25);
//   - a UNIVARIATE polynomial of degree 1 or 2;
//   - ISOLATION of an unknown inside a chain of invertible calls.
//
// Degree 3 and 4 closed forms are excluded on the purpose criterion rather than
// on difficulty: Cardano's form is numerically worse than the iteration it would
// replace, so emitting it would make the compiler's answer the wrong one. General
// nonlinear systems are Groebner-basis territory and permanently out of scope.
// Numeric root-finding is refused as a silent fallback for DG-3-H's reason: it
// would change what the operator RETURNS, from a formula to an approximation
// with unstated error, invisibly.
//
// EVERY ANSWER IS VERIFIED BY SUBSTITUTION before it is returned — the discipline
// `@integrate` applies by differentiating and `@factor` by re-multiplying. It is
// nearly free here, since substituteSymbols and canonicalForm both already exist,
// and it converts every rule-table slip into a decline instead of a wrong formula
// compiled into a numerical model. It also discharges the one unsoundness the
// rational-equation path would otherwise introduce: clearing a denominator can
// invent a root that makes that denominator vanish, and such a root fails the
// substitution check. The price is stated rather than discovered: the check can
// produce false NEGATIVES where canonicalForm cannot prove a correct solution
// equal to zero, so a decline does not always mean "unsupported". That is the
// safe direction.
// ─────────────────────────────────────────────────────────────────────────────

// One solution of a system: one term per unknown, positionally aligned with the
// `unknowns` vector the caller passed. A univariate equation has a one-element
// solution; a system of three has three.
using Solution = std::vector<TermPtr>;

// Solve `equations` (each read as a residual equal to zero) for `unknowns`.
//
// The result is the solution SET, and its size is a property of the equations:
// one entry for a linear system, two for a quadratic with distinct roots, one
// for a repeated root. An empty result is never returned — no solution is a
// decline, with a reason.
//
// ORDER IS CONTENT-DETERMINED, which rule P6 requires: the unknowns keep the
// caller's order inside each solution, and the branches of a quadratic are
// ordered by the sign of the radical, negative first. Nothing is keyed on a
// pointer or a hash anywhere below.
//
// Returns false and writes `error` when no rule applies, when the system is not
// square or is singular, when solving it would exceed the work budget, or when
// a candidate solution fails verification. `error` is a sentence
// fragment naming the scope, in `@factor`'s and `@integrate`'s voice; the caller
// positions it.
bool solveSystem(const std::vector<TermPtr>& equations,
                 const std::vector<std::string>& unknowns,
                 std::vector<Solution>& out, std::string& error);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_SOLVE_HPP
