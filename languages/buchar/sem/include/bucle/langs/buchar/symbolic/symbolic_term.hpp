// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_term.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_TERM_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_TERM_HPP

#include <complex>
#include <cstdint>
#include <map>
#include <memory>
#include <set>
#include <string>
#include <type_traits>
#include <variant>
#include <vector>

namespace bucle::langs::buchar::symbolic {

// ─────────────────────────────────────────────────────────────────────────────
// The Symbolic VM's term algebra.
//
// This is the representation symbolic operators actually compute on. It is
// deliberately NOT the AST: the AST is source-shaped (it distinguishes `a - b`
// from `a + (-1)*b`, and `a / b` from `a * b^-1`), which is exactly the wrong
// shape for algebra. A term is normalised instead — subtraction and division do
// not exist as nodes, and Add/Mul are n-ary and unordered — so differentiation
// and simplification each handle one case rather than five.
//
// Terms are immutable and structurally shared (shared_ptr<const Term>): rewrites
// build new terms rather than mutating, so a subterm can appear in many results
// without cloning and without an ownership question.
//
// The unit has no AST dependency at all. That is a boundary worth keeping: it
// makes the algebra independently testable, and it means where the Symbolic VM
// runs in the pipeline is a wiring decision that cannot leak in here.
// ─────────────────────────────────────────────────────────────────────────────

enum class TermKind {
    Num,     // numeric literal

    // A complex numeric literal — a Gaussian pair in `number` (real part) and
    // `imag` (BUCHAR/3-11, DG-3-11-A option (b)).
    //
    // WHY A SECOND NUMERIC KIND RATHER THAN A WIDER `number`. Widening
    // `Term::number` to `std::complex<double>` is the cheaper edit and the
    // dangerous one. Sixty-one lines across seven symbolic sources read
    // `->number` directly — an exponent tested for integrality, a listing index,
    // a range bound, a polynomial coefficient, a cost estimate — and not one of
    // them is routed through `visitTerm`. Every one would have taken its real
    // arm on a value that had acquired an imaginary part, silently. That is
    // precisely the class of fallthrough DG-3-Y's `Count_` discipline exists to
    // make impossible, and a widened field bypasses the mechanism entirely. One
    // enumerator instead breaks the static_assert below and then every visitor
    // in the VM, until each states its rule.
    //
    // THE INVARIANT THAT MAKES THOSE SIXTY-ONE READS STAY CORRECT: a Cpx never
    // carries a zero imaginary part. `makeCpx` returns a Num when it would, so
    // "a Num is a REAL number" remains true by construction and `isNum` keeps
    // exactly the meaning it had. A site that has not been taught about complex
    // numbers therefore still sees only reals; it does not see a wrong real.
    //
    // WHY `I` MAY FOLD WHERE `pi` AND `e` MAY NOT. foldBuiltinCall deliberately
    // leaves `pi` and `e` as Sym leaves, because resolving them would turn
    // `sin(pi)` into 1.2246467991473532e-16 and defeat every exact test
    // downstream. `I` is different in kind, not in degree: `I^2` is EXACTLY -1,
    // and the integer-power path below computes it by complex multiplication
    // rather than through `std::pow`, so no rounding enters. The asymmetry is
    // principled, and it is written here so the next reader does not "fix" it.
    Cpx,

    Sym,     // free symbol (a formal, or a captured constant)
    Add,     // n-ary sum       — args
    Mul,     // n-ary product   — args
    Pow,     // power           — args[0] ^ args[1]
    Call,    // builtin call    — name(args...)
    // n-ary listing — args. A compile-time sequence of expressions, written
    // `{a, b, c}` (BUCHAR/3-2P, DG-3-P option A).
    //
    // WHY THIS IS A TERM KIND AND NOT A TYPE. The alternative — a `listing[T]`
    // beside the runtime `list[T]` — would have made non-interchangeability a
    // naming convention, which is the weakest kind of guarantee. As a term kind
    // it is structural: a listing is a shape of `expr`, it never enters the
    // runtime type grammar, and there is therefore nothing to confuse it with.
    // The `derive` signatures of 3-3 spell it `expr` exactly as they spell a
    // scalar expression, which is what makes an arity-polymorphic symbolic
    // procedure writable without an arity-polymorphic type (DG-3-O).
    //
    // WHAT IS DELIBERATELY NOT TRUE OF IT. It is not an algebraic operand: it
    // has no sum, no product and no power. Every arithmetic site below rejects
    // it explicitly rather than distributing over it, because a silent
    // elementwise reading is exactly the kind of guess a compiler for numerical
    // models must not make. `@d` is the one operation that WAS extended over it
    // (BUCHAR/3-2V(a), DG-3-Q: `shape(operand) (x) shape(wrt)`, so a listing
    // operand gives the Jacobian) — and it was extended in the operator, not in
    // `differentiate()`, so the algebra below still declines a listing on behalf
    // of `@integrate`, `@limit` and `@series`.
    //
    // It also never materialises (DG-3-I stage (i)): a listing is legal inside
    // the VM and nowhere else, and `astFromTerm` refuses it so the "no symbolic
    // node reaches BIR" contract cannot be broken by accident.
    Listing,

