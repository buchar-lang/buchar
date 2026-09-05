// =============================================
// File: languages\buchar\sem\src\symbolic_term.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <algorithm>
#include <cctype>
#include <charconv>
#include <cmath>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>

namespace bucle::langs::buchar::symbolic {

namespace {

// Shortest round-trip formatting, matching the AST's own double rendering.
// std::to_string would use "%.6f" and silently collapse distinct constants
// (3.33564095e-3 → "0.003336"), which would make two different terms share a
// canonical key and be wrongly collected.
std::string numText(double v) {
    char buf[40];
    const auto res = std::to_chars(buf, buf + sizeof(buf), v);
    return std::string(buf, res.ptr);
}

// A compile-time string rendered back into the surface spelling a programmer
// could have written. Every renderer needs it, and each writing it separately is
// how they drift: `toText` and `renderText` must agree that `"1"` and `1` are
// different terms, which is exactly what the quotes carry.
std::string quotedText(const std::string& text) {
    std::string out = "\"";
    for (const char c : text) {
        if (c == '"' || c == '\\') out += '\\';
        out += c;
    }
    return out + '"';
}

bool isInteger(double v) {
    return std::isfinite(v) && v == std::floor(v);
}

// Split a product into its numeric coefficient and its remaining factors.
// `x` → (1, x); `2*x*y` → (2, x*y); `7` → (7, nullptr).
// This is what lets Add collect `x + x` into `2*x`.
std::pair<double, TermPtr> splitCoefficient(const TermPtr& t) {
    if (t->kind == TermKind::Num) return { t->number, nullptr };
    if (t->kind != TermKind::Mul) return { 1.0, t };

    double coeff = 1.0;
    std::vector<TermPtr> rest;
    for (const auto& a : t->args) {
        if (a->kind == TermKind::Num) coeff *= a->number;
        else rest.push_back(a);
    }
    if (rest.empty()) return { coeff, nullptr };
    if (rest.size() == 1) return { coeff, rest.front() };
    return { coeff, makeMul(std::move(rest)) };
}

// Split a factor into base and exponent: `x^3` → (x, 3); `x` → (x, 1).
// This is what lets Mul collect `x * x` into `x^2`.
std::pair<TermPtr, TermPtr> splitPower(const TermPtr& t) {
    if (t->kind == TermKind::Pow) return { t->args[0], t->args[1] };
    return { t, makeNum(1.0) };
}

TermPtr undefinedArgument(const std::vector<TermPtr>& args) {
    for (const auto& arg : args)
        if (isUndefined(arg)) return arg;
    return nullptr;
}

} // namespace

// ── Construction ─────────────────────────────────────────────────────────────

TermPtr makeNum(double v) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Num;
    t->number = v;
    return t;
}

TermPtr makeSym(const std::string& name) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Sym;
    t->name = name;
    return t;
}

TermPtr makeAdd(std::vector<TermPtr> args) {
    if (const TermPtr undefined = undefinedArgument(args)) return undefined;
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Add;
    t->args = std::move(args);
    return t;
}

TermPtr makeMul(std::vector<TermPtr> args) {
    if (const TermPtr undefined = undefinedArgument(args)) return undefined;
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Mul;
    t->args = std::move(args);
    return t;
}

TermPtr makePow(TermPtr base, TermPtr exponent) {
    if (isUndefined(base)) return base;
    if (isUndefined(exponent)) return exponent;
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Pow;
    t->args = { std::move(base), std::move(exponent) };
    return t;
}

TermPtr makeCall(const std::string& name, std::vector<TermPtr> args) {
    if (const TermPtr undefined = undefinedArgument(args)) return undefined;
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Call;
    t->name = name;
    t->args = std::move(args);
    return t;
}

TermPtr makeListing(std::vector<TermPtr> args) {
    if (const TermPtr undefined = undefinedArgument(args)) return undefined;
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Listing;
    t->args = std::move(args);
    return t;
}

TermPtr makeStr(std::string text) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Str;
    t->name = std::move(text);
    return t;
}

TermPtr makeUndefined() {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Undefined;
    return t;
}

TermPtr makeNeg(TermPtr x) {
    return makeMul({ makeNum(-1.0), std::move(x) });
}

TermPtr makeSub(TermPtr a, TermPtr b) {
    return makeAdd({ std::move(a), makeNeg(std::move(b)) });
}

TermPtr makeDiv(TermPtr a, TermPtr b) {
    return makeMul({ std::move(a), makePow(std::move(b), makeNum(-1.0)) });
}

// ── Inspection ───────────────────────────────────────────────────────────────

bool isNum(const TermPtr& t) {
    return t && t->kind == TermKind::Num;
}

bool isNumValue(const TermPtr& t, double v) {
    return isNum(t) && t->number == v;
}

bool isListing(const TermPtr& t) {
    return t && t->kind == TermKind::Listing;
}

bool isStr(const TermPtr& t) {
    return t && t->kind == TermKind::Str;
}

bool isUndefined(const TermPtr& t) {
    return t && t->kind == TermKind::Undefined;
}

bool containsUndefined(const TermPtr& t) {
    if (!t) return false;
    if (isUndefined(t)) return true;
    for (const auto& a : t->args)
        if (containsUndefined(a)) return true;
    return false;
}

bool containsListing(const TermPtr& t) {
    if (!t) return false;
    if (t->kind == TermKind::Listing) return true;
    for (const auto& a : t->args)
        if (containsListing(a)) return true;
    return false;
}

// ── Sorts ────────────────────────────────────────────────────────────────────

// Routed through visitTerm rather than written as its own switch, because this
// is the function a new kind must not be able to skip: a kind whose sort nobody
// stated is a kind every guard below silently admits.
Sort sortOf(const TermPtr& t) {
    if (!t) return Sort::Symbolic;
    struct V {
        Sort onNum(const TermPtr&)     const { return Sort::Number; }
        Sort onSym(const TermPtr&)     const { return Sort::Symbolic; }
        Sort onAdd(const TermPtr&)     const { return Sort::Symbolic; }
        Sort onMul(const TermPtr&)     const { return Sort::Symbolic; }
        Sort onPow(const TermPtr&)     const { return Sort::Symbolic; }
        Sort onCall(const TermPtr&)    const { return Sort::Symbolic; }
        Sort onListing(const TermPtr&) const { return Sort::Sequence; }
        Sort onStr(const TermPtr&)     const { return Sort::String; }
        Sort onUndefined(const TermPtr&) const { return Sort::Undefined; }
    };
    return visitTerm(t, V{});
}

bool isAlgebraic(const TermPtr& t) {
    if (!t) return false;
    const Sort s = sortOf(t);
    return s == Sort::Number || s == Sort::Symbolic;
}

bool containsNonAlgebraic(const TermPtr& t) {
    if (!t) return false;
    if (!isAlgebraic(t)) return true;
    for (const auto& a : t->args)
        if (containsNonAlgebraic(a)) return true;
    return false;
}

bool requireAlgebraic(const TermPtr& t, std::string message, std::string& error) {
    if (isAlgebraic(t)) return true;
    error = std::move(message);
    return false;
}

// See the header for why these are shared and why the first does not recurse.
bool divergesAt(const TermPtr& t) {
    if (!t) return false;
    if (isUndefined(t)) return true;
    if (t->kind == TermKind::Num) return !std::isfinite(t->number);
    return t->kind == TermKind::Pow && isNum(t->args[1])
        && t->args[1]->number < 0.0 && isNumValue(simplify(t->args[0]), 0.0);
}

bool containsDivergence(const TermPtr& t) {
    if (!t) return false;
    if (divergesAt(t)) return true;
    for (const auto& a : t->args)
        if (containsDivergence(a)) return true;
    return false;
}

std::string canonicalKey(const TermPtr& t) {
    if (!t) return "?";
    // One visitor in place of the two hand-written switches this used to run.
    // The second of those carried a `default:` that keyed anything it did not
    // recognise as `"C" + name + "("` — a Call. That was harmless while Call was
    // the only kind reaching it and actively dangerous afterwards: a kind added
    // to the enum would have acquired a stable ATOM IDENTITY here, and identity
    // is what `@simplify`'s ordering and `Poly`'s monomials are built on, so an
    // absorbing kind would have been collected and reordered as an ordinary
    // opaque atom instead of absorbing. Naming Call explicitly costs one line
    // and makes the omission a compile error in visitTerm (BUCHAR/3-4).
    struct V {
        std::string keyed(const TermPtr& t, std::string open) const {
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) open += ",";
                open += canonicalKey(t->args[i]);
            }
            return open + ")";
        }
        std::string onNum(const TermPtr& t)  const { return "N" + numText(t->number); }
        std::string onSym(const TermPtr& t)  const { return "S" + t->name; }
        std::string onUndefined(const TermPtr&) const { return "U"; }
        std::string onAdd(const TermPtr& t)  const { return keyed(t, "A("); }
        std::string onMul(const TermPtr& t)  const { return keyed(t, "M("); }
        std::string onPow(const TermPtr& t)  const { return keyed(t, "P("); }
        std::string onCall(const TermPtr& t) const { return keyed(t, "C" + t->name + "("); }
        // A listing is ORDERED, and its key must say so. Add and Mul sort their
        // children before keying because they are commutative; `{a, b}` and
        // `{b, a}` are different values, so the key is built in argument order
        // and never sorted. Getting this backwards would make @part(L, 0) and
        // @part(L, 1) agree whenever the elements happened to sort the other
        // way, which is a wrong answer rather than a lost optimisation.
        std::string onListing(const TermPtr& t) const { return keyed(t, "L("); }
        // Its own prefix, so a string and a symbol of the same spelling can
        // never share a key. `Sym(x)` keys "Sx"; `Str("x")` keys "Tx". Without
        // the split, every site that compares keys -- collecting like terms,
        // ordering children, deciding equality -- would read the two as one.
        std::string onStr(const TermPtr& t) const { return "T" + t->name; }
    };
    return visitTerm(t, V{});
}

