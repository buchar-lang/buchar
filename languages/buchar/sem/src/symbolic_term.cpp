// =============================================
// File: languages\buchar\sem\src\symbolic_term.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>

#include <bucle/compiler/backend/runtime/libm.hpp>

#include <algorithm>
#include <cctype>
#include <charconv>
#include <cmath>
#include <complex>
#include <cstdint>
#include <cstring>
#include <limits>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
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

// The digits of a Num that is not a fraction. An exact integer past 2^53 spells
// its own digits (BUCHAR/3-17): its double would print a neighbour, or an
// exponent form a reader takes for a real.
std::string intOrNumText(const TermPtr& t) {
    if (t->hasRatio && t->ratio.den == 1) return std::to_string(t->ratio.num);
    return numText(t->number);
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

// Both components finite. The complex counterpart of the `std::isfinite` guard
// the finite-fold discipline (BUCHAR/3-2T) applies to every folded real, and it
// has to be both: a constant with a finite real part and an infinite imaginary
// one is no more representable than an infinite real.
bool cpxFinite(const std::complex<double>& z) {
    return std::isfinite(z.real()) && std::isfinite(z.imag());
}

// An integer power computed by repeated complex multiplication rather than by
// std::pow (BUCHAR/3-11).
//
// This is the reason `I` may fold at all. `std::pow(std::complex(0,1), 2.0)`
// goes through exp(2 * log(i)) and lands near (-1, 1.2246e-16); the binary
// exponentiation below computes (0+1i)*(0+1i) = (-1+0i) with no rounding
// whatsoever, so `I^2` is EXACTLY -1 and `makeCpx` then normalises it to the Num
// -1. An approximate answer here would defeat every exact test downstream in
// precisely the way folding `pi` would, which is what the asymmetry between `I`
// and `pi` turns on.
std::complex<double> cpxIntPow(std::complex<double> base, long long n) {
    const bool negative = n < 0;
    unsigned long long e = negative ? static_cast<unsigned long long>(-(n + 1)) + 1u
                                    : static_cast<unsigned long long>(n);
    std::complex<double> acc(1.0, 0.0);
    while (e) {
        if (e & 1u) acc *= base;
        base *= base;
        e >>= 1;
    }
    return negative ? std::complex<double>(1.0, 0.0) / acc : acc;
}

// ── The complex elementary functions (BUCLE/RUNTIME-15-LIBM) ────────────────
//
// A complex fold computes what buchar_complex_rt.c computes at run time,
// formula for formula, over the runtime's own real functions. It went through
// std::complex before, which reached the host's libm and, for tan and sqrt,
// used formulas of its own - so a folded constant and the value the program
// would have computed could differ by more than the last bit, and the folded
// one differed again between machines. Each body below is the runtime body of
// the same name with the bucle_rt_* doors spelled as bucle::runtime::libm.
//
// sinh, cosh and tanh of a complex value have no runtime counterpart. They fold
// through sinh(z) = -i sin(iz), cosh(z) = cos(iz) and tanh(z) = -i tan(iz),
// which keeps them on the runtime's formulas; a multiplication by i is a swap
// and a negation, so the identities cost no rounding.
namespace libm = ::bucle::runtime::libm;

using Cpx = std::complex<double>;

Cpx timesI(const Cpx& z) { return { -z.imag(), z.real() }; }
Cpx timesMinusI(const Cpx& z) { return { z.imag(), -z.real() }; }

double cpxAbs(const Cpx& z) { return libm::hypot(z.real(), z.imag()); }
double cpxArg(const Cpx& z) { return libm::atan2(z.imag(), z.real()); }

Cpx cpxExp(const Cpx& z) {
    const double scale = libm::exp(z.real());
    return { scale * libm::cos(z.imag()), scale * libm::sin(z.imag()) };
}

Cpx cpxLog(const Cpx& z) { return { libm::log(cpxAbs(z)), cpxArg(z) }; }

Cpx cpxSin(const Cpx& z) {
    return { libm::sin(z.real()) * libm::cosh(z.imag()),
             libm::cos(z.real()) * libm::sinh(z.imag()) };
}

Cpx cpxCos(const Cpx& z) {
    return { libm::cos(z.real()) * libm::cosh(z.imag()),
             -(libm::sin(z.real()) * libm::sinh(z.imag())) };
}

Cpx cpxTan(const Cpx& z) {
    const double re = z.real();
    const double im = z.imag();
    if (std::fabs(im) > 350.0)
        return { std::copysign(0.0, libm::sin(2.0 * re)), std::copysign(1.0, im) };
    const double denominator = libm::cos(2.0 * re) + libm::cosh(2.0 * im);
    return { libm::sin(2.0 * re) / denominator,
             libm::sinh(2.0 * im) / denominator };
}

// Principal square root, with buchar_complex_sqrt's explicit axes and infinity
// arms.
Cpx cpxSqrt(const Cpx& z) {
    const double re = z.real();
    const double im = z.imag();
    if (im == 0.0) {
        if (re < 0.0) return { 0.0, std::copysign(std::sqrt(-re), im) };
        return { std::sqrt(re), std::copysign(0.0, im) };
    }
    if (std::isinf(im)) return { std::numeric_limits<double>::infinity(), im };
    if (std::isinf(re)) {
        if (re > 0.0) return { re, std::copysign(0.0, im) };
        return { 0.0, std::copysign(-re, im) };
    }
    const double magnitude = cpxAbs(z);
    if (re >= 0.0) {
        const double t = std::sqrt(0.5 * (magnitude + re));
        return { t, im / (2.0 * t) };
    }
    const double t = std::sqrt(0.5 * (magnitude - re));
    return { std::fabs(im) / (2.0 * t), std::copysign(t, im) };
}

Cpx cpxSinh(const Cpx& z) { return timesMinusI(cpxSin(timesI(z))); }
Cpx cpxCosh(const Cpx& z) { return cpxCos(timesI(z)); }
Cpx cpxTanh(const Cpx& z) { return timesMinusI(cpxTan(timesI(z))); }

// ── Exact rational arithmetic (BUCHAR/3-15) ──────────────────────────────────
//
// A fraction's parts are bounded by 2^53 and an integer's by int64, so an
// intermediate product does not fit int64. Each step is therefore checked, and a
// step that would overflow reports failure: the caller then computes the same
// operation in floating point, which is what it computed before exact rationals
// existed.

constexpr std::int64_t kExactLimit = std::int64_t{ 1 } << 53;

std::int64_t magnitude(std::int64_t v) { return v < 0 ? -v : v; }

std::int64_t gcd64(std::int64_t a, std::int64_t b) {
    a = magnitude(a);
    b = magnitude(b);
    while (b) {
        const std::int64_t r = a % b;
        a = b;
        b = r;
    }
    return a;
}

bool checkedMul(std::int64_t a, std::int64_t b, std::int64_t& out) {
    if (a == 0 || b == 0) { out = 0; return true; }
    if (magnitude(a) > std::numeric_limits<std::int64_t>::max() / magnitude(b))
        return false;
    out = a * b;
    return true;
}

bool checkedAdd(std::int64_t a, std::int64_t b, std::int64_t& out) {
    if ((b > 0 && a > std::numeric_limits<std::int64_t>::max() - b) ||
        (b < 0 && a < std::numeric_limits<std::int64_t>::min() - b))
        return false;
    out = a + b;
    return true;
}

// Lowest terms, positive denominator, and inside the bound — or false. The
// bound is 2^53 for a fraction and int64 for an integer (BUCHAR/3-17); INT64_MIN
// is outside it, because neither its magnitude nor its negation is an int64.
bool normalizedRatio(std::int64_t num, std::int64_t den, Rational& out) {
    constexpr std::int64_t kMin = std::numeric_limits<std::int64_t>::min();
    if (den == 0 || num == kMin || den == kMin) return false;
    if (den < 0) { num = -num; den = -den; }
    const std::int64_t g = gcd64(num, den);
    if (g > 1) { num /= g; den /= g; }
    if (den != 1 && (magnitude(num) > kExactLimit || den > kExactLimit)) return false;
    out = Rational{ num, den };
    return true;
}

Real exactReal(const Rational& q) {
    Real r;
    r.exact = true;
    r.ratio = q;
    // One division of two exactly representable operands, or for an integer one
    // conversion: correctly rounded either way.
    r.value = q.den == 1 ? static_cast<double>(q.num)
                         : static_cast<double>(q.num) / static_cast<double>(q.den);
    return r;
}

bool ratioSum(const Rational& a, const Rational& b, Rational& out) {
    const std::int64_t g = gcd64(a.den, b.den);
    std::int64_t left = 0;
    std::int64_t right = 0;
    std::int64_t num = 0;
    std::int64_t den = 0;
    return checkedMul(a.num, b.den / g, left) && checkedMul(b.num, a.den / g, right) &&
           checkedAdd(left, right, num) && checkedMul(a.den, b.den / g, den) &&
           normalizedRatio(num, den, out);
}

bool ratioProduct(const Rational& a, const Rational& b, Rational& out) {
    // Cross-cancelled first, so the product stays small whenever its lowest
    // terms are.
    const std::int64_t g1 = std::max<std::int64_t>(gcd64(a.num, b.den), 1);
    const std::int64_t g2 = std::max<std::int64_t>(gcd64(b.num, a.den), 1);
    std::int64_t num = 0;
    std::int64_t den = 0;
    return checkedMul(a.num / g1, b.num / g2, num) &&
           checkedMul(a.den / g2, b.den / g1, den) && normalizedRatio(num, den, out);
}

// A folded numeric coefficient: an exact-aware real part and an imaginary part.
// Two reals combine through Real's exact operations; anything complex combines
// through std::complex<double>, exactly as every coefficient did before, and its
// real part then carries only what Real's constructor grants a double.
struct Coefficient {
    Real re{ 1.0 };
    double im = 0.0;

    std::complex<double> value() const { return { re.value, im }; }
    bool isZero() const { return re.value == 0.0 && im == 0.0; }
    bool isOne() const { return re.value == 1.0 && im == 0.0; }
};

Coefficient fromComplex(const std::complex<double>& z) {
    return Coefficient{ Real(z.real()), z.imag() };
}

bool numericCoefficient(const TermPtr& t, Coefficient& out) {
    if (!t) return false;
    if (t->kind == TermKind::Num) {
        realValue(t, out.re);
        out.im = 0.0;
        return true;
    }
    if (t->kind == TermKind::Cpx) {
        out = Coefficient{ Real(t->number), t->imag };
        return true;
    }
    return false;
}

Coefficient addCoefficients(const Coefficient& a, const Coefficient& b) {
    if (a.im == 0.0 && b.im == 0.0) return Coefficient{ addReal(a.re, b.re), 0.0 };
    return fromComplex(a.value() + b.value());
}

Coefficient mulCoefficients(const Coefficient& a, const Coefficient& b) {
    if (a.im == 0.0 && b.im == 0.0) return Coefficient{ mulReal(a.re, b.re), 0.0 };
    return fromComplex(a.value() * b.value());
}

TermPtr makeCoefficient(const Coefficient& c) {
    if (c.im == 0.0) return makeReal(c.re);
    return makeCpx(c.re.value, c.im);
}

// Split a product into its numeric coefficient and its remaining factors.
// `x` → (1, x); `2*x*y` → (2, x*y); `7` → (7, nullptr).
// This is what lets Add collect `x + x` into `2*x`.
//
// The coefficient is complex since BUCHAR/3-11, and that is what makes
// `I * x + I * x` collect into `2 * I * x` with no arithmetic special case: a
// complex coefficient is a coefficient. Callers reading it back into a term go
// through makeCpx, so a real result reverts to a Num and nothing downstream sees
// a complex constant it did not earn.
//
// The coefficient carries its exactness since BUCHAR/3-15, so `x/3 + x/3`
// collects to `2/3 * x` rather than to a rounded `0.6666666666666666 * x`.
std::pair<Coefficient, TermPtr> splitCoefficient(const TermPtr& t) {
    Coefficient z;
    if (numericCoefficient(t, z)) return { z, nullptr };
    if (t->kind != TermKind::Mul) return { Coefficient{}, t };

    Coefficient coeff;
    std::vector<TermPtr> rest;
    for (const auto& a : t->args) {
        Coefficient f;
        if (numericCoefficient(a, f)) coeff = mulCoefficients(coeff, f);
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

// ── Exact reals (BUCHAR/3-15) ────────────────────────────────────────────────

Real::Real(double v) : value(v), exact(false) {
    if (isInteger(v) && std::fabs(v) <= static_cast<double>(kExactLimit)) {
        exact = true;
        ratio = Rational{ static_cast<std::int64_t>(v), 1 };
    }
}

Real addReal(const Real& a, const Real& b) {
    Rational q;
    if (a.exact && b.exact && ratioSum(a.ratio, b.ratio, q)) return exactReal(q);
    return Real(a.value + b.value);
}

Real mulReal(const Real& a, const Real& b) {
    Rational q;
    if (a.exact && b.exact && ratioProduct(a.ratio, b.ratio, q)) return exactReal(q);
    return Real(a.value * b.value);
}

Real negReal(const Real& a) {
    if (a.exact) return exactReal(Rational{ -a.ratio.num, a.ratio.den });
    return Real(-a.value);
}

Real divReal(const Real& a, const Real& b) {
    Rational inverse;
    Rational q;
    if (a.exact && b.exact && b.ratio.num != 0 &&
        normalizedRatio(b.ratio.den, b.ratio.num, inverse) &&
        ratioProduct(a.ratio, inverse, q))
        return exactReal(q);
    return Real(a.value / b.value);
}

Real powReal(const Real& a, double n) {
    // The cap is cpxIntPow's, for the same reason: past it the result has left
    // every representable range anyway, and the loop should not be what says so.
    const bool candidate = a.exact && isInteger(n) && std::fabs(n) <= 1024.0 &&
                           !(n < 0.0 && a.ratio.num == 0);
    if (candidate) {
        Rational base = a.ratio;
        if (n < 0.0 && !normalizedRatio(base.den, base.num, base))
            return Real(libm::pow(a.value, n));
        auto e = static_cast<unsigned long long>(std::fabs(n));
        Rational acc{ 1, 1 };
        bool ok = true;
        while (ok && e) {
            if (e & 1u) ok = ratioProduct(acc, base, acc);
            e >>= 1;
            if (ok && e) ok = ratioProduct(base, base, base);
        }
        if (ok) return exactReal(acc);
    }
    return Real(libm::pow(a.value, n));
}

Real integerReal(std::int64_t n) {
    if (n == std::numeric_limits<std::int64_t>::min()) return Real(static_cast<double>(n));
    return exactReal(Rational{ n, 1 });
}

bool isFraction(const Real& r) {
    return r.exact && r.ratio.den != 1;
}

namespace {

// An exact integer the double beside it cannot hold (BUCHAR/3-17). Within 2^53
// the double IS the integer, and the term keeps the shape it always had.
bool isWideInteger(const Real& r) {
    return r.exact && r.ratio.den == 1 && magnitude(r.ratio.num) > kExactLimit;
}

} // namespace

// ── Construction ─────────────────────────────────────────────────────────────

TermPtr makeNum(double v) {
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Num;
    t->number = v;
    return t;
}

TermPtr makeReal(const Real& r) {
    if (!isFraction(r) && !isWideInteger(r)) return makeNum(r.value);
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Num;
    t->number = r.value;
    t->hasRatio = true;
    t->ratio = r.ratio;
    return t;
}

// Normalising to Num on a zero imaginary part is the whole safety argument for
// DG-3-11-A option (b): it is what keeps "a Num is a real number" true by
// construction, so the sixty-one `->number` reads that predate this phase still
// see only reals. Every complex result in the engine is built through here.
TermPtr makeCpx(double re, double im) {
    if (im == 0.0) return makeNum(re);
    auto t = std::make_shared<Term>();
    t->kind = TermKind::Cpx;
    t->number = re;
    t->imag = im;
    return t;
}

TermPtr makeCpx(const std::complex<double>& z) {
    return makeCpx(z.real(), z.imag());
}

TermPtr makeImaginaryUnit() {
    return makeCpx(0.0, 1.0);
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

bool isCpx(const TermPtr& t) {
    return t && t->kind == TermKind::Cpx;
}

bool isNumeric(const TermPtr& t) {
    return isNum(t) || isCpx(t);
}

bool numericValue(const TermPtr& t, std::complex<double>& out) {
    if (!t) return false;
    if (t->kind == TermKind::Num) { out = { t->number, 0.0 }; return true; }
    if (t->kind == TermKind::Cpx) { out = { t->number, t->imag }; return true; }
    return false;
}

bool realValue(const TermPtr& t, Real& out) {
    if (!isNum(t)) return false;
    out = t->hasRatio ? exactReal(t->ratio) : Real(t->number);
    return true;
}

bool isFraction(const TermPtr& t) {
    return isNum(t) && t->hasRatio && t->ratio.den != 1;
}

bool isWideInteger(const TermPtr& t) {
    return isNum(t) && t->hasRatio && t->ratio.den == 1;
}

bool isImaginaryUnit(const TermPtr& t) {
    return isCpx(t) && t->number == 0.0 && t->imag == 1.0;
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
        // Admissible exactly where a real constant is; see the Sort declaration.
        Sort onCpx(const TermPtr&)     const { return Sort::Number; }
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
    if (t->kind == TermKind::Cpx)
        return !std::isfinite(t->number) || !std::isfinite(t->imag);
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
        // A fraction keys by its rounded value AND its ratio (BUCHAR/3-15). The
        // ratio keeps the exact `1/3` apart from the inexact `0.3333333333333333`,
        // which is a different number; the rounded prefix, followed by the lowest
        // printable character, keeps its order against every OTHER value exactly
        // where the double alone put it, so fractions reorder no sum.
        std::string onNum(const TermPtr& t)  const {
            std::string key = "N" + numText(t->number);
            if (t->hasRatio)
                key += "!" + std::to_string(t->ratio.num) + "/" +
                       std::to_string(t->ratio.den);
            return key;
        }
        // Its own prefix and both components, for the reason Str has one: a Cpx
        // and a Num that happened to share a real part must never key alike, or
        // simplifyAdd would collect `3` and `3 + 4I` as one summand.
        std::string onCpx(const TermPtr& t)  const {
            return "X" + numText(t->number) + "," + numText(t->imag);
        }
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
        std::string onNum(const TermPtr& t) const {
            if (!isFraction(t)) return intOrNumText(t);
            return "(" + std::to_string(t->ratio.num) + "/" +
                   std::to_string(t->ratio.den) + ")";
        }
        // Through the shared surface form, so the diagnostic renderer and @text
        // agree about what a complex constant looks like. This one still fully
        // parenthesises, because the surface term is rendered by toText's own
        // rules once it is built.
        std::string onCpx(const TermPtr& t) const {
            return toText(complexSurfaceForm(t));
        }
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
            // Negated exactly (BUCHAR/3-16): `x^(-1/2)` is `1 / x^(1/2)`.
            Real e;
            realValue(f->args[1], e);
            e = negReal(e);
            denominator.push_back(e.value == 1.0 ? f->args[0]
                                                 : makePow(f->args[0], makeReal(e)));
        } else {
            numerator.push_back(f);
        }
    }
}

// See the header for why this is one function rather than four spellings.
//
// It emits `Sym "I"` and not a Cpx, which is the point: the result is an
// ORDINARY term, so every renderer's existing negative-summand, leading-minus
// and precedence machinery applies to it unchanged, and none of them needs a
// complex arm beyond delegating here. That is also why `Cpx(0, -1)` comes back
// as `Mul{Num -1, Sym I}` rather than as anything special — the renderer already
// knows to print that as `-I`.
TermPtr complexSurfaceForm(const TermPtr& t) {
    if (!isCpx(t)) return t;
    const double re = t->number;
    const double im = t->imag;
    const TermPtr unit = makeSym("I");
    // Never `1 * I`; a coefficient of one is not written anywhere else in this
    // algebra either.
    const TermPtr imaginary = (im == 1.0) ? unit : makeMul({ makeNum(im), unit });
    if (re == 0.0) return imaginary;
    return makeAdd({ makeNum(re), imaginary });
}

bool negativeSummand(const TermPtr& t, TermPtr& positive) {
    Real value;
    if (realValue(t, value) && value.value < 0.0) {
        positive = makeReal(negReal(value));   // a fraction stays one (3-15)
        return true;
    }
    // Asked of the surface shape, so `0 - 2I` renders as `- 2 * I` for the same
    // reason `0 - 2x` does. A Cpx with BOTH parts present is a sum and has no
    // single sign, so the surface form is an Add and this correctly declines.
    if (isCpx(t)) {
        const TermPtr surface = complexSurfaceForm(t);
        return surface->kind != TermKind::Cpx && negativeSummand(surface, positive);
    }
    if (t->kind != TermKind::Mul || t->args.empty()) return false;

    const TermPtr& lead = t->args.front();
    TermPtr negated;
    Real leadValue;
    if (realValue(lead, leadValue) && leadValue.value < 0.0) {
        negated = makeReal(negReal(leadValue));
    } else if (isCpx(lead) && lead->number == 0.0 && lead->imag < 0.0) {
        // A PURELY imaginary coefficient with a negative part, and only that.
        // `-I * w` is a negated summand and renders as `- I * w`; `(3 - 4*I) * w`
        // is not, because its surface form is a sum and there is no single sign
        // to lift out of it. Getting this wrong would not be a wrong value — it
        // would be `+ -I * w` in every rendered conjugate, which is the shape
        // this predicate exists to prevent.
        negated = makeCpx(0.0, -lead->imag);
    } else {
        return false;
    }

    std::vector<TermPtr> rest(t->args.begin() + 1, t->args.end());
    if (!isNumValue(negated, 1.0)) rest.insert(rest.begin(), negated);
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

// splitQuotient, with an exact fraction coefficient partitioned as one
// (BUCHAR/3-15): `p/q * rest` splits into `p * rest` over `q`, and a lone
// fraction into `p` over `q`. The denominator's integer goes first under the
// bar, so `-1/3 * h^-1` reads `-1 / (3 * h)`.
//
// The renderers and @numerator/@denominator use it; the AST bridge and
// @together do not. The bridge keeps a fraction coefficient a factor, so it
// materialises as the one constant `p. / q.` folds to, and moving `q` under the
// bar there would turn a multiplication by that constant into a run-time
// division. @together keeps it a coefficient for the same reason and because a
// numeric common denominator is a different operation from a symbolic one.

// Does this product lead, at any depth of its leading factor, with a fraction?
bool leadsWithFraction(const TermPtr& t) {
    if (t->kind != TermKind::Mul || t->args.empty()) return false;
    return isFraction(t->args.front()) || leadsWithFraction(t->args.front());
}

// Append `f` to `numerator`, opening it first when it is a product that leads
// with a fraction; its own denominator joins `denominator`. Recursive, because a
// built term nests one product per step that built it.
void openFractionProduct(const TermPtr& f, std::vector<TermPtr>& numerator,
                         std::vector<TermPtr>& denominator) {
    if (!leadsWithFraction(f)) {
        numerator.push_back(f);
        return;
    }
    std::vector<TermPtr> inner;
    splitQuotient(f, inner, denominator);
    for (const auto& g : inner) openFractionProduct(g, numerator, denominator);
}

void splitExactQuotient(const TermPtr& t, std::vector<TermPtr>& numerator,
                        std::vector<TermPtr>& denominator) {
    splitQuotient(t, numerator, denominator);

    // A nested product led by a fraction is opened into this one first. A term
    // an operator built rather than simplified can hold `(1/2 * k) * x^2`, and
    // splitting only the inner product would put its bar mid-way — `k / 2 *
    // x^2` — which is the right value read left to right and the wrong thing
    // to make a reader do. Only a product that carries a fraction is opened, so
    // every split without one is exactly what splitQuotient gives.
    std::vector<TermPtr> opened;
    for (const auto& f : numerator) openFractionProduct(f, opened, denominator);
    numerator = std::move(opened);

    for (auto it = numerator.begin(); it != numerator.end(); ++it) {
        if (!isFraction(*it)) continue;
        const Rational q = (*it)->ratio;
        denominator.insert(denominator.begin(), makeNum(static_cast<double>(q.den)));
        if (q.num == 1 && numerator.size() > 1) numerator.erase(it);
        else *it = makeNum(static_cast<double>(q.num));
        // One product under the bar. The renderers group a denominator by the
        // precedence of each factor, and a lone `Pow(b*c, -1)` has always
        // arrived as ONE product factor; `3` beside `h` would otherwise render
        // `1 / 3 * h`, which is `h/3`.
        if (denominator.size() > 1) denominator = { makeMul(std::move(denominator)) };
        return;
    }
}

// Decompose a denominator factor into base and positive exponent. Every factor
// splitQuotient produces is either a bare base or `base^e` with e a positive
// number — it only moves a factor whose exponent is numeric and negative — so
// the exponent here is always known. It is exact when the power's was
// (BUCHAR/3-16).
std::pair<std::string, Real> denominatorFactor(const TermPtr& f, TermPtr& base) {
    auto [b, exponent] = splitPower(f);
    base = b;
    Real e(1.0);
    if (isNum(exponent)) realValue(exponent, e);
    return { canonicalKey(b), e };
}

// Rebuild `base^e`, dropping the exponent when it is 1 so the term reads the
// way the rest of the engine writes it.
TermPtr poweredFactor(const TermPtr& base, const Real& e) {
    return (e.value == 1.0) ? base : makePow(base, makeReal(e));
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
    std::map<std::string, Real>    lcm;

    std::vector<std::vector<TermPtr>>      numerators;
    std::vector<std::map<std::string, Real>> exponents;
    bool anyDenominator = false;

    for (const auto& s : summands) {
        std::vector<TermPtr> numerator;
        std::vector<TermPtr> denominator;
        splitQuotient(s, numerator, denominator);

        std::map<std::string, Real> mine;
        for (const auto& f : denominator) {
            TermPtr base;
            const auto [key, e] = denominatorFactor(f, base);
            mine[key] = addReal(mine[key], e);
            bases.emplace(key, base);
        }
        // Fold into the LCM only after this summand's own factors are totalled,
        // so a repeated base contributes its sum here and its maximum there.
        for (const auto& [key, e] : mine) {
            const auto it = lcm.find(key);
            if (it == lcm.end())               lcm.emplace(key, e);
            else if (it->second.value < e.value) it->second = e;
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
            const Real missing = addReal(
                e, negReal((it == exponents[i].end()) ? Real(0.0) : it->second));
            if (missing.value == 0.0) continue;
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
        // An atom with nothing under a bar, exactly like Num: a complex constant
        // is one value, not a quotient, so @together's law holds by identity.
        TermPtr onCpx(const TermPtr& t) const { return t; }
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
    splitExactQuotient(simplify(t), numerator, denominator);
    return quotientSide(std::move(numerator));
}

TermPtr denominatorOf(const TermPtr& t) {
    if (isUndefined(t)) return t;
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitExactQuotient(simplify(t), numerator, denominator);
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
// A fraction whose numerator is -1 counts: `-1/3 * x` reads `-x / 3`.
bool leadingNegativeOne(const TermPtr& t) {
    if (t->kind != TermKind::Mul || t->args.size() <= 1) return false;
    const TermPtr& lead = t->args.front();
    if (isFraction(lead)) return lead->ratio.num == -1;
    return lead->kind == TermKind::Num && lead->number == -1.0;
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
    splitExactQuotient(t, numerator, denominator);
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
    splitExactQuotient(t, numerator, denominator);
    return !denominator.empty();
}

int precedenceOf(const TermPtr& t) {
    if (!t) return kPrecAtom;
    struct V {
        // A negative literal is a prefix minus as far as `2 * -3` is
        // concerned, so it must parenthesise like one.
        int onNum(const TermPtr& t) const {
            if (t->number < 0.0) return kPrecUnary;
            // A fraction renders as the quotient it is (BUCHAR/3-15).
            return isFraction(t) ? kPrecMul : kPrecAtom;
        }
        // The precedence of what it RENDERS as, which for a complex constant
        // is whatever its surface form renders as: `I` is an atom, `-I` binds
        // like a unary minus, and `3 + 4 * I` binds like the sum it is.
        int onCpx(const TermPtr& t) const {
            return precedenceOf(complexSurfaceForm(t));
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
        std::string onNum(const TermPtr& t) const {
            if (isFraction(t)) return renderProduct(t, false);
            return intOrNumText(t);
        }
        std::string onCpx(const TermPtr& t) const {
            return renderBare(complexSurfaceForm(t));
        }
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

std::string latexNumber(const TermPtr& t) {
    const std::string text = intOrNumText(t);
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
    splitExactQuotient(t, numerator, denominator);

    const std::string top = latexFactors(numerator);
    if (denominator.empty()) return top;
    return "\\frac{" + top + "}{" + latexFactors(denominator) + "}";
}

bool latexRendersAsQuotient(const TermPtr& t) {
    std::vector<TermPtr> numerator;
    std::vector<TermPtr> denominator;
    splitExactQuotient(t, numerator, denominator);
    return !denominator.empty();
}

int latexPrecedenceOf(const TermPtr& t) {
    if (!t) return kLatexPrecAtom;
    TermPtr positive;
    if (negativeSummand(t, positive)) return kLatexPrecUnary;

    struct V {
        int onNum(const TermPtr&)     const { return kLatexPrecAtom; }
        int onCpx(const TermPtr& t)   const {
            return latexPrecedenceOf(complexSurfaceForm(t));
        }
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
        std::string onNum(const TermPtr& t) const {
            if (isFraction(t)) return latexProduct(t);   // `\frac{1}{3}` (3-15)
            return latexNumber(t);
        }
        // `I` is set as an ordinary mathematical identifier rather than as
        // \mathrm{i}: the term carries the spelling BUCHAR uses, and @latex
        // renders the expression as written rather than translating its names.
        std::string onCpx(const TermPtr& t) const {
            return renderLatexBare(complexSurfaceForm(t));
        }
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
        TermPtr onCpx(const TermPtr& t) const { return t; }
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
// The complex-domain rules for a builtin Call whose arguments did not all fold
// to constants. Returns nullptr when no rule applies, so the caller keeps the
// call it had. Defined after simplify(), which it uses.
TermPtr complexCallRules(const std::string& fn, const std::vector<TermPtr>& args);
enum class Fold { NotBuiltin, OutsideDomain, Value };
Fold foldBuiltinCall(const std::string& fn, const std::vector<TermPtr>& args,
                     std::complex<double>& out);
std::complex<double> numericPow(const std::complex<double>& base,
                                const std::complex<double>& exponent,
                                bool& representable);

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

// The complex counterpart, and the one every complex fold goes through. A
// non-finite component is not a value this algebra represents, exactly as for a
// real (BUCHAR/3-2T).
TermPtr foldFinite(const std::complex<double>& z) {
    return cpxFinite(z) ? makeCpx(z) : nullptr;
}

bool evaluateNumeric(const TermPtr& t, std::complex<double>& out) {
    if (!t) return false;
    struct V {
        std::complex<double>& out;

        bool onNum(const TermPtr& t) const { out = { t->number, 0.0 }; return true; }
        bool onCpx(const TermPtr& t) const {
            out = { t->number, t->imag };
            return true;
        }
        bool onSym(const TermPtr&) const { return false; }
        bool onUndefined(const TermPtr&) const { return false; }
        bool onListing(const TermPtr&) const { return false; }

        bool onAdd(const TermPtr& t) const {
            out = { 0.0, 0.0 };
            for (const auto& a : t->args) {
                std::complex<double> v;
                if (!evaluateNumeric(a, v)) return false;
                out += v;
            }
            return true;
        }

        bool onMul(const TermPtr& t) const {
            out = { 1.0, 0.0 };
            for (const auto& a : t->args) {
                std::complex<double> v;
                if (!evaluateNumeric(a, v)) return false;
                out *= v;
            }
            return true;
        }

        bool onPow(const TermPtr& t) const {
            std::complex<double> base;
            std::complex<double> exponent;
            if (!evaluateNumeric(t->args[0], base)
                || !evaluateNumeric(t->args[1], exponent))
                return false;
            bool representable = false;
            out = numericPow(base, exponent, representable);
            // A complex base raised to a non-integer power is a branch-cut
            // contract this phase inherits rather than overtakes (DG-1-3-A left
            // `z ^ n` integer-only), so it has no numeric value here.
            return representable;
        }

        bool onCall(const TermPtr& t) const {
            std::vector<TermPtr> args;
            args.reserve(t->args.size());
            for (const auto& a : t->args) {
                std::complex<double> v;
                if (!evaluateNumeric(a, v)) return false;
                args.push_back(makeCpx(v));
            }
            const Fold folded = foldBuiltinCall(t->name, args, out);
            if (folded == Fold::OutsideDomain) {
                out = { HUGE_VAL, 0.0 };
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
    std::complex<double> value;
    return evaluateNumeric(t, value) && !cpxFinite(value);
}

bool zeroTimesNonFinite(const std::vector<TermPtr>& factors) {
    std::complex<double> numericProduct(1.0, 0.0);
    for (const auto& factor : factors) {
        if (isNumValue(factor, 0.0)) continue;
        std::complex<double> value;
        if (!evaluateNumeric(factor, value)) continue;
        numericProduct *= value;
        if (!cpxFinite(numericProduct)) return true;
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
    // Complex since BUCHAR/3-11. `I + I` collects to `2 * I` and `1 + I` folds
    // to a single Cpx constant through the same path a pair of reals takes; the
    // coefficient's domain is the only thing that changed.
    // Exact since BUCHAR/3-15: two exact coefficients add as rationals, so
    // `x/3 + x/6` collects to `x/2` with no rounding on the way.
    Coefficient constant{ Real(0.0), 0.0 };
    std::vector<std::string> order;                 // first-seen order, then sorted
    std::map<std::string, std::pair<Coefficient, TermPtr>> groups;
    for (const auto& a : flat) {
        auto [coeff, rest] = splitCoefficient(a);
        if (!cpxFinite(coeff.value())) return makeUndefined();
        if (!rest) {
            const Coefficient sum = addCoefficients(constant, coeff);
            if (!cpxFinite(sum.value())) return makeUndefined();
            constant = sum;
            continue;
        }
        const std::string key = canonicalKey(rest);
        auto it = groups.find(key);
        if (it == groups.end()) {
            groups.emplace(key, std::make_pair(coeff, rest));
            order.push_back(key);
            continue;
        }
        const Coefficient sum = addCoefficients(it->second.first, coeff);
        if (!cpxFinite(sum.value())) return makeUndefined();
        it->second.first = sum;
    }

    std::vector<TermPtr> out;
    for (const auto& key : order) {
        const auto& [coeff, rest] = groups.at(key);
        if (coeff.isZero()) {
            if (provablyNonFinite(rest)) return makeUndefined();
            continue;                               // x - x vanishes
        }
        if (coeff.isOne()) out.push_back(rest);
        else out.push_back(simplifyMul({ makeCoefficient(coeff), rest }));
    }
    sortCanonically(out);
    // makeCoefficient normalises a real result back to a Num, so a purely real
    // sum is byte-identical to what it was before BUCHAR/3-11.
    if (!constant.isZero())
        out.push_back(makeCoefficient(constant));   // constant reads last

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

    Coefficient coeff;
    std::vector<std::string> order;
    std::map<std::string, std::pair<TermPtr, std::vector<TermPtr>>> powers;
    for (const auto& a : flat) {
        Coefficient factor;
        if (numericCoefficient(a, factor)) {
            // Where `I * I` becomes -1, with no arithmetic special case and no
            // rounding: complex multiplication of two exact Gaussian integers is
            // exact, and makeCoefficient then hands back the Num -1. Where
            // `2 * 3^-1` becomes the exact 2/3 (BUCHAR/3-15).
            const Coefficient next = mulCoefficients(coeff, factor);
            if (!cpxFinite(next.value())) return makeUndefined();
            coeff = next;
            // Zero annihilates a product — but only a product of NUMBERS.
            // `0 * (1/0)` is not zero, and returning zero for it is how the
            // evidence that anything was indeterminate used to disappear
            // (3-2T). The scan runs only on this branch, which is terminal and
            // rare, so the ordinary path costs exactly what it did before.
            if (coeff.isZero()) {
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

    if (out.empty()) return makeCoefficient(coeff);
    const bool unitCoefficient = coeff.isOne();
    if (unitCoefficient && out.size() == 1) return out.front();
    if (!unitCoefficient)
        out.insert(out.begin(), makeCoefficient(coeff));   // coefficient reads first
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
// simplifyPow already folds Num^Num through pow, so `2.^0.5` folds today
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
                     std::complex<double>& out) {
    std::vector<std::complex<double>> z;
    z.reserve(args.size());
    for (const auto& a : args) {
        std::complex<double> v;
        if (!numericValue(a, v)) return Fold::NotBuiltin;
        z.push_back(v);
    }

    // THE DOMAIN FOLLOWS THE OPERAND (BUCHAR/3-11, inherited from DG-1-3-A).
    // Nothing is promoted to make a function total. Measured against the
    // runtime: `sqrt(x)` for `x: float = -1.` is `-nan(ind)`, while
    // `sqrt(complex(-1., 0.))` is `0+1i`. So the real arm below stays exactly
    // what it was — `sqrt(0. - 1.)` still proves Undefined — and only an operand
    // that is ALREADY complex takes a principal branch. The symbolic folder and
    // the runtime must use the same branches, or the two disagree about one
    // expression.
    bool anyComplex = false;
    for (const auto& a : args) if (isCpx(a)) anyComplex = true;

    const std::complex<double> x = z.empty() ? std::complex<double>(0.0, 0.0) : z.front();

    // ── Domain-neutral: the component and magnitude family ──────────────────
    // These answer for a real operand too, and their real answers are the ones
    // the runtime gives: real(3) is 3, imag(3) is 0, conj(3) is 3.
    if (args.size() == 1) {
        if (fn == "real") { out = { x.real(), 0.0 }; return Fold::Value; }
        if (fn == "imag") { out = { x.imag(), 0.0 }; return Fold::Value; }
        if (fn == "conj") { out = std::conj(x);      return Fold::Value; }
        // abs2 is the SQUARED magnitude and norm(z) equals abs(z) (DG-1-3-A).
        // Written out rather than via std::norm so the two names cannot drift
        // apart from the runtime's meaning of them.
        if (fn == "abs2")
            { out = { x.real() * x.real() + x.imag() * x.imag(), 0.0 }; return Fold::Value; }
        if (fn == "norm" || (fn == "abs" && anyComplex))
            { out = { cpxAbs(x), 0.0 }; return Fold::Value; }
        // `arg` follows atan2 (DG-1-3-B), which is what the runtime does.
        if (fn == "arg") { out = { cpxArg(x), 0.0 }; return Fold::Value; }
    }
    if (args.size() == 2 && fn == "complex") {
        // The constructor, and the only folding site that can BUILD a complex
        // constant from two reals. Both halves must be real: `complex(I, 0.)` is
        // not a value this language has.
        if (isCpx(args[0]) || isCpx(args[1])) return Fold::NotBuiltin;
        // A ZERO IMAGINARY PART DOES NOT FOLD. makeCpx would normalise it to a
        // Num, and a Num is a REAL — while at runtime `complex(-1., 0.)` is
        // complex-typed and `sqrt` of it takes the principal branch. The call
        // stands rather than folding into a value the branch rules would then
        // read in the wrong domain. termFromAst declines the same shape for the
        // same reason; both sites are stated because either alone would leave a
        // path in.
        if (z[1].real() == 0.0) return Fold::NotBuiltin;
        out = { z[0].real(), z[1].real() };
        return Fold::Value;
    }

    // ── The complex arm: principal branches, per the inherited constraints ──
    if (anyComplex) {
        std::complex<double> v;
        if (args.size() == 1) {
            if      (fn == "sin")  v = cpxSin(x);
            else if (fn == "cos")  v = cpxCos(x);
            else if (fn == "tan")  v = cpxTan(x);
            else if (fn == "exp")  v = cpxExp(x);
            // Principal logarithm and principal square root (DG-1-3-A/B).
            else if (fn == "ln")   v = cpxLog(x);
            else if (fn == "sqrt") v = cpxSqrt(x);
            else if (fn == "sinh") v = cpxSinh(x);
            else if (fn == "cosh") v = cpxCosh(x);
            else if (fn == "tanh") v = cpxTanh(x);
            else return Fold::NotBuiltin;
        } else {
            // No complex min/max: the complex numbers are not ordered, and
            // inventing an order here would be a silent wrong answer rather than
            // a missing feature. Likewise round/floor/ceil/trunc, which are
            // statements about a real line.
            return Fold::NotBuiltin;
        }
        if (!cpxFinite(v)) return Fold::OutsideDomain;
        out = v;
        return Fold::Value;
    }

    // ── The real arm: unchanged from before BUCHAR/3-11 ─────────────────────
    const double r = x.real();
    double v = 0.0;

    // The transcendental ones are the runtime's own (BUCLE/RUNTIME-15-LIBM), so
    // a folded constant is the value the program would have computed; the
    // exact operations below them stay std::.
    if (args.size() == 1) {
        if      (fn == "sin")   v = libm::sin(r);
        else if (fn == "cos")   v = libm::cos(r);
        else if (fn == "tan")   v = libm::tan(r);
        // asin and acos are the only builtins here with a BOUNDED domain, and
        // they need no guard for it: outside [-1, 1] asin returns NaN, which is
        // not finite, and the Fold::OutsideDomain arm below already declines to
        // fold anything that is not. The power the argument came from stands
        // instead, which is 3-2T's discipline unchanged.
        else if (fn == "asin")  v = libm::asin(r);
        else if (fn == "acos")  v = libm::acos(r);
        else if (fn == "atan")  v = libm::atan(r);
        else if (fn == "exp")   v = libm::exp(r);
        else if (fn == "ln")    v = libm::log(r);
        else if (fn == "log2")  v = libm::log2(r);
        else if (fn == "log10") v = libm::log10(r);
        else if (fn == "expm1") v = libm::expm1(r);
        else if (fn == "log1p") v = libm::log1p(r);
        else if (fn == "sqrt")  v = std::sqrt(r);
        else if (fn == "abs")   v = std::fabs(r);
        else if (fn == "round") v = std::round(r);
        else if (fn == "floor") v = std::floor(r);
        else if (fn == "ceil")  v = std::ceil(r);
        else if (fn == "trunc") v = std::trunc(r);
        else return Fold::NotBuiltin;
    } else if (args.size() == 2 && (fn == "min" || fn == "max")) {
        const double y = z[1].real();
        v = (fn == "min") ? std::fmin(r, y) : std::fmax(r, y);
    } else if (args.size() == 2 && fn == "atan2") {
        // BUCHAR/9-1. Folded through atan2 rather than through atan of the
        // quotient, for the reason the builtin exists: the quotient has already
        // lost the two signs that choose the quadrant, so the composed spelling
        // would fold half the plane to the wrong answer rather than to none.
        v = libm::atan2(r, z[1].real());
    } else {
        return Fold::NotBuiltin;
    }

    if (!std::isfinite(v)) return Fold::OutsideDomain;
    out = { v, 0.0 };
    return Fold::Value;
}

// A numeric power, with the integer case computed exactly (BUCHAR/3-11).
//
// `representable` is what keeps this phase inside DG-1-3-A's boundary: a complex
// base is raised only to a REAL INTEGER exponent, because anything else is a
// branch-cut contract rather than an arithmetic one, and the first campaign left
// `z ^ n` integer-only for exactly that reason. A complex EXPONENT is refused
// outright. Two purely real operands take the runtime's pow
// (BUCLE/RUNTIME-15-LIBM), so a real fold is the value the program computes.
std::complex<double> numericPow(const std::complex<double>& base,
                                const std::complex<double>& exponent,
                                bool& representable) {
    representable = true;
    if (base.imag() == 0.0 && exponent.imag() == 0.0)
        return { libm::pow(base.real(), exponent.real()), 0.0 };
    if (exponent.imag() == 0.0 && isInteger(exponent.real())
        && std::fabs(exponent.real()) <= 1024.0)
        return cpxIntPow(base, static_cast<long long>(exponent.real()));
    representable = false;
    return { 0.0, 0.0 };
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
    TermPtr exponent = simplify(rawExponent);

    if (isUndefined(base)) return base;
    if (isUndefined(exponent)) return exponent;

    // An exact fractional exponent stays exact (BUCHAR/3-16, DG-3-15-B
    // reopened). It used to be rounded here so that this path and the
    // polynomial view, whose exponents were doubles, added the same doubles.
    // The agreement is still the rule; the polynomial view now keeps exact
    // exponents too, so both paths add the same exact rationals. Rounding lost
    // the one fact the language's dimension rule depends on: `x^(1/2)` admits a
    // dimensioned `x` and `x^0.5` does not, and after a rounding simplify the
    // two were the same term, so `@d` of `x^(3/2)` came back refused for a
    // quantity.

    if (isNumValue(exponent, 0.0)) return makeNum(1.0);
    if (isNumValue(exponent, 1.0)) return base;
    if (isNumValue(base, 1.0)) return makeNum(1.0);
    if (isNumValue(base, 0.0) && isNum(exponent) && exponent->number > 0.0)
        return makeNum(0.0);
    // An exact base under an integer exponent folds exactly (BUCHAR/3-15): `3^-1`
    // is the fraction 1/3, which is where every exact quotient in this algebra
    // comes from, since `a / b` is `a * b^-1`. Anything else, including an
    // exact power that would leave the 2^53 bound, takes the fold below.
    Real exactBase;
    if (realValue(base, exactBase) && exactBase.exact && isNum(exponent) &&
        isInteger(exponent->number)) {
        const Real raised = powReal(exactBase, exponent->number);
        if (raised.exact) return makeReal(raised);
    }
    if (isNumeric(base) && isNumeric(exponent)) {
        std::complex<double> b;
        std::complex<double> e;
        numericValue(base, b);
        numericValue(exponent, e);
        bool representable = false;
        const std::complex<double> value = numericPow(b, e, representable);
        // A complex base under a non-integer exponent is not undefined — it is
        // outside what this phase decides (DG-1-3-A), so the power stands as
        // written rather than being proved a failure.
        if (!representable) return makePow(base, exponent);
        if (const TermPtr folded = foldFinite(value)) return folded;
        return makeUndefined();
    }

    // abs(z)^2 -> abs2(z) (BUCHAR/3-11). The squared magnitude has its own
    // builtin, and it is the one the runtime computes without a square root, so
    // leaving a root that is immediately squared again standing would cost a
    // real operation at every evaluation of the model. Restricted to the
    // exponent 2 exactly: `abs(z)^4` is `abs2(z)^2` only if the rewrite recurses,
    // and simplifyPow re-simplifies its result, so it does.
    if (base->kind == TermKind::Call && base->name == "abs"
        && base->args.size() == 1 && isNumValue(exponent, 2.0))
        return simplify(makeCall("abs2", { base->args[0] }));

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

// ── Remembering what simplify() has already done (BUCHAR/3-27) ──────────────
//
// WHY. simplify() re-simplifies what it has just produced: simplifyAdd hands a
// collected summand's already simplified `rest` to simplifyMul, simplifyMul
// hands a collected base to simplifyPow, and each simplifies its operands
// again. Every nesting level therefore doubled the work, and composing the
// answers of a chain of twenty symbolic blocks in `@solve` took 24 s.
//
// WHY A MEMO AND NOT A SKIP. Skipping the second pass returns the same term
// only if simplify() is idempotent, which nothing here proves. A memo changes
// no result at all: simplify() is a pure function of an immutable term, so the
// second request for one node is answered with what the first computed.
//
// WHY THE SHARING. The second pass asks about pieces of a result, not of an
// input, and a rebuilt result is a fresh node the memo has never seen. So a
// result that is field-for-field the term it came from is handed back as that
// term, by pointer, the way substituteSymbols and the rewriters already hand
// back a subtree nothing touched. The pieces the second pass asks about are then
// nodes the first pass saw as inputs. Equal structure is the same value, so the
// sharing returns nothing it would not have returned.
//
// The memo lives for one outermost simplify() call. Each entry holds its input
// alive, so a freed node's address cannot be reused by a different term while
// it is remembered.

// Bit-for-bit, not `==`: `-0.` and `0.` are different terms, and a NaN must
// equal itself to be shared.
bool sameBits(double a, double b) {
    std::uint64_t x = 0;
    std::uint64_t y = 0;
    std::memcpy(&x, &a, sizeof x);
    std::memcpy(&y, &b, sizeof y);
    return x == y;
}

// Every field of Term, so a field added to Term must be added here: a field this
// misses would let two different terms share one result.
bool sameStructure(const TermPtr& a, const TermPtr& b) {
    if (a == b) return true;
    if (!a || !b) return false;
    if (a->kind != b->kind || a->hasRatio != b->hasRatio
        || a->ratio.num != b->ratio.num || a->ratio.den != b->ratio.den
        || !sameBits(a->number, b->number) || !sameBits(a->imag, b->imag)
        || a->name != b->name || a->args.size() != b->args.size())
        return false;
    for (std::size_t i = 0; i < a->args.size(); ++i)
        if (!sameStructure(a->args[i], b->args[i])) return false;
    return true;
}

struct SimplifyMemo {
    struct Entry {
        TermPtr input;     // keeps the key's address from being reused
        TermPtr result;
    };
    std::unordered_map<const Term*, Entry> entries;
};

// Trivially constructed, so no global construction or destruction.
thread_local SimplifyMemo* activeSimplifyMemo = nullptr;

class SimplifyMemoScope {
public:
    explicit SimplifyMemoScope(SimplifyMemo& memo) { activeSimplifyMemo = &memo; }
    ~SimplifyMemoScope() { activeSimplifyMemo = nullptr; }
    SimplifyMemoScope(const SimplifyMemoScope&) = delete;
    SimplifyMemoScope& operator=(const SimplifyMemoScope&) = delete;
};

TermPtr simplifyNode(const TermPtr& t);

} // namespace

TermPtr simplify(const TermPtr& t) {
    if (!t) return nullptr;
    // A leaf costs less to simplify than to look up.
    if (t->args.empty()) return simplifyNode(t);
    if (!activeSimplifyMemo) {
        SimplifyMemo memo;
        const SimplifyMemoScope scope(memo);
        return simplify(t);
    }
    SimplifyMemo& memo = *activeSimplifyMemo;
    const auto found = memo.entries.find(t.get());
    if (found != memo.entries.end()) return found->second.result;
    TermPtr result = simplifyNode(t);
    if (sameStructure(result, t)) result = t;
    memo.entries.emplace(t.get(), SimplifyMemo::Entry{ t, result });
    return result;
}

namespace {

TermPtr simplifyNode(const TermPtr& t) {
    struct V {
        std::vector<TermPtr> mapped(const TermPtr& t) const {
            std::vector<TermPtr> out;
            out.reserve(t->args.size());
            for (const auto& a : t->args) out.push_back(simplify(a));
            return out;
        }
        TermPtr onNum(const TermPtr& t) const { return t; }
        TermPtr onCpx(const TermPtr& t) const { return t; }
        // `I` folds where `pi` and `e` do not, and this is where. The
        // justification is in the TermKind::Cpx declaration: `I^2` is exactly -1
        // and costs nothing, while `sin(pi)` folded would be 1.2e-16 and would
        // cost every exact test downstream. `I` is a reserved builtin constant
        // that cannot be redeclared, so this Sym can only ever be that one.
        //
        // Folding here rather than only at termFromAst makes the round trip
        // idempotent: complexSurfaceForm emits `Sym I` so that the renderers
        // inherit their existing rules, and re-simplifying that surface form has
        // to give the constant back.
        TermPtr onSym(const TermPtr& t) const {
            return (t->name == "I") ? makeImaginaryUnit() : t;
        }
        TermPtr onUndefined(const TermPtr& t) const { return t; }
        TermPtr onAdd(const TermPtr& t) const { return simplifyAdd(t->args); }
        TermPtr onMul(const TermPtr& t) const { return simplifyMul(t->args); }
        TermPtr onPow(const TermPtr& t) const {
            return simplifyPow(t->args[0], t->args[1]);
        }
        TermPtr onCall(const TermPtr& t) const {
            std::vector<TermPtr> args = mapped(t);
            std::complex<double> folded;
            const Fold outcome = foldBuiltinCall(t->name, args, folded);
            if (outcome == Fold::Value)
                return makeCpx(folded);
            if (outcome == Fold::OutsideDomain)
                return makeUndefined();
            if (args.size() == 1 && args.front() &&
                args.front()->kind == TermKind::Call &&
                args.front()->args.size() == 1 &&
                inverseComposition(t->name, args.front()->name)) {
                return args.front()->args.front();
            }
            if (const TermPtr rule = complexCallRules(t->name, args)) return rule;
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

} // namespace

// ── The complex domain (BUCHAR/3-11) ─────────────────────────────────────────

namespace {

// Functions that are REAL ON THE REAL AXIS, so Schwarz reflection carries a
// conjugate through them: conj(f(z)) = f(conj z). The list is closed on purpose
// and every member of it is provable; `ln`, `sqrt`, `arg`, `asin`, `acos` and
// `atan` are absent because each has a branch cut, and the identity is FALSE
// across one. A wrong entry here is silent — it produces a plausible expression
// that is simply not equal to the one it replaced — which is why the exclusions
// are named rather than merely omitted.
bool reflectsUnderConjugation(const std::string& fn) {
    return fn == "exp" || fn == "sin"  || fn == "cos"  || fn == "tan"
        || fn == "sinh" || fn == "cosh" || fn == "tanh"
        || fn == "expm1";
}

// Functions whose VALUE is real for every argument. Conjugating one is the
// identity, and it stops there rather than descending into the argument.
bool realValuedBuiltin(const std::string& fn) {
    return fn == "real" || fn == "imag" || fn == "abs"
        || fn == "abs2" || fn == "norm" || fn == "arg";
}

} // namespace

bool containsConjugate(const TermPtr& t) {
    if (!t) return false;
    if (t->kind == TermKind::Call && t->name == "conj") return true;
    for (const auto& a : t->args)
        if (containsConjugate(a)) return true;
    return false;
}

TermPtr conjugateOf(const TermPtr& t) {
    if (!t) return t;
    struct V {
        std::vector<TermPtr> mapped(const TermPtr& t) const {
            std::vector<TermPtr> out;
            out.reserve(t->args.size());
            for (const auto& a : t->args) out.push_back(conjugateOf(a));
            return out;
        }
        // The one term that stands for "this did not move".
        TermPtr declined(const TermPtr& t) const { return makeCall("conj", { t }); }

        TermPtr onNum(const TermPtr& t) const { return t; }
        TermPtr onCpx(const TermPtr& t) const { return makeCpx(t->number, -t->imag); }
        // A free symbol is complex (DG-3-11-B), so its conjugate is a different
        // value and the call stands. Under a "free symbols are real" rule this
        // arm would return `t` — which is exactly the silent guess that rule was
        // rejected for.
        TermPtr onSym(const TermPtr& t) const { return declined(t); }
        TermPtr onUndefined(const TermPtr& t) const { return t; }

        // The automorphism: conj distributes over the ring operations.
        TermPtr onAdd(const TermPtr& t) const { return makeAdd(mapped(t)); }
        TermPtr onMul(const TermPtr& t) const { return makeMul(mapped(t)); }
        TermPtr onPow(const TermPtr& t) const {
            // Integer exponents only. `conj(z^0.5)` is a statement about which
            // square root was taken, which is a branch-cut question and not a
            // ring one — the same boundary DG-1-3-A drew for `z ^ n`.
            if (!isNum(t->args[1]) || !isInteger(t->args[1]->number))
                return declined(t);
            return makePow(conjugateOf(t->args[0]), t->args[1]);
        }

        TermPtr onCall(const TermPtr& t) const {
            if (t->name == "conj" && t->args.size() == 1)
                return t->args[0];                       // involution
            if (realValuedBuiltin(t->name)) return t;
            if (t->args.size() == 1 && reflectsUnderConjugation(t->name))
                return makeCall(t->name, { conjugateOf(t->args[0]) });
            return declined(t);
        }

        // Not algebraic operands, so there is nothing to conjugate; the call
        // stands and the ordinary sort rules reject it wherever it is used.
        TermPtr onListing(const TermPtr& t) const { return declined(t); }
        TermPtr onStr(const TermPtr& t) const { return declined(t); }
    };
    return visitTerm(t, V{});
}

namespace {

// A component rule fires only when conjugation actually moved. See
// containsConjugate in the header for why: `(x + conj(x)) / 2` is strictly worse
// than the `real(x)` it would replace.
bool conjugateResolves(const TermPtr& u, TermPtr& conjugated) {
    conjugated = conjugateOf(u);
    return !containsConjugate(conjugated);
}

TermPtr complexCallRules(const std::string& fn, const std::vector<TermPtr>& args) {
    if (args.size() != 1) return nullptr;
    const TermPtr u = args.front();
    if (!u || !isAlgebraic(u)) return nullptr;

    // conj(conj z) = z, and distribution wherever the automorphism licenses it.
    // Asked as "did anything move" rather than "is this a conj of a conj", so
    // conj(x + I) becomes conj(x) - I in one step instead of standing whole.
    if (fn == "conj") {
        const TermPtr c = conjugateOf(u);
        const TermPtr unmoved = makeCall("conj", { u });
        if (canonicalKey(c) == canonicalKey(unmoved)) return nullptr;
        return simplify(c);
    }

    TermPtr c;

    // re = (z + conj z) / 2 and im = (z - conj z) / (2 * I), taken literally.
    // Defining both from conjugation rather than implementing each separately is
    // what makes a fix to the automorphism a fix in all of them.
    if (fn == "real") {
        if (!conjugateResolves(u, c)) return nullptr;
        return simplify(makeDiv(makeAdd({ u, c }), makeNum(2.0)));
    }
    if (fn == "imag") {
        if (!conjugateResolves(u, c)) return nullptr;
        return simplify(makeDiv(makeSub(u, c),
                                makeMul({ makeNum(2.0), makeImaginaryUnit() })));
    }

    // abs2(z) = z * conj(z) EXACTLY — not |z|^2 computed through a square root.
    // This is the identity the magnitude rules are built on, and it is why
    // `abs(z)^2 -> abs2(z)` in simplifyPow is a reduction rather than a
    // re-spelling.
    if (fn == "abs2") {
        if (!conjugateResolves(u, c)) return nullptr;
        return simplify(makeMul({ u, c }));
    }

    // norm(z) EQUALS abs(z) (DG-1-3-A). One spelling in a canonicalising
    // algebra, and deliberately not a second meaning for `norm`.
    if (fn == "norm") return simplify(makeCall("abs", { u }));

    // sqrt(abs2 z) -> abs(z). The useful direction of `abs(z) = sqrt(abs2 z)`:
    // it removes a root, where the other direction would add one.
    if (fn == "sqrt" && u->kind == TermKind::Call && u->name == "abs2"
        && u->args.size() == 1)
        return simplify(makeCall("abs", { u->args[0] }));

    // DELIBERATELY ABSENT: arg(z * w) -> arg z + arg w. It holds only modulo
    // 2*pi, so the rewrite is wrong on exactly the arguments where it would
    // matter, and wrong silently — the result is a well-formed expression off by
    // a full turn. `@polar` below has the same restraint for the same reason.
    return nullptr;
}

} // namespace

// ── Differentiation ──────────────────────────────────────────────────────────

namespace {

// The non-holomorphic family (BUCHAR/3-11). Each is a function of `z` and
// `conj z` rather than of `z` alone, so the Cauchy-Riemann equations fail
// everywhere and there is no derivative to find. Named so the refusal below can
// say WHY rather than only THAT, which is the difference between a missing
// feature and a mathematical fact.
bool nonHolomorphicBuiltin(const std::string& fn) {
    return fn == "conj" || fn == "real" || fn == "imag"
        || fn == "abs"  || fn == "abs2" || fn == "arg" || fn == "norm";
}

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
        // A constant, exactly as a real one is. This is why `@d[x](I * x * x)`
        // is `2 * I * x` both before and after BUCHAR/3-11: differentiating in a
        // real variable treats the imaginary unit as the constant it is, and the
        // representation gate could only have broken that by making `I`
        // something other than a constant.
        TermPtr onCpx(const TermPtr&) const { return makeNum(0.0); }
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
            // Exact arithmetic on an exact exponent (BUCHAR/3-16): `x^(3/2)`
            // differentiates to `3/2 * x^(1/2)`, and `x^0.5` to `0.5 * x^-0.5`.
            Real e;
            realValue(exponent, e);
            return makeMul({ makeReal(e),
                             makePow(base, makeReal(addReal(e, Real(-1.0)))),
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
                // The refusal stays a refusal (BUCHAR/3-11). `conj`, `real`,
                // `imag`, `abs` and `arg` are not holomorphic — they are not
                // complex-differentiable anywhere, not merely unimplemented — so
                // no rule this phase could add would turn one into an answer.
                // The message says which of the two it is, because the repairs
                // differ: one of them has none.
                error = nonHolomorphicBuiltin(t->name)
                    ? "'" + t->name + "' has no symbolic derivative: it is not a "
                      "holomorphic function of a complex variable, so it has no "
                      "derivative to take rather than one this engine is missing"
                    : "'" + t->name + "' has no symbolic derivative";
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
            std::complex<double> v;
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
std::pair<TermPtr, Real> denominatorPower(const TermPtr& f) {
    if (f->kind == TermKind::Pow && isNum(f->args[1])) {
        Real e;
        realValue(f->args[1], e);
        return { f->args[0], e };
    }
    return { f, Real(1.0) };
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
    std::vector<std::map<std::string, std::pair<TermPtr, Real>>> denominators;
    std::map<std::string, std::pair<TermPtr, Real>> common;

    for (const auto& summand : t->args) {
        std::vector<TermPtr> n;
        std::vector<TermPtr> d;
        splitQuotient(summand, n, d);
        numerators.push_back(productOf(n));

        std::map<std::string, std::pair<TermPtr, Real>> powers;
        for (const auto& f : d) {
            const auto [base, exponent] = denominatorPower(f);
            const std::string key = canonicalKey(base);
            auto it = powers.find(key);
            if (it == powers.end()) powers.emplace(key, std::make_pair(base, exponent));
            else it->second.second = addReal(it->second.second, exponent);

            auto c = common.find(key);
            if (c == common.end()) common.emplace(key, std::make_pair(base, exponent));
            else if (c->second.second.value < powers.at(key).second.value)
                c->second.second = powers.at(key).second;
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
        denFactors.push_back(entry.second.value == 1.0
            ? entry.first
            : makePow(entry.first, makeReal(entry.second)));
    }
    den = simplify(productOf(denFactors));

    // Each summand is scaled by whatever the common denominator has that the
    // summand's own denominator lacks.
    std::vector<TermPtr> scaled;
    for (std::size_t i = 0; i < numerators.size(); ++i) {
        std::vector<TermPtr> factors{ numerators[i] };
        for (const auto& [key, entry] : common) {
            const auto it = denominators[i].find(key);
            const Real have =
                (it == denominators[i].end()) ? Real(0.0) : it->second.second;
            const Real need = addReal(entry.second, negReal(have));
            if (need.value <= 0.0) continue;
            factors.push_back(need.value == 1.0
                                  ? entry.first
                                  : makePow(entry.first, makeReal(need)));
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
            // After a L'Hopital step the halves are derivatives, not the
            // expression the author wrote, and the message says so.
            if (isNumValue(dv, 0.0)) {
                error = applied == 0
                    ? std::string("it diverges: the denominator vanishes at that "
                                  "point and the numerator does not")
                    : "it diverges: numerator and denominator both vanish at "
                      "that point, and after "
                      + (applied == 1 ? std::string("one application")
                                      : std::to_string(applied) + " applications")
                      + " of L'Hopital's rule the denominator's derivative "
                        "still vanishes there while the numerator's does not";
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
