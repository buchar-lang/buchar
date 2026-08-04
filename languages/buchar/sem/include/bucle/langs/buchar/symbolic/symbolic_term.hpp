// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\symbolic\symbolic_term.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_TERM_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SYMBOLIC_SYMBOLIC_TERM_HPP

#include <map>
#include <memory>
#include <set>
#include <string>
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
    Listing
};

struct Term;
using TermPtr = std::shared_ptr<const Term>;

struct Term {
    TermKind kind = TermKind::Num;
    double number = 0.0;            // Num
    std::string name;               // Sym, Call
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

struct EvaluatedResult {
    TermPtr term;
    bool fullyEvaluated = false;
};

// An operator invoked for its compile-time effect. It carries no payload by
// construction: whatever it did — emitting a log line, in the only current case
// — has already happened by the time the evaluator returns, and the bridge's
// job is to erase the node rather than to materialize anything from this.
struct VoidResult {};

using VMResult = std::variant<AlgebraicResult, TextResult,
                              DimensionResult, EvaluatedResult, VoidResult>;

// ── Construction ─────────────────────────────────────────────────────────────
// These are plain constructors: they do not simplify. Call simplify() when a
// normalised result is wanted. Keeping the two apart means differentiate() can
// build freely and simplify once at the end, rather than re-normalising at
// every step.

TermPtr makeNum(double v);
TermPtr makeSym(const std::string& name);
TermPtr makeAdd(std::vector<TermPtr> args);
TermPtr makeMul(std::vector<TermPtr> args);
TermPtr makePow(TermPtr base, TermPtr exponent);
TermPtr makeCall(const std::string& name, std::vector<TermPtr> args);
TermPtr makeListing(std::vector<TermPtr> args);

// Sugar that normalises away the operations the term algebra does not model.
TermPtr makeNeg(TermPtr x);              // -x     → (-1) * x
TermPtr makeSub(TermPtr a, TermPtr b);   // a - b  → a + (-1) * b
TermPtr makeDiv(TermPtr a, TermPtr b);   // a / b  → a * b^(-1)

// ── Inspection ───────────────────────────────────────────────────────────────

bool isNum(const TermPtr& t);
// True when t is a listing. The one predicate the operator evaluators share,
// so "is this thing a listing" is decided in one place rather than by five
// separate `kind ==` comparisons that could each be written slightly wrong.
bool isListing(const TermPtr& t);
// Does a listing occur ANYWHERE in this tree, including as itself? The question
// every arithmetic and materialisation site has to ask, and a different one from
// isListing: `{a, b} + 1` has a listing nested inside an Add, which is not a
// listing but is equally meaningless, and it must be rejected where it is built
// rather than surviving as a term nothing downstream can read.
bool containsListing(const TermPtr& t);
// True when t is the numeric constant v (within an exact double comparison —
// these are compiler-synthesised constants, not measurements).
bool isNumValue(const TermPtr& t, double v);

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
// `@eval` will layer numeric folding on top of the same primitive.
TermPtr substituteSymbols(const TermPtr& t,
                          const std::map<std::string, TermPtr>& bindings);

// ── Algebra ──────────────────────────────────────────────────────────────────

// Normalise: flatten nested Add/Mul, fold numeric constants, drop identities,
// annihilate products containing zero, collect like terms and like bases, and
// order children canonically.
TermPtr simplify(const TermPtr& t);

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