bool referencesSymbol(const TermPtr& t, const std::string& name) {
    if (!t) return false;
    if (t->kind == TermKind::Sym) return t->name == name;
    for (const auto& a : t->args)
        if (referencesSymbol(a, name)) return true;
    return false;
}

void collectSymbols(const TermPtr& t, std::set<std::string>& out) {
    if (!t) return;
    // A Call contributes its arguments' symbols but not its own name: the callee
    // is a function, not a free variable, and reporting it among the symbols
    // would make a substitution key look available when it is not.
    if (t->kind == TermKind::Sym) out.insert(t->name);
    for (const auto& a : t->args)
        collectSymbols(a, out);
}

void collectCallNames(const TermPtr& t, std::set<std::string>& out) {
    if (!t) return;
    if (t->kind == TermKind::Call) out.insert(t->name);
    for (const auto& a : t->args)
        collectCallNames(a, out);
}

std::string toText(const TermPtr& t) {
    if (!t) return "<null>";
    struct V {
        std::string joined(const TermPtr& t, std::string out, const char* sep,
                           const char* close) const {
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) out += sep;
                out += toText(t->args[i]);
            }
            return out + close;
        }
        std::string onNum(const TermPtr& t) const { return numText(t->number); }
        std::string onSym(const TermPtr& t) const { return t->name; }
        std::string onUndefined(const TermPtr&) const { return "undefined"; }
        std::string onAdd(const TermPtr& t) const { return joined(t, "(", " + ", ")"); }
        std::string onMul(const TermPtr& t) const { return joined(t, "(", " * ", ")"); }
        std::string onPow(const TermPtr& t) const {
            return "(" + toText(t->args[0]) + "^" + toText(t->args[1]) + ")";
        }
        std::string onCall(const TermPtr& t) const {
            return joined(t, t->name + "(", ", ", ")");
        }
        std::string onListing(const TermPtr& t) const { return joined(t, "{", ", ", "}"); }
        std::string onStr(const TermPtr& t) const { return quotedText(t->name); }
    };
    return visitTerm(t, V{});
}

// ── Production rendering ─────────────────────────────────────────────────────
//
// toText() above fully parenthesises and exposes the normalised form (`-1 * x`,
// `x^-1`). That is right for a diagnostic and wrong for the language surface, so
// @text gets its own renderer. The two must stay separate: making toText()
// prettier would change diagnostics, and making this one structural would leak
// the normal form into user-visible strings.
//
// The recovery performed here is exactly the inverse of the normalisation in
// makeNeg/makeSub/makeDiv. The bridge pass needs the same inversion to turn a
// term back into AST, so the two rules below are shared rather than copied —
// otherwise `@text(e)` and the expression `e` compiles to could disagree about
// where a minus sign belongs.

void splitQuotient(const TermPtr& t,
                   std::vector<TermPtr>& numerator,
                   std::vector<TermPtr>& denominator) {
    const std::vector<TermPtr> single{ t };
    const std::vector<TermPtr>& factors = (t->kind == TermKind::Mul) ? t->args : single;
    for (const auto& f : factors) {
        if (f->kind == TermKind::Pow && isNum(f->args[1]) && f->args[1]->number < 0.0) {
            const double e = -f->args[1]->number;
            denominator.push_back(e == 1.0 ? f->args[0]
                                           : makePow(f->args[0], makeNum(e)));
        } else {
            numerator.push_back(f);
        }
    }
}

bool negativeSummand(const TermPtr& t, TermPtr& positive) {
    if (isNum(t) && t->number < 0.0) {
        positive = makeNum(-t->number);
        return true;
    }
    if (t->kind != TermKind::Mul) return false;
    if (t->args.empty() || !isNum(t->args.front()) || t->args.front()->number >= 0.0)
        return false;

    std::vector<TermPtr> rest(t->args.begin() + 1, t->args.end());
    const double coeff = -t->args.front()->number;
    if (coeff != 1.0) rest.insert(rest.begin(), makeNum(coeff));
    positive = (rest.size() == 1) ? rest.front() : makeMul(std::move(rest));
    return true;
}

// ── Quotient structure (BUCHAR/3-2S) ─────────────────────────────────────────
//
// Reading the two halves apart, and creating them where a sum has none. Both
// live here rather than in symbolic_poly because a Poly is a monomial map with
// no notion of a denominator: this is a structural rewrite over the term tree,
// and splitQuotient — the inverse of makeDiv, just above — is the primitive it
// is built from.

namespace {

// Recombine one side of the partition. Empty is 1, which is what keeps
// `numeratorOf(t) / denominatorOf(t) == t` true for a term that has no
// denominator at all.
//
// Distinct from the L'Hopital helper of a similar shape further down, which
// deliberately does NOT simplify: it rebuilds a product mid-derivation, where
// normalising early is what loses the indeterminate form. This one is the end
// of an answer, so it normalises.
TermPtr quotientSide(std::vector<TermPtr> factors) {
    if (factors.empty())      return makeNum(1.0);
    if (factors.size() == 1)  return simplify(factors.front());
    return simplify(makeMul(std::move(factors)));
}

// Decompose a denominator factor into base and positive exponent. Every factor
// splitQuotient produces is either a bare base or `base^e` with e a positive
// number — it only moves a factor whose exponent is numeric and negative — so
// the exponent here is always known.
std::pair<std::string, double> denominatorFactor(const TermPtr& f, TermPtr& base) {
    auto [b, exponent] = splitPower(f);
    base = b;
    return { canonicalKey(b), isNum(exponent) ? exponent->number : 1.0 };
}

// Rebuild `base^e`, dropping the exponent when it is 1 so the term reads the
// way the rest of the engine writes it.
TermPtr poweredFactor(const TermPtr& base, double e) {
    return (e == 1.0) ? base : makePow(base, makeNum(e));
}

// The common-denominator combination for one flat sum. Returns nullptr when no
// summand has a denominator, so the caller can keep the sum it already has.
TermPtr combineOverCommonDenominator(const std::vector<TermPtr>& summands) {
    // Keyed by canonicalKey, and iterated as std::map rather than in visit
    // order. That is not tidiness: dynamic and hardcoded mode must synthesise
    // byte-identical trees (rule P6), so the common denominator has to be a
    // function of the terms and not of the order they were met in — the same
    // requirement sortCanonically exists for.
    std::map<std::string, TermPtr> bases;
    std::map<std::string, double>  lcm;

    std::vector<std::vector<TermPtr>>      numerators;
    std::vector<std::map<std::string, double>> exponents;
    bool anyDenominator = false;

    for (const auto& s : summands) {
        std::vector<TermPtr> numerator;
        std::vector<TermPtr> denominator;
        splitQuotient(s, numerator, denominator);

        std::map<std::string, double> mine;
        for (const auto& f : denominator) {
            TermPtr base;
            const auto [key, e] = denominatorFactor(f, base);
            mine[key] += e;
            bases.emplace(key, base);
        }
        // Fold into the LCM only after this summand's own factors are totalled,
        // so a repeated base contributes its sum here and its maximum there.
        for (const auto& [key, e] : mine) {
            const auto it = lcm.find(key);
            if (it == lcm.end()) lcm.emplace(key, e);
            else                 it->second = std::max(it->second, e);
        }

        if (!denominator.empty()) anyDenominator = true;
        numerators.push_back(std::move(numerator));
        exponents.push_back(std::move(mine));
    }

    if (!anyDenominator) return nullptr;

    std::vector<TermPtr> denominatorFactors;
    denominatorFactors.reserve(lcm.size());
    for (const auto& [key, e] : lcm)
        denominatorFactors.push_back(poweredFactor(bases.at(key), e));

    // Each numerator is multiplied by whatever the LCM has that it lacks.
    std::vector<TermPtr> scaled;
    scaled.reserve(summands.size());
    for (std::size_t i = 0; i < summands.size(); ++i) {
        std::vector<TermPtr> factors = numerators[i];
        for (const auto& [key, e] : lcm) {
            const auto it = exponents[i].find(key);
            const double missing = e - ((it == exponents[i].end()) ? 0.0 : it->second);
            if (missing == 0.0) continue;
            factors.push_back(poweredFactor(bases.at(key), missing));
        }
        scaled.push_back(quotientSide(std::move(factors)));
    }

    // simplify() cannot undo this: simplifyMul distributes nothing over a sum,
    // so the quotient survives normalisation. @expand and @canonical WILL
    // redistribute it, and that is correct — @expand is the named inverse.
    return simplify(makeMul({ makeAdd(std::move(scaled)),
                              makePow(makeMul(std::move(denominatorFactors)),
                                      makeNum(-1.0)) }));
}

// Bottom-up: a summand must already be over its own denominator before the sum
// containing it can be put over a common one.
TermPtr togetherImpl(const TermPtr& t) {
    struct V {
        std::vector<TermPtr> mapped(const TermPtr& t) const {
            std::vector<TermPtr> out;
            out.reserve(t->args.size());
            for (const auto& a : t->args) out.push_back(togetherImpl(a));
            return out;
        }
        TermPtr onNum(const TermPtr& t) const { return t; }
        TermPtr onSym(const TermPtr& t) const { return t; }
        TermPtr onUndefined(const TermPtr& t) const { return t; }
        TermPtr onAdd(const TermPtr& t) const {
            std::vector<TermPtr> summands = mapped(t);
            if (const TermPtr combined = combineOverCommonDenominator(summands))
                return combined;
            return simplify(makeAdd(std::move(summands)));
        }
        TermPtr onMul(const TermPtr& t) const {
            return simplify(makeMul(mapped(t)));
        }
        TermPtr onPow(const TermPtr& t) const {
            return simplify(makePow(togetherImpl(t->args[0]),
                                    togetherImpl(t->args[1])));
        }
        TermPtr onCall(const TermPtr& t) const {
            return simplify(makeCall(t->name, mapped(t)));
        }
        // A listing has no common denominator of its own — it is not an
        // arithmetic value — but each element does, so @together maps over it.
        // This is the one place a listing distributes, and it is safe precisely
        // because @together's law is per-expression: combining each element over
        // its own denominator preserves `numerator/denominator == element` for
        // every element, which is the whole specification.
        TermPtr onListing(const TermPtr& t) const {
            return makeListing(mapped(t));
        }
        // An atom with nothing under a bar. @together's law is
        // `numerator/denominator == t`, and for a string the only reading that
        // satisfies it is the identity.
        TermPtr onStr(const TermPtr& t) const { return t; }
    };
    return visitTerm(t, V{});
}

} // namespace

