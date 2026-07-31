// =============================================
// File: languages\buchar\sem\src\symbolic_term.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <algorithm>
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
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Add;
    t->args = std::move(args);
    return t;
}

TermPtr makeMul(std::vector<TermPtr> args) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Mul;
    t->args = std::move(args);
    return t;
}

TermPtr makePow(TermPtr base, TermPtr exponent) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Pow;
    t->args = { std::move(base), std::move(exponent) };
    return t;
}

TermPtr makeCall(const std::string& name, std::vector<TermPtr> args) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Call;
    t->name = name;
    t->args = std::move(args);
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

std::string canonicalKey(const TermPtr& t) {
    if (!t) return "?";
    switch (t->kind) {
        case TermKind::Num: return "N" + numText(t->number);
        case TermKind::Sym: return "S" + t->name;
        case TermKind::Add:
        case TermKind::Mul:
        case TermKind::Pow:
        case TermKind::Call: break;
    }
    std::string out;
    switch (t->kind) {
        case TermKind::Add:  out = "A("; break;
        case TermKind::Mul:  out = "M("; break;
        case TermKind::Pow:  out = "P("; break;
        default:             out = "C" + t->name + "("; break;
    }
    for (std::size_t i = 0; i < t->args.size(); ++i) {
        if (i) out += ",";
        out += canonicalKey(t->args[i]);
    }
    out += ")";
    return out;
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
    switch (t->kind) {
        case TermKind::Num: return numText(t->number);
        case TermKind::Sym: return t->name;
        case TermKind::Add: {
            std::string out = "(";
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) out += " + ";
                out += toText(t->args[i]);
            }
            return out + ")";
        }
        case TermKind::Mul: {
            std::string out = "(";
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) out += " * ";
                out += toText(t->args[i]);
            }
            return out + ")";
        }
        case TermKind::Pow:
            return "(" + toText(t->args[0]) + "^" + toText(t->args[1]) + ")";
        case TermKind::Call: {
            std::string out = t->name + "(";
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) out += ", ";
                out += toText(t->args[i]);
            }
            return out + ")";
        }
    }
    return "?";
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
    switch (t->kind) {
        case TermKind::Num:
            // A negative literal is a prefix minus as far as `2 * -3` is
            // concerned, so it must parenthesise like one.
            return (t->number < 0.0) ? kPrecUnary : kPrecAtom;
        case TermKind::Sym:
        case TermKind::Call:
            return kPrecAtom;
        case TermKind::Add:
            return kPrecAdd;
        case TermKind::Mul:
            return leadingNegativeOne(t) ? kPrecUnary : kPrecMul;
        case TermKind::Pow:
            return rendersAsQuotient(t) ? kPrecMul : kPrecPow;
    }
    return kPrecAtom;
}

