// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_rewrite.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_REWRITE_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_REWRITE_HPP

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <string>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// The numeric-quality rewriter (BUCHAR/3-2H, decision gate DG-3-G).
//
// This is the "present" half of the two-layer operator DG-3-F described:
// symbolic_poly *decides* (are these two expressions equal), and this unit
// *chooses a spelling* for the answer. The split matters because the two
// questions have different right answers — the fully expanded form decides
// equality and is usually the worst thing to hand a floating-point unit.
//
// WHY A GOAL PARAMETER. Two equally-correct spellings of one expression can
// disagree about which is better, and the disagreement is not resolvable by the
// compiler because it depends on what the caller is optimising for. The
// standing example is in the goldens: `(x + 1) * (x - 1)` is three operations,
// `x^2 - 1` is two, and at `x ≈ ±1` the second loses every significant digit.
// Neither answer is wrong; the call site knows which it wants.
//
// WHAT THE GOAL DOES *NOT* SELECT. It does not select a rewrite set. Every
// candidate shape and every identity below is generated regardless of goal, and
// the goal supplies only the order that ranks them. That is deliberate: a
// hardcoded "accuracy mode applies these four rules" would be a preference
// wearing a cost model's clothes, and it would silently apply a rewrite in the
// cases where it happens not to pay. Ranking makes each rewrite earn its place
// at each site — `sqrt(u) - sqrt(v)` rationalises when the numerator folds to a
// constant and is left alone when it does not, with no rule saying so.
// ─────────────────────────────────────────────────────────────────────────────

// The criterion that ranks two spellings of one expression.
//
//   Speed     — fewest operations; ties broken toward the safer shape.
//   Accuracy  — least cancellation risk; ties broken toward the cheaper shape.
//   Structure — do the algebra, leave the written shape alone. Not a numeric
//               goal and deliberately not named "readability": it is the only
//               spelling that returns an `^`-bearing form once the two numeric
//               goals strength-reduce, and it is exactly what `@simplify` meant
//               before this phase, so existing code has somewhere to stand.
enum class Goal { Speed, Accuracy, Structure };

// The accepted spellings, in the order the signature table advertises them.
// One definition, because the enum the validator offers the user and the enum
// the evaluator reads must not drift apart.
const std::vector<std::string>& goalSpellings();

// Default `accuracy`: a default must not silently trade away correctness. The
// failure mode it prevents is invisible at the call site, and the one it accepts
// is a bounded, visible extra operation that `[goal = speed]` reclaims.
constexpr Goal defaultGoal() { return Goal::Accuracy; }

// Parse a spelling. An unrecognised word yields defaultGoal(); validation has
// already refused it, so this is the "cannot happen" path, not a policy.
Goal goalFromSpelling(const std::string& text);

// What it costs to evaluate a term, in the two currencies that matter.
struct Cost {
    int ops  = 0;   // rough floating-point operation count
    int risk = 0;   // cancellation exposure; see cancellationRisk
};

Cost evaluationCost(const TermPtr& t);

// Rough count of the floating-point operations evaluating `t` would cost. Not a
// benchmark and not meant to be one: it has to order two spellings of one
// expression, which needs only that a libm call outweigh several multiplies and
// that a division outweigh a multiply.
//
// It charges a small integer power as repeated multiplication, which is true
// only because this unit *performs* that reduction — see strengthReduce. Left
// unreduced, `x^2` reaches the back end as `^` and lowers to a `pow()` call on
// the ordinary expression path (only a `derive` body strength-reduces during
// lowering), so before 3-2H the model was charging for an instruction sequence
// nobody emitted. The fix is the rewrite, not a bigger number.
int operationCount(const TermPtr& t);

// Exposure to catastrophic cancellation. Higher is worse.
//
// Absolute risk is not statically knowable — `x^2 - 1` is ruinous at `x ≈ ±1`
// and harmless everywhere else — so this does not try to score one expression in
// isolation. It ranks two spellings of the *same* expression, where the
// comparison is meaningful: it sums, over every sign-mixed sum, the largest
// total degree among that sum's summands. Degree is exactly how much
// amplification happened before the subtraction, which is what separates a
// catastrophic cancellation from a benign one — subtracting two cubes of a
// shared variable can annihilate every digit, subtracting a constant from a
// variable cannot.
//
// It ranks all four motivating cases the right way round: `x^2 - 1` (2) against
// `(x+1)*(x-1)` (1), `1 - cos(x)` (1) against `2*sin(x/2)^2` (0), and
// `sqrt(x+1) - sqrt(x)` (1) against its rationalised form (0).
int cancellationRisk(const TermPtr& t);

// `@simplify[goal = ...]`, and the whole of this unit's public behaviour.
//
// Generates the candidate spellings — the structural form, the expanded form,
// and the expanded form re-nested as a Horner polynomial — presents each, and
// returns the one the goal's order ranks first. A tie keeps the structural
// candidate, which preserves whatever factoring the programmer wrote and is what
// makes the operator idempotent.
TermPtr simplifyForGoal(const TermPtr& t, Goal goal);

// The spellings `@expand[form = ...]` accepts. Taken from here rather than
// spelled again in the signature table, for goalSpellings()'s reason: what the
// validator offers and what the evaluator accepts cannot then drift.
const std::vector<std::string>& expandFormSpellings();

// The Cartesian normal form `a + I*b` — `@expand[form = complex]`.
//
// Other systems call this ComplexExpand or expand_complex, and it is the
// workhorse of the set: it gives `exp(I*x) -> cos(x) + I*sin(x)` and rationalises
// a quotient by multiplying through by the conjugate of its denominator.
TermPtr complexExpandForm(const TermPtr& t);

// The polar form `r * exp(I*theta)` — `@polar`, the one new identifier this
// phase adds.
//
// The inverse of the row above, and with it the four cells of
// {rectangular, polar} x {exponential, trigonometric} are covered for one name.
// Returns nullptr and writes `error` when the operand is not in a form this can
// invert, rather than returning it unchanged: `@factor` established that an
// operator which can fail should say so (BUCHAR/3-2K).
TermPtr polarForm(const TermPtr& t, std::string& error);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_REWRITE_HPP