TermPtr numeratorOf(const TermPtr& t) {
    if (isUndefined(t)) return t;
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(simplify(t), numerator, denominator);
    return quotientSide(std::move(numerator));
}

TermPtr denominatorOf(const TermPtr& t) {
    if (isUndefined(t)) return t;
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(simplify(t), numerator, denominator);
    return quotientSide(std::move(denominator));
}

TermPtr togetherForm(const TermPtr& t) {
    if (!t) return nullptr;
    return togetherImpl(simplify(t));
}

namespace {

// Binding power. A child renders parenthesised when its own precedence is lower
// than the context demands, and only then.
enum : int {
    kPrecAdd   = 1,
    kPrecMul   = 2,
    kPrecUnary = 3,
    kPrecPow   = 4,
    kPrecAtom  = 5
};

std::string render(const TermPtr& t, int context);

// Precedence of the *rendered* form, which is not the same as the term kind:
// a Mul carrying a -1 coefficient renders as a unary minus, and a Pow with a
// negative exponent renders as a division.
int precedenceOf(const TermPtr& t);

// A negative numeric coefficient in leading position. `-1` is dropped and
// becomes a unary minus (`-k * x`); any other negative coefficient stays a
// factor and renders itself (`-2 * k * x`).
bool leadingNegativeOne(const TermPtr& t) {
    return t->kind == TermKind::Mul && t->args.size() > 1
        && t->args.front()->kind == TermKind::Num
        && t->args.front()->number == -1.0;
}

std::string renderFactors(const std::vector<TermPtr>& factors, int context) {
    if (factors.empty()) return "1";
    std::string out;
    for (std::size_t i = 0; i < factors.size(); ++i) {
        if (i) out += " * ";
        out += render(factors[i], context);
    }
    return out;
}

std::string renderProduct(const TermPtr& t, bool dropLeadingNegativeOne) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(t, numerator, denominator);
    if (dropLeadingNegativeOne && !numerator.empty()
        && numerator.front()->kind == TermKind::Num
        && numerator.front()->number == -1.0)
        numerator.erase(numerator.begin());

    std::string out = renderFactors(numerator, kPrecMul);
    if (denominator.empty()) return out;
    // The divisor binds tighter than a bare product: `a / (b * c)` must keep its
    // parentheses, because `a / b * c` is a different value.
    return out + " / " + renderFactors(denominator, kPrecUnary);
}

bool rendersAsQuotient(const TermPtr& t) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(t, numerator, denominator);
    return !denominator.empty();
}

int precedenceOf(const TermPtr& t) {
    if (!t) return kPrecAtom;
    struct V {
        // A negative literal is a prefix minus as far as `2 * -3` is
        // concerned, so it must parenthesise like one.
        int onNum(const TermPtr& t) const {
            return (t->number < 0.0) ? kPrecUnary : kPrecAtom;
        }
        int onSym(const TermPtr&)  const { return kPrecAtom; }
        int onCall(const TermPtr&) const { return kPrecAtom; }
        int onUndefined(const TermPtr&) const { return kPrecAtom; }
        int onAdd(const TermPtr&)  const { return kPrecAdd; }
        int onMul(const TermPtr& t) const {
            return leadingNegativeOne(t) ? kPrecUnary : kPrecMul;
        }
        int onPow(const TermPtr& t) const {
            return rendersAsQuotient(t) ? kPrecMul : kPrecPow;
        }
        // Brace-delimited and therefore self-parenthesising, exactly like a
        // call's argument list: nothing outside it can bind more tightly than
        // its own delimiters.
        int onListing(const TermPtr&) const { return kPrecAtom; }
        // Quote-delimited, so self-parenthesising for the same reason a listing
        // is: nothing outside it can bind more tightly than its own delimiters.
        int onStr(const TermPtr&) const { return kPrecAtom; }
    };
    return visitTerm(t, V{});
}

std::string renderBare(const TermPtr& t) {
    struct V {
        std::string listed(const TermPtr& t, std::string out,
                           const char* close) const {
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) out += ", ";
                out += render(t->args[i], kPrecAdd);
            }
            return out + close;
        }
        std::string onNum(const TermPtr& t) const { return numText(t->number); }
        std::string onSym(const TermPtr& t) const { return t->name; }
        std::string onUndefined(const TermPtr&) const { return "undefined"; }

        std::string onAdd(const TermPtr& t) const {
            std::string out = render(t->args.front(), kPrecAdd);
            for (std::size_t i = 1; i < t->args.size(); ++i) {
                TermPtr positive;
                if (negativeSummand(t->args[i], positive))
                    out += " - " + render(positive, kPrecMul);
                else
                    out += " + " + render(t->args[i], kPrecAdd);
            }
            return out;
        }

        std::string onMul(const TermPtr& t) const {
            if (leadingNegativeOne(t))
                return "-" + renderProduct(t, /*dropLeadingNegativeOne*/true);
            return renderProduct(t, false);
        }

        std::string onPow(const TermPtr& t) const {
            if (rendersAsQuotient(t)) return renderProduct(t, false);
            // `^` is right-associative, so the base needs parentheses whenever it
            // is anything but an atom (`(x^2)^3` differs from `x^2^3`), while the
            // exponent never does.
            return render(t->args[0], kPrecAtom) + "^" + render(t->args[1], kPrecPow);
        }

        std::string onCall(const TermPtr& t) const {
            return listed(t, t->name + "(", ")");
        }

        // Renders in the surface spelling, so `@text` round-trips a listing back
        // to something a programmer could have written. That matters more here
        // than for the other kinds: a listing cannot be materialised (DG-3-I
        // stage (i)), so `@text` is the ONLY way to see one, and it is how a
        // `derive` author inspects what a @table actually built.
        std::string onListing(const TermPtr& t) const {
            return listed(t, "{", "}");
        }

        // WITH its quotes, which is what "renders as written" means for this
        // kind. `@text` observes the expression rather than evaluating it, and a
        // string expression's surface spelling includes its delimiters -- so
        // `@text("1")` renders `"1"` and `@text(1)` renders `1`, which is the
        // distinction the sort exists to keep.
        std::string onStr(const TermPtr& t) const { return quotedText(t->name); }
    };
    return visitTerm(t, V{});
}

std::string render(const TermPtr& t, int context) {
    if (!t) return "<null>";
    const std::string body = renderBare(t);
    return (precedenceOf(t) < context) ? "(" + body + ")" : body;
}

} // namespace

std::string renderText(const TermPtr& t) {
    if (!t) return "<null>";
    return render(t, kPrecAdd);
}

namespace {

// LaTeX has the same binding-power problem as the source renderer above, but a
// different surface: products use \cdot, quotients use \frac, and grouping uses
// scalable delimiters. Keep the two visitors separate so neither accumulates
// output-mode branches, while sharing splitQuotient/negativeSummand so the
// normalized algebra is denormalized by one policy.
enum : int {
    kLatexPrecAdd   = 1,
    kLatexPrecMul   = 2,
    kLatexPrecUnary = 3,
    kLatexPrecPow   = 4,
    kLatexPrecAtom  = 5
};

std::string renderLatexImpl(const TermPtr& t, int context);

std::string latexNumber(double v) {
    const std::string text = numText(v);
    const std::size_t marker = text.find_first_of("eE");
    if (marker == std::string::npos) return text;

    std::string exponent = text.substr(marker + 1);
    if (!exponent.empty() && exponent.front() == '+') exponent.erase(0, 1);
    return text.substr(0, marker) + " \\times 10^{" + exponent + "}";
}

std::string latexEscapeName(const std::string& name) {
    std::string escaped;
    escaped.reserve(name.size());
    for (const char ch : name) {
        if (ch == '_') escaped += "\\_";
        else           escaped += ch;
    }
    return escaped;
}

// BUCHAR identifiers contain alphanumerics and underscores. An underscore is a
// subscript operator in LaTeX, so emitting it raw would silently change the
// identity of `x_1`; keep it literal. Multi-character names are wrapped as one
// mathematical identifier rather than rendered as a product of letters.
std::string latexIdentifier(const std::string& name) {
    if (name.size() == 1
        && std::isalpha(static_cast<unsigned char>(name.front())))
        return name;

    const std::string escaped = latexEscapeName(name);
    return "\\mathit{" + escaped + "}";
}

std::string latexArguments(const std::vector<TermPtr>& args) {
    std::string out;
    for (std::size_t i = 0; i < args.size(); ++i) {
        if (i) out += ", ";
        out += renderLatexImpl(args[i], kLatexPrecAdd);
    }
    return out;
}

std::string latexCall(const TermPtr& t) {
    const std::string args = latexArguments(t->args);
    if (t->args.size() == 1) {
        if (t->name == "sqrt")
            return "\\sqrt{" + args + "}";
        if (t->name == "abs")
            return "\\left|" + args + "\\right|";
        if (t->name == "floor")
            return "\\left\\lfloor " + args + " \\right\\rfloor";
        if (t->name == "ceil")
            return "\\left\\lceil " + args + " \\right\\rceil";
        if (t->name == "log10")
            return "\\log_{10}\\left(" + args + "\\right)";

        const char* command = nullptr;
        if      (t->name == "sin")   command = "sin";
        else if (t->name == "cos")   command = "cos";
        else if (t->name == "tan")   command = "tan";
        else if (t->name == "asin")  command = "arcsin";
        else if (t->name == "acos")  command = "arccos";
        else if (t->name == "atan")  command = "arctan";
        else if (t->name == "sinh")  command = "sinh";
        else if (t->name == "cosh")  command = "cosh";
        else if (t->name == "tanh")  command = "tanh";
        else if (t->name == "exp")   command = "exp";
        else if (t->name == "ln")    command = "ln";
        if (command)
            return "\\" + std::string(command) + "\\left(" + args + "\\right)";
    }

    const std::string escaped = latexEscapeName(t->name);
    return "\\operatorname{" + escaped + "}\\left(" + args + "\\right)";
}

std::string latexFactors(const std::vector<TermPtr>& factors) {
    if (factors.empty()) return "1";
    std::string out;
    for (std::size_t i = 0; i < factors.size(); ++i) {
        if (i) out += " \\cdot ";
        // A single additive factor is grouped by \frac's braces. Among several
        // factors it still needs visible parentheses to preserve the product.
        const int context = (factors.size() == 1) ? kLatexPrecAdd : kLatexPrecMul;
        out += renderLatexImpl(factors[i], context);
    }
    return out;
}

std::string latexProduct(const TermPtr& t) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(t, numerator, denominator);