    // A compile-time string (BUCHAR/3-5, DG-3-Z option (a)). The text is
    // carried in `name`, as `Sym` and `Call` already carry theirs.
    //
    // WHY IT IS AN INERT ATOM AND CONCATENATION IS NOT A KIND. `Add` is n-ary
    // and unordered: `toPoly` and `canonicalKey` sort its children, and
    // `@simplify` reorders summands freely. String concatenation is not
    // commutative, so a DEFERRED concatenation riding on `Add` would let
    // `"Hello, " + name` canonicalise to `name + "Hello, "` -- a silent wrong
    // answer of exactly the kind this algebra exists to prevent. Giving
    // concatenation its own ordered kind would fix that and cost every
    // arithmetic site plus the whole polynomial layer a new refusal, for a
    // capability -- building a string over an UNBOUND formal -- that no
    // identified consumer wants.
    //
    // So `+` over strings folds where it is read, in `termFromAst`, and what
    // reaches the algebra is always an already-joined atom. No non-commutative
    // node ever enters the canonicalising algebra, which is why this kind
    // interacts with the canonical form not at all.
    //
    // WHAT IT IS NOT. It is not an algebraic operand -- `s * 2` is refused by
    // the sort rules below, not by an arithmetic special case. And it is
    // strictly one-way: a term becomes a string, a string never becomes an
    // identifier. Rendering out, never parsing back in. That boundary is what
    // keeps this a compile-time evaluator rather than a token-level macro
    // language, and it is what leaves BUCHAR's unknown-identifier check able to
    // reason over the name set the program declares before the VM runs.
    Str,

    // A proved non-finite symbolic result (BUCHAR/3-2U): a pole such as `1/0`,
    // a numeric domain failure, floating-point overflow, or an indeterminate
    // combination such as `0 * (1/0)`. It is absorbing: every term
    // constructor handed an Undefined child returns Undefined instead of
    // building an ordinary-looking parent around it. Renderers expose it for
    // inspection; the AST bridge refuses to compile it.
    Undefined,

    // Not a kind. It exists so that adding one is a compile error rather than a
    // silent fallthrough — see the static_assert beside visitTerm below, which
    // is what forces a new enumerator to be routed. No term ever carries it, and
    // nothing switches on it.
    Count_
};

// An exact rational constant (BUCHAR/3-15, DG-3-15-A option A): `num / den` in
// lowest terms with `den > 0`. A fraction (`den > 1`) has both parts no larger
// in magnitude than 2^53; an integer (`den == 1`) may be any int64 but INT64_MIN
// (BUCHAR/3-17, DG-3-17-A).
//
// WHY A FRACTION IS BOUNDED BY 2^53 AND NOT BY THE RANGE OF int64. Every integer
// up to 2^53 is a double exactly, so `double(num) / double(den)` is ONE IEEE
// division of two exact operands and therefore the correctly rounded value of
// the rational. A wider numerator would round before the division and the value
// carried beside the rational would stop being the value it stands for. An
// integer needs no division: `double(num)` is one conversion, which is itself
// correctly rounded, so the guarantee holds across int64. Arithmetic that would
// leave the bound does not fail: it falls back to floating point, which is what
// the same arithmetic did before exact values existed.
struct Rational {
    std::int64_t num = 0;
    std::int64_t den = 1;
};

// A real constant as the algebra folds it (BUCHAR/3-15).
//
// `value` is ALWAYS the correctly rounded value, whether or not `exact` is set,
// so every reader that wants a double reads `value` and is right. `exact` says
// that `ratio` is the value without rounding.
//
// WHICH VALUES ARE EXACT (DG-3-15-B). Every integer within 2^53 is exact BY
// VALUE, whatever produced it: the constructor from a double sets `exact` on an
// integral argument, and so does every operation below on an integral result.
// That keeps an integer's canonical key, rendering and arithmetic byte-identical
// to what they were, and makes exactness a function of the value rather than of
// the path that reached it. An integer past 2^53 is exact only when an integer
// lexeme or exact arithmetic produced it (BUCHAR/3-17): a double that large no
// longer says which integer it was. A non-integral value is exact only when exact
// arithmetic produced it — `1/3` from `1` and `3` — and never when a double was
// all there was: a non-integral literal, a builtin fold, a non-integer power.
// Inexact is contagious; it never becomes exact again except by landing on an
// integer.
//
// No operators, deliberately. Every site that combines two coefficients names
// the exact operation it performs, so a coefficient cannot pass through a
// `double` expression and lose its exactness without the line saying so.
struct Real {
    double value = 0.0;
    bool exact = true;
    Rational ratio;