std::string renderBare(const TermPtr& t) {
    switch (t->kind) {
        case TermKind::Num: return numText(t->number);
        case TermKind::Sym: return t->name;

        case TermKind::Add: {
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

        case TermKind::Mul:
            if (leadingNegativeOne(t))
                return "-" + renderProduct(t, /*dropLeadingNegativeOne*/true);
            return renderProduct(t, false);

        case TermKind::Pow: {
            if (rendersAsQuotient(t)) return renderProduct(t, false);
            // `^` is right-associative, so the base needs parentheses whenever it
            // is anything but an atom (`(x^2)^3` differs from `x^2^3`), while the
            // exponent never does.
            return render(t->args[0], kPrecAtom) + "^" + render(t->args[1], kPrecPow);
        }

        case TermKind::Call: {
            std::string out = t->name + "(";
            for (std::size_t i = 0; i < t->args.size(); ++i) {
                if (i) out += ", ";
                out += render(t->args[i], kPrecAdd);
            }
            return out + ")";
        }
    }
    return "?";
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
    switch (t->kind) {
        case TermKind::Add:  return makeAdd(std::move(args));
        case TermKind::Mul:  return makeMul(std::move(args));
        case TermKind::Pow:  return makePow(args[0], args[1]);
        case TermKind::Call: return makeCall(t->name, std::move(args));
        case TermKind::Num:
        case TermKind::Sym:  break;   // handled above; no args to rebuild
    }
    return t;
}

// ── Simplification ───────────────────────────────────────────────────────────

namespace {

TermPtr simplifyAdd(const std::vector<TermPtr>& rawArgs);
TermPtr simplifyMul(const std::vector<TermPtr>& rawArgs);
TermPtr simplifyPow(const TermPtr& base, const TermPtr& exponent);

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
        if (s->kind == TermKind::Add) {
            for (const auto& inner : s->args) flat.push_back(inner);
        } else {
            flat.push_back(s);
        }
    }

    // Collect like terms: group by the non-numeric part, sum the coefficients.
    double constant = 0.0;
    std::vector<std::string> order;                 // first-seen order, then sorted
    std::map<std::string, std::pair<double, TermPtr>> groups;
    for (const auto& a : flat) {
        auto [coeff, rest] = splitCoefficient(a);
        if (!rest) { constant += coeff; continue; }
        const std::string key = canonicalKey(rest);
        auto it = groups.find(key);
        if (it == groups.end()) {
            groups.emplace(key, std::make_pair(coeff, rest));
            order.push_back(key);
        } else {
            it->second.first += coeff;
        }
    }

    std::vector<TermPtr> out;
    for (const auto& key : order) {
        const auto& [coeff, rest] = groups.at(key);
        if (coeff == 0.0) continue;                  // x - x vanishes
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
            coeff *= a->number;
            if (coeff == 0.0) return makeNum(0.0);   // annihilate early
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
        if (isNumValue(total, 0.0)) continue;        // x / x vanishes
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

TermPtr simplifyPow(const TermPtr& rawBase, const TermPtr& rawExponent) {
    const TermPtr base = simplify(rawBase);
    const TermPtr exponent = simplify(rawExponent);

    if (isNumValue(exponent, 0.0)) return makeNum(1.0);
    if (isNumValue(exponent, 1.0)) return base;
    if (isNumValue(base, 1.0)) return makeNum(1.0);
    if (isNumValue(base, 0.0) && isNum(exponent) && exponent->number > 0.0)
        return makeNum(0.0);
    if (isNum(base) && isNum(exponent))
        return makeNum(std::pow(base->number, exponent->number));

    // (b^p)^q → b^(p*q)
    if (base->kind == TermKind::Pow)
        return simplifyPow(base->args[0], simplifyMul({ base->args[1], exponent }));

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
    switch (t->kind) {
        case TermKind::Num:
        case TermKind::Sym:
            return t;
        case TermKind::Add:
            return simplifyAdd(t->args);
        case TermKind::Mul:
            return simplifyMul(t->args);
        case TermKind::Pow:
            return simplifyPow(t->args[0], t->args[1]);
        case TermKind::Call: {
            std::vector<TermPtr> args;
            args.reserve(t->args.size());
            for (const auto& a : t->args) args.push_back(simplify(a));
            return makeCall(t->name, std::move(args));
        }
    }
    return t;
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

    switch (t->kind) {
        case TermKind::Num:
            return makeNum(0.0);

        case TermKind::Sym:
            // Every symbol other than the differentiation variable is a captured
            // constant, per the language contract.
            return makeNum(t->name == var ? 1.0 : 0.0);

        case TermKind::Add: {
            std::vector<TermPtr> parts;
            parts.reserve(t->args.size());
            for (const auto& a : t->args) {
                const TermPtr d = differentiate(a, var, error);
                if (!d) return nullptr;
                parts.push_back(d);
            }
            return makeAdd(std::move(parts));
        }

        case TermKind::Mul: {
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

        case TermKind::Pow: {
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

        case TermKind::Call: {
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
    }
    return nullptr;
}

} // namespace bucle::langs::buchar::symbolic