    const std::string top = latexFactors(numerator);
    if (denominator.empty()) return top;
    return "\\frac{" + top + "}{" + latexFactors(denominator) + "}";
}

bool latexRendersAsQuotient(const TermPtr& t) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitQuotient(t, numerator, denominator);
    return !denominator.empty();
}

int latexPrecedenceOf(const TermPtr& t) {
    if (!t) return kLatexPrecAtom;
    TermPtr positive;
    if (negativeSummand(t, positive)) return kLatexPrecUnary;

    struct V {
        int onNum(const TermPtr&)     const { return kLatexPrecAtom; }
        int onSym(const TermPtr&)     const { return kLatexPrecAtom; }
        int onCall(const TermPtr&)    const { return kLatexPrecAtom; }
        int onListing(const TermPtr&) const { return kLatexPrecAtom; }
        int onStr(const TermPtr&)     const { return kLatexPrecAtom; }
        int onUndefined(const TermPtr&) const { return kLatexPrecAtom; }
        int onAdd(const TermPtr&)     const { return kLatexPrecAdd; }
        int onMul(const TermPtr& t)   const {
            return latexRendersAsQuotient(t) ? kLatexPrecAtom : kLatexPrecMul;
        }
        int onPow(const TermPtr& t)   const {
            return latexRendersAsQuotient(t) ? kLatexPrecAtom : kLatexPrecPow;
        }
    };
    return visitTerm(t, V{});
}

std::string renderLatexBare(const TermPtr& t) {
    TermPtr positive;
    if (negativeSummand(t, positive))
        return "-" + renderLatexImpl(positive, kLatexPrecUnary);

    struct V {
        std::string onNum(const TermPtr& t) const { return latexNumber(t->number); }
        std::string onSym(const TermPtr& t) const { return latexIdentifier(t->name); }
        std::string onUndefined(const TermPtr&) const { return "\\mathrm{undefined}"; }

        std::string onAdd(const TermPtr& t) const {
            std::string out = renderLatexImpl(t->args.front(), kLatexPrecAdd);
            for (std::size_t i = 1; i < t->args.size(); ++i) {
                TermPtr positive;
                if (negativeSummand(t->args[i], positive))
                    out += " - " + renderLatexImpl(positive, kLatexPrecMul);
                else
                    out += " + " + renderLatexImpl(t->args[i], kLatexPrecAdd);
            }
            return out;
        }

        std::string onMul(const TermPtr& t) const { return latexProduct(t); }

        std::string onPow(const TermPtr& t) const {
            if (latexRendersAsQuotient(t)) return latexProduct(t);
            return renderLatexImpl(t->args[0], kLatexPrecAtom) + "^{" +
                   renderLatexImpl(t->args[1], kLatexPrecAdd) + "}";
        }

        std::string onCall(const TermPtr& t) const { return latexCall(t); }

        std::string onListing(const TermPtr& t) const {
            return "\\left\\{" + latexArguments(t->args) + "\\right\\}";
        }

        // `\text{...}` is upright roman, which is what prose inside mathematics
        // is set in -- a string is not a variable and must not render as one.
        // The text is emitted verbatim: escaping LaTeX's own specials would need
        // this renderer to model a second language's grammar, and a string
        // carrying a backslash is already the author's to get right.
        std::string onStr(const TermPtr& t) const {
            return "\\text{" + t->name + "}";
        }
    };
    return visitTerm(t, V{});
}

std::string renderLatexImpl(const TermPtr& t, int context) {
    if (!t) return "<null>";
    const std::string body = renderLatexBare(t);
    return (latexPrecedenceOf(t) < context)
        ? "\\left(" + body + "\\right)"
        : body;
}

} // namespace

std::string renderLatex(const TermPtr& t) {
    if (!t) return "<null>";
    return renderLatexImpl(t, kLatexPrecAdd);
}

// ── Substitution ─────────────────────────────────────────────────────────────

TermPtr substituteSymbols(const TermPtr& t,
                          const std::map<std::string, TermPtr>& bindings) {
    if (!t || bindings.empty()) return t;

    if (t->kind == TermKind::Sym) {
        const auto it = bindings.find(t->name);
        // A bound symbol is replaced; an unbound one is returned as it stands,
        // never re-examined. That is what makes the substitution simultaneous:
        // the bound term is not walked, so a key occurring inside another key's
        // value cannot trigger a second round.
        return (it == bindings.end()) ? t : it->second;
    }

    // Terms are immutable and structurally shared, so a subtree containing no
    // bound symbol can be handed back by pointer instead of rebuilt. Beyond the
    // saved allocations this keeps the result's identity stable, which is what a
    // no-op substitution should produce: the same term, not an equal copy.
    std::vector<TermPtr> args;
    args.reserve(t->args.size());
    bool changed = false;
    for (const auto& a : t->args) {
        TermPtr sub = substituteSymbols(a, bindings);
        changed = changed || (sub != a);
        args.push_back(std::move(sub));
    }
    if (!changed) return t;

    // Rebuilt through the plain constructors, which do not normalise: the result
    // is the operand with subtrees swapped in, and `@simplify` remains the only
    // thing that changes an expression's shape.
    struct V {
        std::vector<TermPtr>& args;
        // Handled above; a leaf has no arguments to rebuild, so it is returned
        // as it stands rather than reconstructed.
        TermPtr onNum(const TermPtr& t) const { return t; }
        TermPtr onSym(const TermPtr& t) const { return t; }
        TermPtr onUndefined(const TermPtr& t) const { return t; }
        TermPtr onAdd(const TermPtr&) const { return makeAdd(std::move(args)); }
        TermPtr onMul(const TermPtr&) const { return makeMul(std::move(args)); }
        TermPtr onPow(const TermPtr&) const { return makePow(args[0], args[1]); }
        TermPtr onCall(const TermPtr& t) const {
            return makeCall(t->name, std::move(args));
        }
        // Elementwise, and load-bearing rather than incidental: `@table` is
        // implemented as repeated substitution of the index into the body, so a
        // listing whose elements did not accept substitution would make every
        // nested @table produce the same element N times.
        TermPtr onListing(const TermPtr&) const {
            return makeListing(std::move(args));
        }
        // A leaf, like Num and Sym above. Deliberately NOT substituted into: the
        // hygiene boundary is one-way, so a string is text and never a name a
        // binding could reach.
        TermPtr onStr(const TermPtr& t) const { return t; }
    };
    return visitTerm(t, V{ args });
}

// ── Simplification ───────────────────────────────────────────────────────────