    Real() = default;
    // Implicit, because a literal coefficient is the common case and the rule
    // above decides its exactness from its value alone.
    Real(double v);   // NOLINT(google-explicit-constructor)
};

Real addReal(const Real& a, const Real& b);
Real mulReal(const Real& a, const Real& b);
Real negReal(const Real& a);
// `a / b`. The caller guarantees `b` is not zero.
Real divReal(const Real& a, const Real& b);
// `a ^ n` for an integer n. Exact when `a` is and the result stays in bounds;
// otherwise the runtime's pow of `a.value` and `n` (BUCLE/RUNTIME-15-LIBM).
Real powReal(const Real& a, double n);
// An integer read exactly, as an integer lexeme gives it (BUCHAR/3-17). Exact
// for every int64 but INT64_MIN, which no lexeme denotes.
Real integerReal(std::int64_t n);
// A non-integral exact value, which is the one kind of Real that needs its own
// term field and its own spelling.
bool isFraction(const Real& r);

struct Term;
using TermPtr = std::shared_ptr<const Term>;

struct Term {
    TermKind kind = TermKind::Num;
    double number = 0.0;            // Num; Cpx (the real part)
    // Num only (BUCHAR/3-15): the exact value when it is a non-integral rational,
    // in which case `number` is that rational correctly rounded. Absent for an
    // integer within 2^53, which is exact by its value, and for an inexact
    // number. Present with `den == 1` for an exact integer past 2^53
    // (BUCHAR/3-17), whose `number` is no longer exact. Beside
    // `number` rather than replacing it for the reason Cpx's `imag` is: every
    // `->number` read in the VM keeps meaning "the real value" and stays right.
    bool hasRatio = false;
    Rational ratio;
    // Cpx only, and never zero there — see the kind's declaration above. Kept
    // beside `number` rather than replacing it so that a Cpx IS a Num with one
    // more field, which is what lets the numeric folder read both through one
    // accessor while `->number` alone continues to mean "the real value".
    double imag = 0.0;              // Cpx (the imaginary part)
    std::string name;               // Sym, Call, Str (the text)
    std::vector<TermPtr> args;      // Add, Mul, Pow, Call
};

// AST-independent Symbolic VM result alternatives. The bridge validates the
// selected alternative against OperatorSig::result before materializing an
// ordinary BUCHAR AST node.
struct AlgebraicResult {
    TermPtr term;
};

struct TextResult {
    std::string text;
};

struct DimensionResult {
    std::string typeName;
};

// An operator invoked for its compile-time effect. It carries no payload by
// construction: whatever it did — emitting a log line, in the only current case
// — has already happened by the time the evaluator returns, and the bridge's
// job is to erase the node rather than to materialize anything from this.
struct VoidResult {};

using VMResult = std::variant<AlgebraicResult, TextResult,
                              DimensionResult, VoidResult>;

// ── Construction ─────────────────────────────────────────────────────────────
// These are plain constructors: they do not simplify. Call simplify() when a
// normalised result is wanted. Keeping the two apart means differentiate() can
// build freely and simplify once at the end, rather than re-normalising at
// every step.

TermPtr makeNum(double v);
// A real constant carrying its exactness: a fraction becomes a Num with its
// ratio, anything else a plain Num. The one constructor a folded coefficient
// goes through, so exactness is not dropped by building the term.
TermPtr makeReal(const Real& r);
// A complex constant. Returns a Num whenever the imaginary part is zero, which
// is the invariant the whole design rests on — see TermKind::Cpx. The
// std::complex overload is the one the numeric folder uses; the pair form is for
// callers that have the two halves already.
TermPtr makeCpx(double re, double im);
TermPtr makeCpx(const std::complex<double>& z);
// The imaginary unit as a term. `I` reaches the VM as an ordinary identifier
// (it is a value builtin beside `pi` and `e`, not a token and not a `2i`
// suffix), and this is what it becomes.
TermPtr makeImaginaryUnit();
TermPtr makeSym(const std::string& name);
TermPtr makeAdd(std::vector<TermPtr> args);
TermPtr makeMul(std::vector<TermPtr> args);
TermPtr makePow(TermPtr base, TermPtr exponent);
TermPtr makeCall(const std::string& name, std::vector<TermPtr> args);
TermPtr makeListing(std::vector<TermPtr> args);
TermPtr makeStr(std::string text);
TermPtr makeUndefined();

// Sugar that normalises away the operations the term algebra does not model.
TermPtr makeNeg(TermPtr x);              // -x     → (-1) * x
TermPtr makeSub(TermPtr a, TermPtr b);   // a - b  → a + (-1) * b
TermPtr makeDiv(TermPtr a, TermPtr b);   // a / b  → a * b^(-1)

// ── Inspection ───────────────────────────────────────────────────────────────

// True when t is a REAL numeric literal. Deliberately unchanged by BUCHAR/3-11:
// a Cpx is not a Num, and the sites that ask this question — exponent
// integrality, listing indices, range bounds, polynomial coefficients — all mean
// the real one. Ask isNumeric() instead when either domain will do.
bool isNum(const TermPtr& t);
// True when t is a complex numeric literal (and therefore has a non-zero
// imaginary part).
bool isCpx(const TermPtr& t);
// True when t is a numeric constant of EITHER domain. The predicate an
// arithmetic fold wants, as against the domain question isNum answers.
bool isNumeric(const TermPtr& t);
// The value of a numeric constant, whichever domain it is in. False for
// anything that is not one, so a caller reads
// `if (!numericValue(t, z)) return ...;`.
bool numericValue(const TermPtr& t, std::complex<double>& out);
// The value of a REAL constant with its exactness (BUCHAR/3-15). False for
// anything that is not a Num.
bool realValue(const TermPtr& t, Real& out);
// True when t is a Num holding an exact non-integral rational.
bool isFraction(const TermPtr& t);
// True when t is a Num holding an exact integer past 2^53 (BUCHAR/3-17), which
// `ratio.num` carries and `number` only approximates. Every site that writes a
// Num's digits asks this before it reads `number`.
bool isWideInteger(const TermPtr& t);
// Is this the imaginary unit exactly? The shape test the Euler rules share.
bool isImaginaryUnit(const TermPtr& t);
// True when t is a listing. The one predicate the operator evaluators share,
// so "is this thing a listing" is decided in one place rather than by five
// separate `kind ==` comparisons that could each be written slightly wrong.
bool isListing(const TermPtr& t);
// True when t is a compile-time string. The companion shape test to isListing,
// and needed for the same reason: a string is materialisable where a listing is
// not, so the sites that ask "is this thing algebraic" have to be able to ask
// "and if not, is it the kind that still has an AST form".
bool isStr(const TermPtr& t);
bool isUndefined(const TermPtr& t);
bool containsUndefined(const TermPtr& t);
// Does a listing occur ANYWHERE in this tree, including as itself? The question
// every arithmetic and materialisation site has to ask, and a different one from
// isListing: `{a, b} + 1` has a listing nested inside an Add, which is not a
// listing but is equally meaningless, and it must be rejected where it is built
// rather than surviving as a term nothing downstream can read.
bool containsListing(const TermPtr& t);
// True when t is the numeric constant v (within an exact double comparison —
// these are compiler-synthesised constants, not measurements).
bool isNumValue(const TermPtr& t, double v);

// ── Sorts ────────────────────────────────────────────────────────────────────
//
// Which operations a term kind admits (BUCHAR/3-4).
//
// `TermKind` began single-sorted — every kind was a legal operand of every
// operation — and `Listing` was the first kind that is not. The rule that
// followed it was written at each site that had to know, and the Stage 1 audit
// found the result is not what the `Listing` declaration below claims: the
// algebra HANDLES a listing nearly everywhere (canonicalKey, render, substitute,
// simplify, match, together, the cost model) and REFUSES it in exactly four
// places. This section is where that refusal is decided, so the next
// non-algebraic kind states its sort once instead of being chased through the
// call graph.
//
// The sorts are about admissibility, not about representation. `Number` is
// separated from `Symbolic` because the distinction is already load-bearing —
// folding, exponent rules and domain checks all ask it — but both are algebraic
// operands, which is what `isAlgebraic` answers and what every arithmetic site
// actually needs to know.
enum class Sort {
    // Num AND Cpx. Sort answers ADMISSIBILITY — may this stand as an operand of
    // a sum, a product or a power — and a complex constant may, in exactly the
    // way a real one may. Splitting the domains here would state the same fact
    // twice and let the two drift; the domain question has its own predicate
    // (isNum vs isNumeric) precisely so that this one does not have to carry it.
    Number,     // Num, Cpx
    Symbolic,   // Sym, Add, Mul, Pow, Call
    Sequence,   // Listing — ordered, and not an algebraic operand
    // Str — an atom, and not an algebraic operand either, but unlike a Sequence
    // it materialises: `Sort` answers ADMISSIBILITY, and being inadmissible as
    // a summand says nothing about being compilable. Keeping the two questions
    // apart is what lets `let banner: string = <computed>;` work while `s * 2`
    // stays a positioned error (BUCHAR/3-5).
    String,
    Undefined   // absorbing indeterminate result, never materialisable
};

Sort sortOf(const TermPtr& t);

// May `t` stand as an operand of a sum, a product or a power? A null term is
// not algebraic: every caller here is guarding an operation it is about to
// perform, and performing it on nothing is not the safe reading.
bool isAlgebraic(const TermPtr& t);

// Does a non-algebraic term occur ANYWHERE in this tree, including as itself?
// The deep companion to isAlgebraic, and the question a site building or
// consuming a whole expression has to ask: `{a, b} + 1` is an Add, so it is
// algebraic at the root and meaningless all the same.
//
// This no longer coincides with containsListing: Undefined is non-algebraic too.
// The predicates stay apart because they answer different
// questions — one is a rule, the other is "is it that kind" — and a kind added
// by a later phase must move this one without touching the shape tests.
bool containsNonAlgebraic(const TermPtr& t);

// The guard the sort rules share.
//
// It decides the RULE and leaves the WORDING with the caller, which is why
// `message` is passed in rather than composed here. The existing refusals name
// the operator that asked and the repair that fixes it — `@integrate` says to
// select an element with `@part`, and differentiate() explains that `@d` does
// map over a listing but that its caller does not — and collapsing those into
// one generic sentence would be a net loss. So this centralises what is
// checked, not what is said.
//
// Returns true when `t` may be operated on. Otherwise assigns `message` to
// `error` and returns false, so a caller reads `if (!requireAlgebraic(...))
// return nullptr;`.
bool requireAlgebraic(const TermPtr& t, std::string message, std::string& error);

// ── Total dispatch ───────────────────────────────────────────────────────────
//
// The one switch over `TermKind` in the Symbolic VM (BUCHAR/3-4, DG-3-Y).
//
// Seventeen functions used to dispatch over the kind by hand, and the Stage 1
// audit measured what that costs: adding one enumerator to `TermKind` and
// recompiling with `-Wswitch` flagged 17 of the 19 kind switches. The other two
// carried a `default:` and stayed silent — and one of those is `canonicalKey`'s
// key builder, whose `default:` would have keyed a new kind AS A CALL, giving it
// a stable atom identity and letting `@simplify` and `Poly` reorder and collect
// it like any opaque atom. For an absorbing kind such as 3-2U's `Undefined` that
// is precisely the silent wrong answer the kind exists to prevent.
//
// `-Wswitch` could not be the answer: the build sets `/W0` globally, which
// clang-cl maps to `-w`, and appending `-Wswitch`, `/W3` or
// `-Wno-everything -Wswitch` after it was measured to produce zero warnings.
// Suppression wins regardless of order, so detection had to come from the type
// system instead of from a flag.
//
// So the enumeration lives here, once, and detection is two-part. The switch
// below is total and default-free, so a visitor that omits a member does not
// compile at its own call site. That alone is NOT enough: a kind added to the
// enum would simply match no case and fall to the tail return, which is a
// silently default-constructed answer — the very failure this phase exists to
// prevent, reintroduced by the mechanism meant to prevent it. The assertion
// below closes it, and the two together give the property: adding a kind breaks
// the build HERE, routing it makes every visitor in the VM fail until it too
// handles the kind.
//
// Nothing else in the VM may switch over `TermKind`; the remaining kind
// comparisons are shape tests (`is this a Mul so I can read its factors`), which
// stay as they are because they encode no rule.
static_assert(static_cast<int>(TermKind::Count_) == 10,
              "a TermKind was added or removed: give it an arm in visitTerm "
              "below and update this count. Every visitor in the Symbolic VM "
              "will then fail to compile until it handles the new kind, which "
              "is the point -- see BUCHAR/3-4 and DG-3-Y.");

template <class V>
auto visitTerm(const TermPtr& t, V&& v) {
    using R = decltype(v.onNum(t));
    static_assert(!std::is_void<R>::value,
                  "visitTerm requires a value-returning visitor: the unreachable "
                  "tail below has to name a result, and a void visitor would be a "
                  "walk rather than a dispatch");
    switch (t->kind) {
        case TermKind::Num:     return v.onNum(t);
        case TermKind::Cpx:     return v.onCpx(t);
        case TermKind::Sym:     return v.onSym(t);
        case TermKind::Add:     return v.onAdd(t);
        case TermKind::Mul:     return v.onMul(t);
        case TermKind::Pow:     return v.onPow(t);
        case TermKind::Call:    return v.onCall(t);
        case TermKind::Listing: return v.onListing(t);
        case TermKind::Str:     return v.onStr(t);
        case TermKind::Undefined: return v.onUndefined(t);
    }
    // Unreachable while the switch stays total and default-free, which is the
    // whole point of the paragraph above. Present because the language requires
    // a return, not because a kind can arrive here.
    return R{};
}

// Does this term denote an infinity? (BUCHAR/3-2T.)
//
// The two ways the algebra can arrive at one: a non-finite number, and a
// negative power of something that vanishes. Both are needed, because simplify
// declines to fold `0^-1` — a fold to `+inf` is a fold to a value that is not a
// number, and the standing power is the honest shape.
//
// Deliberately not recursive: it asks whether a term IS an infinity, not whether
// it CONTAINS one. `sin(1/x)` at 0 is a bounded function of a divergent
// argument, which is a different fact with a different repair, and limitAt keeps
// the two apart under separate arms for exactly that reason.
//
// Shared rather than private because three separate layers must agree on what an
// infinity is, and encoding the answer three times is how they drift: simplify
// refuses to annihilate against one, the polynomial view refuses to represent
// one, and materialisation refuses to compile one.
bool divergesAt(const TermPtr& t);

// Does an infinity occur ANYWHERE in this tree? The companion question, and a
// genuinely different one: `-1 * 0^-2` is not itself an infinity by the rule
// above — it is a product — but it has no finite value, and a caller deciding
// whether an expression can be evaluated has to ask this one. limitAt needs it
// because after a round of L'Hopital every half is a product rather than a bare
// power, and the polynomial view needs it because it must refuse a term it
// cannot represent before, not after, it starts cancelling.
bool containsDivergence(const TermPtr& t);

// A canonical structural string. Two terms compare equal iff their keys match.
// Used to collect like terms, to order Add/Mul children deterministically, and
// to make the whole engine's output stable across runs (a parity requirement:
// dynamic and hardcoded must synthesise byte-identical trees).
std::string canonicalKey(const TermPtr& t);

// Human-readable rendering, used in diagnostics.
std::string toText(const TermPtr& t);

// Stable, precedence-aware language rendering used by @text. Unlike toText(),
// it recovers subtraction, division and unary minus from the normalized term
// algebra and emits only meaning-preserving parentheses.
std::string renderText(const TermPtr& t);

// Stable LaTeX rendering used by @latex. Like renderText(), it observes the
// term as written, recovers subtraction/division/unary minus from the normalized
// algebra, and performs no implicit simplification.
std::string renderLatex(const TermPtr& t);

// True when `name` occurs as a Sym anywhere in t.
bool referencesSymbol(const TermPtr& t, const std::string& name);

// Every Sym name occurring in t, inserted into `out`. The set answer to the
// question referencesSymbol answers one name at a time, which is what a
// diagnostic listing "the symbols this expression actually has" needs — and what
// an occurrence check over several substitution keys needs without walking the
// term once per key. A Call *name* is not a symbol and is deliberately not
// collected; see substituteSymbols.
void collectSymbols(const TermPtr& t, std::set<std::string>& out);

// Every Call name occurring in t. The companion to collectSymbols, and the
// reason it is worth having: it is what lets a caller tell "this name is not in
// the expression at all" from "this name is in it, but as a function", which are
// different mistakes and deserve different diagnostics.
void collectCallNames(const TermPtr& t, std::set<std::string>& out);

// ── Denormalisation ──────────────────────────────────────────────────────────
// Subtraction and division are not term kinds: makeSub/makeDiv rewrite them on
// the way in. Anything rendering a term back into source shape — the @text
// renderer and the term → AST synthesis in the bridge pass — has to invert that
// rewrite, so the rules live here once rather than in each consumer.

// Partition a product into the factors that stay on top and those whose
// negative exponent puts them under the bar: `2 * x * y^-1` → (2*x, y).
// Accepts a non-product, which trivially yields a single numerator factor.
void splitQuotient(const TermPtr& t,
                   std::vector<TermPtr>& numerator,
                   std::vector<TermPtr>& denominator);

// True when `t` is a negatively signed summand, writing its positive
// counterpart to `positive`: `(-2)*b` → `2*b`, so a sum can emit `a - 2 * b`.
bool negativeSummand(const TermPtr& t, TermPtr& positive);

// The surface shape of a complex constant: `Cpx(3, 4)` becomes
// `Add{Num 3, Mul{Num 4, Sym I}}`, `Cpx(0, 1)` becomes `Sym I`, and
// `Cpx(0, -1)` becomes `Mul{Num -1, Sym I}` (BUCHAR/3-11).
//
// It belongs here, with splitQuotient and negativeSummand, because it is the
// same kind of rule they are: the algebra's normal form is not the surface form,
// and every consumer that renders BACK into source shape has to invert it. There
// are four such consumers — @text, @latex, the diagnostic renderer, and the
// term-to-AST bridge — and the reason this is one function rather than four
// spellings is that they must agree. A complex constant that @text renders as
// `3 + 4 * I` and the bridge materialises as something else would be two
// answers to one question.
//
// A caller renders the RESULT with its ordinary rules, so unary minus,
// precedence and parenthesisation are inherited rather than re-derived: `-I`
// comes out of the existing leading-negative-one rule, not out of a new one.
TermPtr complexSurfaceForm(const TermPtr& t);

// The two halves of splitQuotient's partition, recombined into terms
// (BUCHAR/3-2S). These are `@numerator` and `@denominator`.
//
// THEY PARTITION, THEY NEVER REWRITE. For every term,
//
//     numeratorOf(t) / denominatorOf(t)  ==  t
//
// and that law is the whole specification: it is what makes
// `denominatorOf(sin(x))` = 1 and `denominatorOf(1/x + 1/y)` = 1 consequences
// rather than special cases. A sum has no common denominator until someone
// computes one, and computing one is togetherForm's job below.
//
// WHY THEY SIMPLIFY FIRST, unlike substituteSymbols and the @text renderer,
// which deliberately observe the shape as written. splitQuotient reads the
// factors of ONE product node, which is right for the renderer because it
// recurses and each level splits itself again. An extraction operator answers
// once, and makeMul does not flatten — so on the term as written
// `(a/b) * (c/d)` is a Mul of two Muls, neither of which carries a negative
// exponent, and the honest-looking answer "denominator 1" would be simply
// wrong. Reading the simplified form costs a stated limitation instead: a
// numeric divisor has already folded into the coefficient, so
// `denominatorOf(x / 2)` is 1 and `numeratorOf(x / 2)` is `0.5 * x`.
TermPtr numeratorOf(const TermPtr& t);
TermPtr denominatorOf(const TermPtr& t);

// Put every sum over a common denominator: `1/x + 1/y` → `(x + y) / (x * y)`.
// This is `@together`, and it is what gives the law above something to read —
// without it, the partition of a sum is honest and useless.
//
// The common denominator is the LCM of the summands' denominators, not their
// product: `1/(x*y) + 1/(y*z)` is `(x + z) / (x*y*z)`, not
// `(y*z + x*y) / (x*y^2*z)`. The LCM costs one max() over the same
// base → exponent decomposition simplifyMul already performs, so the worse
// answer would not have been the cheaper one.
//
// A sum with nothing under a bar is returned unchanged rather than wrapped:
// `togetherForm(x + y)` is `x + y`, not `(x + y) / 1`.
//
// NOT a reduced rational form. The numerator is a sum, and cancelling a factor
// common to a sum and the denominator needs polynomial GCD — that is @factor's
// territory (BUCHAR/3-2K), so `x/y + x^2/y` is `(x + x^2) / y` and stops there.
TermPtr togetherForm(const TermPtr& t);

// ── Substitution ─────────────────────────────────────────────────────────────

// Replace free symbols by terms: every Sym whose name is a key of `bindings`
// becomes the bound term, everywhere it occurs.
//
// Three properties, all deliberate and all relied upon by callers:
//
//   Simultaneous and single-pass. The map is consulted against the *input* only,
//   never against its own output, so `{a: b, b: a}` is a swap and `{x: x + 1}`
//   applied to `x^2` gives `(x+1)^2` rather than diverging. Termination is
//   structural: the walk visits each input node once.
//
//   Structure-preserving. Nothing is simplified or reordered — the result is the
//   input with subtrees swapped in. Callers that want a normal form call
//   simplify() afterwards, which keeps `@substitute` composable with `@simplify`
//   instead of deciding for it.
//
//   Symbols only, not Call names. A Call's callee is a name, not a Sym leaf, so
//   `{f: ...}` does not rewrite `f(x)`. Pattern rewriting is a different feature
//   and this is not a partial version of it.
//
// Deliberately free of any one operator's policy: no occurrence check, no
// diagnostics, no error channel. `@substitute` enforces its rules before calling;
// `@init` layers numeric folding on top of the same primitive.
TermPtr substituteSymbols(const TermPtr& t,
                          const std::map<std::string, TermPtr>& bindings);

// ── Algebra ──────────────────────────────────────────────────────────────────

// Normalise: flatten nested Add/Mul, fold numeric constants, drop identities,
// annihilate products containing zero, collect like terms and like bases, and
// order children canonically.
TermPtr simplify(const TermPtr& t);

// ── The complex domain (BUCHAR/3-11) ─────────────────────────────────────────
//
// The rules below are what makes `@simplify`, `@expand`, `@substitute`, `@init`,
// `@d`, `@integrate`, `@solve`, `@text` and `@latex` complex-aware at once. Most
// of the surface costs no new name: `complex`, `real`, `imag`, `conj`, `arg`,
// `abs`, `abs2`, `norm`, `sqrt`, `exp`, `ln`, `sin`, `cos` and `tan` are already
// BUCHAR builtins and already arrive as Call terms — what was missing is that
// the algebra had no rules for them.
//
// THE DOMAIN OF A FREE SYMBOL IS COMPLEX (DG-3-11-B). This is not a preference;
// the pass order forces it. `symbolic-eliminate` runs before `build-scopes`, so
// when these rules execute there are no scopes, no resolved names and no types
// anywhere — there is no binding whose domain could be read. A free symbol is
// therefore the conservative superset, and a component operator DECLINES rather
// than guessing: `real(x)` stands as `real(x)`, and only a substitution that
// replaces `x` by an actual constant lets it fold. Declining is the discipline
// `@factor` already follows, and a silent real assumption is exactly the guess
// this engine refuses elsewhere.

// The complex conjugate as a rewrite, pushed as far into the term as the
// automorphism licenses and left standing where it does not.
//
// `conj` is a ring automorphism, so it distributes over Add, over Mul and over
// an integer Pow, and Schwarz reflection carries it through every function that
// is real on the real axis — exp, sin, cos, tan and their hyperbolic partners.
// It DECLINES on `ln`, `sqrt` and `arg`: those have branch cuts, and
// `conj(f(z)) = f(conj z)` is false across one. A declined subterm keeps its
// `conj(...)` call, which is what "declines" means here — not an error, a term
// that did not move.
//
// This is the load-bearing rule of the whole set: `real`, `imag` and `abs2` are
// each DEFINED from it below rather than implemented separately, so a fix here
// is a fix in four places.
TermPtr conjugateOf(const TermPtr& t);

// Does `t` still contain a `conj` call anywhere? The progress test the component
// rules share.
//
// `real(z)` is `(z + conj z) / 2` as an identity, but applying it to a term
// whose conjugate did not move produces `(x + conj(x)) / 2` — strictly worse
// than the `real(x)` it replaced. So each component rule conjugates first and
// keeps the result only when no `conj` survived in it, which is the same test
// for all four and is therefore written once.
bool containsConjugate(const TermPtr& t);

// Partial derivative with respect to `var`. Every other symbol is a constant —
// that is the language contract: the formals listed in `let f(x, v) = ...` are
// the symbolic variables, everything else in the body is a captured constant.
//
// Returns nullptr when the derivative is not expressible, writing the reason to
// `error`. The only such case in this phase is a power whose exponent is not a
// numeric constant (the general rule needs d(e)*ln(b), which is deferred).
TermPtr differentiate(const TermPtr& t, const std::string& var, std::string& error);

// The limit of `t` as `var` approaches `point` (BUCHAR/3-2J Stage 1).
//
// WHY THIS IS NOT SUBSTITUTION. Substituting and simplifying gives the wrong
// answer, silently, on exactly the expressions that matter: `sin(x)/x` at 0
// becomes `sin(0) * 0^-1`, simplifyPow folds `0^-1` to `+inf`, and simplifyMul
// annihilates on the zero coefficient before the infinity is ever multiplied —
// producing `0` where the answer is `1`. Removable singularities like that are
// the catastrophic-cancellation sites a numerical model most needs rewritten,
// so getting them wrong would fail at the one place this is most wanted.
//
// The indeterminate form is therefore detected on the substituted but
// UNSIMPLIFIED term, which is the last point at which it is still visible, and
// resolved by L'Hopital's rule applied to the numerator and denominator
// separately (never as a quotient, so the two values only meet once both are
// known).
//
// Returns nullptr and writes `error` when the limit is not determined: a pole,
// a domain error, a `0 * infinity` product that is not written as a quotient, a
// point the algebra cannot evaluate exactly, or a repeated application of
// L'Hopital that does not terminate. Declining is deliberate — a guessed limit
// compiles into a numerical model and is never seen again.
//
// One-sided approach and limits at infinity are out of scope in this cut.
TermPtr limitAt(const TermPtr& t, const std::string& var, const TermPtr& point,
                std::string& error);

// Truncated Taylor expansion of `t` about `point` to `order`, in the variable
// `var`: the sum over k of f-k-th(point) / k! * (var - point)^k.
//
// The k-th coefficient is the LIMIT of the k-th derivative at the point rather
// than its value there — the textbook definition taken literally, which is what
// gives `sin(x)/x` about 0 the series `1 - x^2/6 + x^4/120` instead of a silent
// zero. The consequence worth stating: whatever `limitAt` later learns, this
// function inherits without being edited.
//
// The result is deliberately NOT simplified as a whole. Terms ascend in degree,
// `k!` stays an explicit divisor, and zero coefficients are dropped; an operator
// whose output shape is its product imposes that shape itself. `@simplify`
// composes over the result and owns the numeric-shape decision, with a goal.
//
// Returns nullptr and writes `error` when a derivative or a coefficient limit is
// not expressible.
TermPtr taylorSeries(const TermPtr& t, const std::string& var,
                     const TermPtr& point, int order, std::string& error);

} // namespace bucle::langs::buchar::symbolic

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_TERM_HPP