namespace {

TermPtr simplifyAdd(const std::vector<TermPtr>& rawArgs);
TermPtr simplifyMul(const std::vector<TermPtr>& rawArgs);
TermPtr simplifyPow(const TermPtr& base, const TermPtr& exponent);
enum class Fold { NotBuiltin, OutsideDomain, Value };
Fold foldBuiltinCall(const std::string& fn, const std::vector<TermPtr>& args,
                     double& out);

// ── The finite-fold discipline (BUCHAR/3-2T) ─────────────────────────────────
//
// simplify() may not fabricate a non-finite Num. Phase 3-2T originally declined
// such folds and left their source shapes standing; 3-2U now maps every proved
// non-finite numeric evaluation to the absorbing Undefined term. That keeps
// `inf` and `nan` out of ordinary AST while giving all normalising operators one
// explicit result to propagate.
TermPtr foldFinite(double v) {
    return std::isfinite(v) ? makeNum(v) : nullptr;
}

bool evaluateNumeric(const TermPtr& t, double& out) {
    if (!t) return false;
    struct V {
        double& out;

        bool onNum(const TermPtr& t) const { out = t->number; return true; }
        bool onSym(const TermPtr&) const { return false; }
        bool onUndefined(const TermPtr&) const { return false; }
        bool onListing(const TermPtr&) const { return false; }

        bool onAdd(const TermPtr& t) const {
            out = 0.0;
            for (const auto& a : t->args) {
                double v = 0.0;
                if (!evaluateNumeric(a, v)) return false;
                out += v;
            }
            return true;
        }

        bool onMul(const TermPtr& t) const {
            out = 1.0;
            for (const auto& a : t->args) {
                double v = 0.0;
                if (!evaluateNumeric(a, v)) return false;
                out *= v;
            }
            return true;
        }

        bool onPow(const TermPtr& t) const {
            double base = 0.0;
            double exponent = 0.0;
            if (!evaluateNumeric(t->args[0], base)
                || !evaluateNumeric(t->args[1], exponent))
                return false;
            out = std::pow(base, exponent);
            return true;
        }

        bool onCall(const TermPtr& t) const {
            std::vector<TermPtr> args;
            args.reserve(t->args.size());
            for (const auto& a : t->args) {
                double v = 0.0;
                if (!evaluateNumeric(a, v)) return false;
                args.push_back(makeNum(v));
            }
            const Fold folded = foldBuiltinCall(t->name, args, out);
            if (folded == Fold::OutsideDomain) {
                out = HUGE_VAL;
                return true;
            }
            return folded == Fold::Value;
        }

        // No numeric value, and deliberately no parse of one either: reading
        // "12" back as 12 is the string-to-value direction that would make the
        // sort boundary decorative. A string entered the algebra as text and
        // leaves it as text.
        bool onStr(const TermPtr&) const { return false; }
    };
    return visitTerm(t, V{ out });
}

bool provablyNonFinite(const TermPtr& t) {
    double value = 0.0;
    return evaluateNumeric(t, value) && !std::isfinite(value);
}

bool zeroTimesNonFinite(const std::vector<TermPtr>& factors) {
    double numericProduct = 1.0;
    for (const auto& factor : factors) {
        if (isNumValue(factor, 0.0)) continue;
        double value = 0.0;
        if (!evaluateNumeric(factor, value)) continue;
        numericProduct *= value;
        if (!std::isfinite(numericProduct)) return true;
    }
    return false;
}

// Order children deterministically. Dynamic and hardcoded mode must synthesise
// byte-identical trees (rule P6), so "whatever order the recursion produced" is
// not acceptable — the order has to be a function of the terms themselves.
void sortCanonically(std::vector<TermPtr>& xs) {
    std::stable_sort(xs.begin(), xs.end(), [](const TermPtr& a, const TermPtr& b) {
        return canonicalKey(a) < canonicalKey(b);
    });
}

TermPtr simplifyAdd(const std::vector<TermPtr>& rawArgs) {
    // Flatten nested sums so `(a + b) + c` and `a + (b + c)` collect alike.
    std::vector<TermPtr> flat;
    for (const auto& a : rawArgs) {
        const TermPtr s = simplify(a);
        if (isUndefined(s)) return s;
        if (s->kind == TermKind::Add) {
            for (const auto& inner : s->args) flat.push_back(inner);
        } else {
            flat.push_back(s);
        }
    }

    // Collect like terms: group by the non-numeric part, sum the coefficients.
    // A summand whose arithmetic would leave the reals declines to be collected
    // and stands on its own (3-2T): `1e308 + 1e308` is not `inf`.
    double constant = 0.0;
    std::vector<std::string> order;                 // first-seen order, then sorted
    std::map<std::string, std::pair<double, TermPtr>> groups;
    for (const auto& a : flat) {
        auto [coeff, rest] = splitCoefficient(a);
        if (!std::isfinite(coeff)) return makeUndefined();
        if (!rest) {
            if (!std::isfinite(constant + coeff)) return makeUndefined();
            constant += coeff;
            continue;
        }
        const std::string key = canonicalKey(rest);
        auto it = groups.find(key);
        if (it == groups.end()) {
            groups.emplace(key, std::make_pair(coeff, rest));
            order.push_back(key);
        } else if (!std::isfinite(it->second.first + coeff)) {
            return makeUndefined();
        } else {
            it->second.first += coeff;
        }
    }

    std::vector<TermPtr> out;
    for (const auto& key : order) {
        const auto& [coeff, rest] = groups.at(key);
        if (coeff == 0.0) {
            if (provablyNonFinite(rest)) return makeUndefined();
            continue;                               // x - x vanishes
        }
        if (coeff == 1.0) out.push_back(rest);
        else out.push_back(simplifyMul({ makeNum(coeff), rest }));
    }
    sortCanonically(out);
    if (constant != 0.0) out.push_back(makeNum(constant));  // constant reads last

    if (out.empty()) return makeNum(0.0);
    if (out.size() == 1) return out.front();
    return makeAdd(std::move(out));
}

TermPtr simplifyMul(const std::vector<TermPtr>& rawArgs) {
    std::vector<TermPtr> flat;
    for (const auto& a : rawArgs) {
        const TermPtr s = simplify(a);
        if (isUndefined(s)) return s;
        if (s->kind == TermKind::Mul) {
            for (const auto& inner : s->args) flat.push_back(inner);
        } else {
            flat.push_back(s);
        }
    }

    double coeff = 1.0;
    std::vector<std::string> order;
    std::map<std::string, std::pair<TermPtr, std::vector<TermPtr>>> powers;
    for (const auto& a : flat) {
        if (a->kind == TermKind::Num) {
            const double next = coeff * a->number;
            if (!std::isfinite(next)) return makeUndefined();
            coeff = next;
            // Zero annihilates a product — but only a product of NUMBERS.
            // `0 * (1/0)` is not zero, and returning zero for it is how the
            // evidence that anything was indeterminate used to disappear
            // (3-2T). The scan runs only on this branch, which is terminal and
            // rare, so the ordinary path costs exactly what it did before.
            if (coeff == 0.0) {
                return zeroTimesNonFinite(flat) ? makeUndefined() : makeNum(0.0);
            }
            continue;
        }
        // Collect like bases: `x * x^2` becomes `x^3`.
        auto [base, exponent] = splitPower(a);
        const std::string key = canonicalKey(base);
        auto it = powers.find(key);
        if (it == powers.end()) {
            powers.emplace(key, std::make_pair(base, std::vector<TermPtr>{ exponent }));
            order.push_back(key);
        } else {
            it->second.second.push_back(exponent);
        }
    }

    std::vector<TermPtr> out;
    for (const auto& key : order) {
        const auto& [base, exponents] = powers.at(key);
        const TermPtr total = (exponents.size() == 1) ? exponents.front()
                                                      : simplifyAdd(exponents);
        if (isNumValue(total, 0.0)) {
            if (provablyNonFinite(base)) return makeUndefined();
            continue;                               // x / x vanishes
        }
        if (isNumValue(total, 1.0)) out.push_back(base);
        else out.push_back(simplifyPow(base, total));
    }
    sortCanonically(out);

    if (out.empty()) return makeNum(coeff);
    if (coeff == 1.0 && out.size() == 1) return out.front();
    if (coeff != 1.0) out.insert(out.begin(), makeNum(coeff));  // coefficient reads first
    if (out.size() == 1) return out.front();
    return makeMul(std::move(out));
}

// ─────────────────────────────────────────────────────────────────────────────
// Numeric folding of a builtin call (BUCHAR/3-2J Stage 1).
//
// WHY THIS IS SIMPLIFY'S BUSINESS AND NOT ONE OPERATOR'S. BUCHAR runs no
// middle-end LLVM pass pipeline — `OptLevel` reaches only
// `llvm::CodeGenOptLevel`, and the math declarations carry no purity attributes
// — so nothing downstream will ever fold this. A `cos(0.)` left standing in a
// materialised expression is a real `call double @cos(double 0.0)` on every
// evaluation of the model. `@simplify`'s contract is to prepare an expression
// for numerical evaluation, which obliges it to fold, independently of who
// asked. It also removes an inconsistency rather than adding a rule:
// simplifyPow already folds Num^Num through std::pow, so `2.^0.5` folds today
// while `sqrt(2.)` does not.
//
// The inspection path is unaffected: makeCall stays a plain constructor, and
// neither `@text` nor `@replace` performs an implicit simplify, so
// `@text(@substitute[x = 0](sin(x)))` still shows `sin(0)`.
//
// TWO GUARDS, both load-bearing.
//
// Only the math builtins explicitly handled below fold. A user function's Call
// term is structurally identical to a builtin's, so folding `f(0.)` would invent
// an answer for code the VM has never seen.
//
// A finite result becomes Num. A non-finite or NaN result becomes Undefined:
// `ln(0.)`, `sqrt(-1.)` and `exp(1000.)` are proved failures rather than opaque
// calls once all their arguments are numeric. A call with a symbolic argument
// remains source-shaped because its domain has not been decided.
//
// The value builtins `pi` and `e` are Sym leaves and are deliberately NOT
// resolved to doubles. Folding them would be actively harmful: `sin(pi)` would
// become 1.2246467991473532e-16 rather than 0, which is worse than leaving it
// symbolic and would defeat every exact test downstream — including limitAt's
// indeterminate detection, which is why it declines a point it cannot evaluate
// exactly rather than guessing.
// Three outcomes rather than two, because "this is not a builtin" and "this is
// a builtin evaluated outside its domain" are different facts and one caller
// needs to tell them apart: limitAt treats the second as evidence that direct
// evaluation is unsound, and the first as nothing at all.
Fold foldBuiltinCall(const std::string& fn, const std::vector<TermPtr>& args,
                     double& out) {
    for (const auto& a : args)
        if (!a || a->kind != TermKind::Num) return Fold::NotBuiltin;

    const double x = args.empty() ? 0.0 : args.front()->number;
    double v = 0.0;

    if (args.size() == 1) {
        if      (fn == "sin")   v = std::sin(x);
        else if (fn == "cos")   v = std::cos(x);
        else if (fn == "tan")   v = std::tan(x);
        // asin and acos are the only builtins here with a BOUNDED domain, and
        // they need no guard for it: outside [-1, 1] std::asin returns NaN,
        // which is not finite, and the Fold::OutsideDomain arm below already
        // declines to fold anything that is not. The power the argument came
        // from stands instead, which is 3-2T's discipline unchanged.
        else if (fn == "asin")  v = std::asin(x);
        else if (fn == "acos")  v = std::acos(x);
        else if (fn == "atan")  v = std::atan(x);
        else if (fn == "exp")   v = std::exp(x);
        else if (fn == "ln")    v = std::log(x);
        else if (fn == "log10") v = std::log10(x);
        else if (fn == "expm1") v = std::expm1(x);
        else if (fn == "log1p") v = std::log1p(x);
        else if (fn == "sqrt")  v = std::sqrt(x);
        else if (fn == "abs")   v = std::fabs(x);
        else if (fn == "round") v = std::round(x);
        else if (fn == "floor") v = std::floor(x);
        else if (fn == "ceil")  v = std::ceil(x);
        else if (fn == "trunc") v = std::trunc(x);
        else return Fold::NotBuiltin;
    } else if (args.size() == 2 && (fn == "min" || fn == "max")) {
        const double y = args[1]->number;
        v = (fn == "min") ? std::fmin(x, y) : std::fmax(x, y);
    } else {
        return Fold::NotBuiltin;
    }

    if (!std::isfinite(v)) return Fold::OutsideDomain;
    out = v;
    return Fold::Value;
}

// Does `outer(inner(u))` collapse to `u`?
//
// ONE DIRECTION ONLY, and the asymmetry is the whole content of the table.
// `sin(asin(u))` is `u` wherever `asin` is defined, because `asin` lands inside
// the interval `sin` is injective on. `asin(sin(u))` is NOT `u` — it is `u`
// folded into [-pi/2, pi/2] — so it is absent here and stays absent. The same
// split governs cos/acos and tan/atan. `exp`/`ln` compose safely both ways
// (`ln(exp(u))` for every real `u`, `exp(ln(u))` wherever `ln` is defined), and
// so do the accuracy pair.
//
// WHY THE ENGINE NEEDS THIS AT ALL. Since BUCHAR/3-2X the solver isolates an
// unknown by inverting a chain of calls, and it verifies every answer by
// substituting it back — which reconstructs exactly these compositions. Without
// the table a correct solution to `sin(2*x + 1) = c` fails its own check.
bool inverseComposition(const std::string& outer, const std::string& inner) {
    static const std::pair<const char*, const char*> kPairs[] = {
        { "sin",   "asin"  }, { "cos",   "acos"  }, { "tan",   "atan"  },
        { "exp",   "ln"    }, { "ln",    "exp"   },
        { "expm1", "log1p" }, { "log1p", "expm1" }
    };
    for (const auto& [o, i] : kPairs)
        if (outer == o && inner == i) return true;
    return false;
}

TermPtr simplifyPow(const TermPtr& rawBase, const TermPtr& rawExponent) {
    const TermPtr base = simplify(rawBase);
    const TermPtr exponent = simplify(rawExponent);

    if (isUndefined(base)) return base;
    if (isUndefined(exponent)) return exponent;

    if (isNumValue(exponent, 0.0)) return makeNum(1.0);
    if (isNumValue(exponent, 1.0)) return base;
    if (isNumValue(base, 1.0)) return makeNum(1.0);
    if (isNumValue(base, 0.0) && isNum(exponent) && exponent->number > 0.0)
        return makeNum(0.0);
    if (isNum(base) && isNum(exponent)) {
        if (const TermPtr folded = foldFinite(std::pow(base->number, exponent->number)))
            return folded;
        return makeUndefined();
    }

    // (b^p)^q → b^(p*q)
    if (base->kind == TermKind::Pow)
        return simplifyPow(base->args[0], simplifyMul({ base->args[1], exponent }));

    // sqrt(u)^(2k) → u^k. This is the SAME domain assumption as the rule above,
    // not a new one: `sqrt(u)` is `u^(1/2)`, and the engine already licenses
    // `(b^p)^q → b^(p*q)`. It does not fire there only because `sqrt` is spelled
    // as a Call rather than as a Pow, which is a spelling difference and not an
    // algebraic one.
    //
    // Restricted to EVEN INTEGER exponents deliberately. `sqrt(x)^3` would
    // become `x^1.5`, which is correct and is a different SHAPE than the author
    // wrote, and this engine does not change shapes without being asked
    // (BUCHAR/3-2H made the goal explicit for exactly that reason). The even
    // case changes no shape a reader would recognise, because a squared square
    // root is not a shape anyone writes on purpose — it is what an algorithm
    // produces, and `@solve` produces it at every quadratic it verifies.
    if (base->kind == TermKind::Call && base->name == "sqrt" &&
        base->args.size() == 1 && isNum(exponent) &&
        isInteger(exponent->number) &&
        std::fmod(exponent->number, 2.0) == 0.0) {
        return simplifyPow(base->args[0], makeNum(exponent->number / 2.0));
    }

    // (a*b)^n → a^n * b^n for integer n. Distributing over a *product* cannot
    // grow the term (the factor count is preserved), and it is what lets
    // `(k*x)^2` collect against a sibling `k^2 * x^2`. Sums are deliberately
    // not expanded here — that is @expand's job, not @simplify's.
    if (base->kind == TermKind::Mul && isNum(exponent) && isInteger(exponent->number)) {
        std::vector<TermPtr> factors;
        factors.reserve(base->args.size());
        for (const auto& f : base->args) factors.push_back(simplifyPow(f, exponent));
        return simplifyMul(factors);
    }

    return makePow(base, exponent);
}

} // namespace

TermPtr simplify(const TermPtr& t) {
    if (!t) return nullptr;
    struct V {
        std::vector<TermPtr> mapped(const TermPtr& t) const {
            std::vector<TermPtr> out;
            out.reserve(t->args.size());
            for (const auto& a : t->args) out.push_back(simplify(a));
            return out;
        }
        TermPtr onNum(const TermPtr& t) const { return t; }
        TermPtr onSym(const TermPtr& t) const { return t; }
        TermPtr onUndefined(const TermPtr& t) const { return t; }
        TermPtr onAdd(const TermPtr& t) const { return simplifyAdd(t->args); }
        TermPtr onMul(const TermPtr& t) const { return simplifyMul(t->args); }
        TermPtr onPow(const TermPtr& t) const {
            return simplifyPow(t->args[0], t->args[1]);
        }
        TermPtr onCall(const TermPtr& t) const {
            std::vector<TermPtr> args = mapped(t);
            double folded = 0.0;
            const Fold outcome = foldBuiltinCall(t->name, args, folded);
            if (outcome == Fold::Value)
                return makeNum(folded);
            if (outcome == Fold::OutsideDomain)
                return makeUndefined();
            if (args.size() == 1 && args.front() &&
                args.front()->kind == TermKind::Call &&
                args.front()->args.size() == 1 &&
                inverseComposition(t->name, args.front()->name)) {
                return args.front()->args.front();
            }
            return makeCall(t->name, std::move(args));
        }
        // Elementwise, and NOT collapsed. A listing of one element stays a
        // listing of one element: `@length` must keep answering 1, and a
        // `derive` written for a general system must not silently degrade to a
        // scalar when the system happens to have a single equation. Structural
        // identity is the contract here, not algebraic value.
        TermPtr onListing(const TermPtr& t) const {
            return makeListing(mapped(t));
        }
        // Already normal. An atom has no shape to normalise, and folding a
        // string is what `termFromAst` does at the `+` that builds it -- by the
        // time one reaches here it is a single joined value.
        TermPtr onStr(const TermPtr& t) const { return t; }
    };
    return visitTerm(t, V{});
}

// ── Differentiation ──────────────────────────────────────────────────────────

namespace {

// d/dx of a single-argument builtin, as a function of its argument.
// Returns nullptr when the builtin has no symbolic derivative.
TermPtr builtinDerivative(const std::string& fn, const TermPtr& x) {
    if (fn == "sin")  return makeCall("cos", { x });
    if (fn == "cos")  return makeNeg(makeCall("sin", { x }));
    if (fn == "tan")  return makeAdd({ makeNum(1.0),
                                       makePow(makeCall("tan", { x }), makeNum(2.0)) });
    // d/dx asin = 1/sqrt(1 - x^2), d/dx acos its negation, d/dx atan =
    // 1/(1 + x^2). Written with the existing constructors rather than as a
    // special shape, so `@simplify` and the polynomial view read them like any
    // other quotient.
    if (fn == "asin") return makeDiv(makeNum(1.0),
                                     makeCall("sqrt", { makeSub(makeNum(1.0),
                                         makePow(x, makeNum(2.0))) }));
    if (fn == "acos") return makeNeg(makeDiv(makeNum(1.0),
                                     makeCall("sqrt", { makeSub(makeNum(1.0),
                                         makePow(x, makeNum(2.0))) })));
    if (fn == "atan") return makeDiv(makeNum(1.0),
                                     makeAdd({ makeNum(1.0),
                                               makePow(x, makeNum(2.0)) }));
    if (fn == "exp")  return makeCall("exp", { x });
    if (fn == "ln")   return makeDiv(makeNum(1.0), x);
    if (fn == "sqrt") return makeDiv(makeNum(1.0),
                                     makeMul({ makeNum(2.0), makeCall("sqrt", { x }) }));
    // The accuracy pair. Their derivatives are written in the ordinary
    // functions rather than in themselves — d/dx expm1(x) really is exp(x), not
    // expm1(x) — because the whole point of the pair is a small *value*, and a
    // derivative that no longer cancels has nothing left to preserve.
    if (fn == "expm1") return makeCall("exp", { x });
    if (fn == "log1p") return makeDiv(makeNum(1.0), makeAdd({ makeNum(1.0), x }));
    return nullptr;
}

} // namespace

TermPtr differentiate(const TermPtr& t, const std::string& var, std::string& error) {
    if (!t) return nullptr;
    if (isUndefined(t)) return t;

    // A sort rule, stated once at the top rather than as a Listing arm below
    // (BUCHAR/3-4). The wording stays exactly what it was, because the guard
    // centralises WHAT is refused and not WHAT IS SAID: this message names the
    // operator that asked and the repair that fixes it, and a generic sentence
    // would be a net loss.
    //
    // STILL DECLINED, and no longer for 3-2P's reason. `@d` over a listing IS
    // elementwise since 3-2V(a) — but the map lives in the `@d` arm of
    // `symbolic_pass.cpp`, above this function, precisely so that this refusal
    // can stay in place for the OTHER callers: the by-parts and verification
    // steps of `@integrate`, and the L'Hopital and Taylor steps of `@limit` and
    // `@series`. Each of those differentiates an intermediate of its own making
    // and would be wrong, not merely surprising, if handed a listing — a limit
    // of a listing has no meaning this algebra can supply. Distributing here
    // would give all three a silent elementwise reading none of them asked for.
    // Two sorts arrive here and they are two different mistakes, so the rule is
    // shared and the wording is not (BUCHAR/3-5). Telling the author of
    // `@d[x]("k")` to "select an element with @part" would send them looking for
    // a listing they never wrote.
    if (!requireAlgebraic(t, isStr(t)
            ? "cannot differentiate a compile-time string; '@d' differentiates "
              "an algebraic expression, and a string is text rather than a "
              "quantity that varies"
            : "cannot differentiate a listing here; '@d' maps over "
              "the elements of a listing, but the operator that "
              "asked for this derivative works on a single "
              "expression, so select an element (with '@part') "
              "before applying it", error))
        return nullptr;

    struct V {
        const std::string& var;
        std::string& error;

        TermPtr onNum(const TermPtr&) const { return makeNum(0.0); }
        TermPtr onUndefined(const TermPtr& t) const { return t; }

        // Every symbol other than the differentiation variable is a captured
        // constant, per the language contract.
        TermPtr onSym(const TermPtr& t) const {
            return makeNum(t->name == var ? 1.0 : 0.0);
        }

        TermPtr onAdd(const TermPtr& t) const {
            std::vector<TermPtr> parts;
            parts.reserve(t->args.size());
            for (const auto& a : t->args) {
                const TermPtr d = differentiate(a, var, error);
                if (!d) return nullptr;
                parts.push_back(d);
            }
            return makeAdd(std::move(parts));
        }

        TermPtr onMul(const TermPtr& t) const {
            // n-ary product rule: sum over i of d(arg_i) * (all the others).
            std::vector<TermPtr> parts;
            parts.reserve(t->args.size());
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                const TermPtr d = differentiate(t->args[i], var, error);
                if (!d) return nullptr;
                std::vector<TermPtr> factors{ d };
                for (std::size_t j = 0; j < t->args.size(); ++j)
                    if (j != i) factors.push_back(t->args[j]);
                parts.push_back(makeMul(std::move(factors)));
            }
            return makeAdd(std::move(parts));
        }

        TermPtr onPow(const TermPtr& t) const {
            const TermPtr base = t->args[0];
            const TermPtr exponent = t->args[1];
            // The general rule d(b^e) = b^e * (e' * ln b + e * b'/b) needs a
            // logarithm and is only meaningful when b > 0. Physical-quantity
            // code uses constant exponents, so this phase supports exactly that
            // and says so rather than emitting something unsound.
            if (!isNum(exponent)) {
                error = "cannot differentiate a power whose exponent is not a "
                        "numeric constant (got '" + toText(exponent) + "')";
                return nullptr;
            }
            if (!referencesSymbol(base, var)) return makeNum(0.0);
            const TermPtr dbase = differentiate(base, var, error);
            if (!dbase) return nullptr;
            return makeMul({ makeNum(exponent->number),
                             makePow(base, makeNum(exponent->number - 1.0)),
                             dbase });
        }

        TermPtr onCall(const TermPtr& t) const {
            if (t->args.size() != 1) {
                error = "cannot differentiate '" + t->name +
                        "': only single-argument builtins have a derivative rule";
                return nullptr;
            }
            const TermPtr inner = t->args[0];
            if (!referencesSymbol(inner, var)) return makeNum(0.0);
            const TermPtr outer = builtinDerivative(t->name, inner);
            if (!outer) {
                error = "'" + t->name + "' has no symbolic derivative";
                return nullptr;
            }
            const TermPtr dinner = differentiate(inner, var, error);
            if (!dinner) return nullptr;
            return makeMul({ outer, dinner });   // chain rule
        }

        // Refused by requireAlgebraic above, so these arms are unreachable.
        // They exist because visitTerm demands them, which is the mechanism that
        // stops a future non-algebraic kind from quietly acquiring a derivative
        // here.
        TermPtr onListing(const TermPtr&) const { return nullptr; }
        TermPtr onStr(const TermPtr&) const { return nullptr; }
    };
    return visitTerm(t, V{ var, error });
}

// ── Limits ───────────────────────────────────────────────────────────────────

namespace {

// How many times L'Hôpital's rule may be applied before the attempt is declared
// unresolved. Not a correctness parameter — the rule is sound however often it
// is applied — but a termination guarantee, because `0/0` can reproduce itself
// forever and a compiler may not hang on a source file.
//
// The number is not arbitrary. One round is needed per ORDER OF VANISHING of the
// denominator, and asQuotient's common denominator for the k-th derivative of a
// quotient grows with k: the fourth derivative of `sin(x)/x` sits over `x^5`, so
// it needs five. A cap tight enough to be a "sanity" limit would reject ordinary
// expansions. This is a runaway guard, and 24 differentiations of a term this
// stage can hold is instant.
constexpr int kMaxLHopital = 24;

TermPtr productOf(const std::vector<TermPtr>& factors) {
    if (factors.empty())      return makeNum(1.0);
    if (factors.size() == 1)  return factors.front();
    return makeMul(factors);
}

// Would evaluating this term run into a value the algebra cannot report?
//
// This is the whole reason limits are an operator rather than a substitution.
// The scan runs on the substituted-but-UNSIMPLIFIED term, and that is still the
// right moment even now that simplify no longer destroys the evidence (3-2T):
// `sin(0) * 0^-1` used to simplify to `0` outright, and today it simplifies to
// Undefined instead — honest, but no longer enough to distinguish 0/0 from a
// domain failure.
// Reading the form before normalisation is what lets the operator name WHICH of
// the three cases it is, which a normalised term no longer distinguishes.
//
// Two hazards, matching the two ways the algebra can produce a non-finite value:
// a builtin evaluated outside its domain, and a negative power of something that
// vanishes. They are reported separately because they have different repairs and
// a single message for both would misdescribe one of them — `ln(x)` at 0 is not
// a `0 * infinity` form and telling its author to write a quotient is advice
// that cannot be followed. The offending function is named for the same reason.
struct Hazard {
    bool        domain      = false;  // a builtin applied outside its domain
    bool        wildArgument = false; // a builtin whose ARGUMENT has no finite value
    bool        nonFinite   = false;  // a vanishing divisor, or an infinity
    std::string fn;                   // the builtin, when either flag is set

    bool any() const { return domain || wildArgument || nonFinite; }
};

void scanHazards(const TermPtr& t, Hazard& out) {
    if (!t) return;

    if (divergesAt(t)) out.nonFinite = true;

    if (t->kind == TermKind::Call) {
        std::vector<TermPtr> args;
        args.reserve(t->args.size());
        for (const auto& a : t->args) args.push_back(simplify(a));

        // A call whose argument diverges is a different fact from a call
        // applied outside its domain, and conflating them misdescribes both:
        // `sin(1/x)` at 0 is not a misuse of `sin`, it is `sin` of something
        // that has no finite value. The distinction is what makes the
        // diagnostic actionable — one says fix the point, the other says the
        // inner expression is the problem.
        bool argumentDiverges = false;
        for (const auto& a : args) if (divergesAt(a)) argumentDiverges = true;

        if (argumentDiverges) {
            out.wildArgument = true;
            if (out.fn.empty()) out.fn = t->name;
        } else {
            double v = 0.0;
            if (foldBuiltinCall(t->name, args, v) == Fold::OutsideDomain) {
                out.domain = true;
                if (out.fn.empty()) out.fn = t->name;
            }
        }
    }

    for (const auto& a : t->args) scanHazards(a, out);
}

// Evaluate one half of a quotient at the point. Each half is simplified on its
// own, which is exactly what keeps the `0 * inf` interaction from arising: the
// two values only ever meet after both are known.
TermPtr valueAt(const TermPtr& t, const std::string& var, const TermPtr& point) {
    return simplify(substituteSymbols(t, { { var, point } }));
}

// Split a denominator factor into its base and positive exponent: `x^3` → (x, 3),
// a bare `x` → (x, 1). splitQuotient has already made the exponent positive.
std::pair<TermPtr, double> denominatorPower(const TermPtr& f) {
    if (f->kind == TermKind::Pow && isNum(f->args[1]))
        return { f->args[0], f->args[1]->number };
    return { f, 1.0 };
}

// Write `t` as a single numerator over a single denominator.
//
// WHY THIS IS NEEDED AT ALL, since splitQuotient already exists: every
// derivative of a quotient is a *sum* of quotients — d(sin(x)/x) is
// `cos(x)/x - sin(x)/x^2` — and splitQuotient reports no denominator for an Add.
// Without this, L'Hopital would apply to a bare quotient and to nothing else, so
// `@series` of any quotient would fail at every order above the zeroth. This is
// therefore the minimum for the stated scope rather than an extension of it.
//
// The common denominator is the LCM over distinct bases (the greatest exponent
// each base carries), NOT the product of the summands' denominators. That
// distinction is not tidiness: L'Hopital must be applied once per order of
// vanishing, so a denominator inflated from `x^5` to `x^15` by blind
// multiplication would need three times as many rounds and would hit the
// termination cap on an expansion that is perfectly ordinary.
//
// Nothing is cancelled and no factorisation happens — this is cross
// multiplication, not rational normal form, which stays out of scope.
void asQuotient(const TermPtr& t, TermPtr& num, TermPtr& den) {
    if (t->kind != TermKind::Add) {
        std::vector<TermPtr> n;
        std::vector<TermPtr> d;
        splitQuotient(t, n, d);
        num = productOf(n);
        den = productOf(d);
        return;
    }

    // Each summand's numerator, and its denominator as base → exponent.
    std::vector<TermPtr> numerators;
    std::vector<std::map<std::string, std::pair<TermPtr, double>>> denominators;
    std::map<std::string, std::pair<TermPtr, double>> common;

    for (const auto& summand : t->args) {
        std::vector<TermPtr> n;
        std::vector<TermPtr> d;
        splitQuotient(summand, n, d);
        numerators.push_back(productOf(n));

        std::map<std::string, std::pair<TermPtr, double>> powers;
        for (const auto& f : d) {
            const auto [base, exponent] = denominatorPower(f);
            const std::string key = canonicalKey(base);
            auto it = powers.find(key);
            if (it == powers.end()) powers.emplace(key, std::make_pair(base, exponent));
            else it->second.second += exponent;

            auto c = common.find(key);
            if (c == common.end()) common.emplace(key, std::make_pair(base, exponent));
            else c->second.second = std::max(c->second.second, powers.at(key).second);
        }
        denominators.push_back(std::move(powers));
    }

    if (common.empty()) {
        num = t;
        den = makeNum(1.0);
        return;
    }

    std::vector<TermPtr> denFactors;
    for (const auto& [key, entry] : common) {
        (void)key;
        denFactors.push_back(entry.second == 1.0
            ? entry.first
            : makePow(entry.first, makeNum(entry.second)));
    }
    den = simplify(productOf(denFactors));

    // Each summand is scaled by whatever the common denominator has that the
    // summand's own denominator lacks.
    std::vector<TermPtr> scaled;
    for (std::size_t i = 0; i < numerators.size(); ++i) {
        std::vector<TermPtr> factors{ numerators[i] };
        for (const auto& [key, entry] : common) {
            const auto it = denominators[i].find(key);
            const double have = (it == denominators[i].end()) ? 0.0 : it->second.second;
            const double need = entry.second - have;
            if (need <= 0.0) continue;
            factors.push_back(need == 1.0 ? entry.first
                                          : makePow(entry.first, makeNum(need)));
        }
        scaled.push_back(productOf(factors));
    }
    num = simplify(makeAdd(std::move(scaled)));
}

} // namespace

TermPtr limitAt(const TermPtr& t, const std::string& var, const TermPtr& point,
                std::string& error) {
    if (!t || !point) return nullptr;

    // A point that mentions the variable is not a point. Left unchecked it would
    // quietly produce a shift of zero and a coefficient evaluated at the wrong
    // place, which is the kind of wrong answer that survives review.
    if (referencesSymbol(point, var)) {
        error = "the point mentions '" + var + "' itself";
        return nullptr;
    }

    const TermPtr substituted = substituteSymbols(t, { { var, point } });
    Hazard hazard;
    scanHazards(substituted, hazard);
    if (!hazard.any()) return simplify(substituted);

    // Something in there evaluates to a non-finite value. Write it as a single
    // quotient and find out which of the three cases it is.
    TermPtr num;
    TermPtr den;
    asQuotient(t, num, den);

    if (hazard.domain) {
        // A domain error is not an indeterminate form and L'Hopital has nothing
        // to say about it. Naming the function is the whole diagnostic: the
        // author has to change the expression or the point, and needs to know
        // which call went out of range.
        error = "'" + hazard.fn + "' is evaluated outside its domain there";
        return nullptr;
    }

    if (hazard.wildArgument) {
        error = "the argument of '" + hazard.fn +
                "' has no finite value there, so the call has no limit";
        return nullptr;
    }

    if (isNumValue(den, 1.0)) {
        // A non-finite value with nothing under the bar: a product of the
        // `0 * infinity` form. The first cut does not rewrite a product into a
        // quotient, and says so rather than guessing — naming the repair,
        // because writing it as a quotient is usually a one-line change.
        error = "it does not evaluate to a finite value at that point, and it is "
                "not a quotient, so L'Hopital's rule does not apply; if this is a "
                "'0 * infinity' form, write it as a quotient";
        return nullptr;
    }

    for (int applied = 0; applied <= kMaxLHopital; ++applied) {
        const TermPtr nv = valueAt(num, var, point);
        const TermPtr dv = valueAt(den, var, point);

        const bool zeroOverZero = isNumValue(nv, 0.0) && isNumValue(dv, 0.0);
        // "Has no finite value", not "is a non-finite number". Since 3-2U a
        // divergent half simplifies to Undefined, which divergesAt recognises;
        // the recursive scan also covers composite halves produced by repeated
        // L'Hopital steps. A narrow Num-only test once misclassified
        // `(1/x)/(1/x^2)` and divided two invalid terms into an answer of 1.
        const bool wildNum      = containsDivergence(nv);
        const bool wildDen      = containsDivergence(dv);
        const bool infOverInf   = wildNum && wildDen;

        if (!zeroOverZero && !infOverInf) {
            // Determinate, if we can see both halves. A denominator that
            // vanishes against a numerator that does not is a genuine pole, and
            // saying "it diverges" is the useful answer for a numerical model.
            if (isNumValue(dv, 0.0)) {
                error = "it diverges: the denominator vanishes at that point and "
                        "the numerator does not";
                return nullptr;
            }
            // Anything else we cannot classify — a denominator that is neither
            // provably zero nor a finite value, typically because the point
            // involves a symbolic constant the algebra cannot evaluate exactly.
            // Declining beats guessing.
            if (wildNum || wildDen) {
                error = "it does not evaluate to a finite value at that point";
                return nullptr;
            }
            return simplify(makeDiv(nv, dv));
        }

        if (applied == kMaxLHopital) break;

        // L'Hopital: differentiate the halves separately, never as a quotient.
        const TermPtr dnum = differentiate(num, var, error);
        if (!dnum) return nullptr;
        const TermPtr dden = differentiate(den, var, error);
        if (!dden) return nullptr;
        num = simplify(dnum);
        den = simplify(dden);
    }

    error = "L'Hopital's rule did not resolve it within " +
            std::to_string(kMaxLHopital) + " applications";
    return nullptr;
}

// ── Taylor series ────────────────────────────────────────────────────────────

TermPtr taylorSeries(const TermPtr& t, const std::string& var,
                     const TermPtr& point, int order, std::string& error) {
    if (!t || !point) return nullptr;
    if (referencesSymbol(point, var)) {
        error = "the expansion point mentions '" + var + "' itself";
        return nullptr;
    }

    // `(x - p)`, built rather than simplified. simplify() would sort the two
    // summands canonically and render the shift as `-p + x`, which is correct
    // and unreadable in the one place a series has to be read. An expansion
    // about zero is the one case that must not keep the subtraction, so it is
    // taken by testing the point rather than by normalising the difference.
    const TermPtr origin = simplify(point);
    const TermPtr shift = isNumValue(origin, 0.0)
        ? makeSym(var)
        : makeSub(makeSym(var), origin);

    std::vector<TermPtr> summands;
    TermPtr derivative = t;
    double factorial = 1.0;

    for (int k = 0; k <= order; ++k) {
        if (k > 0) factorial *= static_cast<double>(k);
        // `order` has no upper bound of its own, and 171! is not representable.
        // Declining beats emitting `1/inf`, which simplify would then fold to a
        // zero coefficient and silently drop the term (3-2T).
        if (!std::isfinite(factorial)) {
            error = "the order is too high: " + std::to_string(k) +
                    "! is not a representable number";
            return nullptr;
        }

        // The k-th coefficient is the LIMIT of the k-th derivative at p, not its
        // value there. That is the textbook definition, and taking it literally
        // is what gives a removable singularity the right answer instead of a
        // silent zero — see limitAt.
        const TermPtr coefficient = limitAt(derivative, var, point, error);
        if (!coefficient) return nullptr;

        // A vanishing coefficient contributes nothing, and dropping it is not
        // cosmetic: an undropped `0 * (x - p)^k` would materialise the symbol
        // `x` into ordinary AST even where the expansion does not depend on it,
        // and name resolution would then report an identifier the programmer
        // never wrote.
        if (!isNumValue(coefficient, 0.0)) {
            // One FLAT product, so splitQuotient puts `k!` under the bar and
            // negativeSummand can still see a leading negative coefficient and
            // render the summand as a subtraction. A nested Mul would defeat
            // both, because neither helper looks through one — a coefficient of
            // `-sin(p)` is itself a Mul, and leaving it nested renders the sum
            // as `... + -sin(p) * ...` instead of `... - sin(p) * ...`.
            std::vector<TermPtr> factors;
            if (coefficient->kind == TermKind::Mul)
                factors.assign(coefficient->args.begin(), coefficient->args.end());
            else if (!isNumValue(coefficient, 1.0))
                factors.push_back(coefficient);
            if (k == 1)      factors.push_back(shift);
            else if (k >  1) factors.push_back(makePow(shift, makeNum(k)));
            if (factorial != 1.0)
                factors.push_back(makePow(makeNum(factorial), makeNum(-1.0)));
            summands.push_back(productOf(factors));
        }

        if (k == order) break;
        const TermPtr next = differentiate(derivative, var, error);
        if (!next) return nullptr;
        // Simplifying between orders is what stops the product rule growing the
        // intermediate terms factorially — the same reason `@d` does it.
        derivative = simplify(next);
    }

    if (summands.empty())     return makeNum(0.0);
    if (summands.size() == 1) return summands.front();

    // Deliberately NOT simplify()d: sortCanonically would reorder the sum out of
    // ascending degree, and a truncated series whose terms are shuffled is
    // unreadable for the one job it has — being checked by eye. `@simplify`
    // composes over this and owns the numeric-shape decision, with a goal.
    return makeAdd(std::move(summands));
}

} // namespace bucle::langs::buchar::symbolic
