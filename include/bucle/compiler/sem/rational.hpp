// =============================================
// File: include/bucle/compiler/sem/rational.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_SEM_RATIONAL_HPP
#define BUCLE_SEM_RATIONAL_HPP

#include <cassert>
#include <string>

namespace bucle::sem {

namespace detail {
// Euclidean GCD; always returns a positive value.
inline int gcd(int a, int b) {
    if (a < 0) a = -a;
    if (b < 0) b = -b;
    while (b) { int t = b; b = a % b; a = t; }
    return (a == 0) ? 1 : a;
}
} // namespace detail

// Exact rational number p/q stored in lowest terms with denominator > 0.
// Arithmetic operators always return a reduced result.
struct Rational {
    int num = 0;
    int den = 1;

    Rational() = default;

    // Integer convenience constructor.
    explicit Rational(int n) : num(n), den(1) {}

    // General constructor: normalizes sign and reduces by GCD.
    Rational(int n, int d) {
        assert(d != 0 && "Rational: denominator must not be zero");
        if (d == 0) { num = n; den = 1; return; } // defensive in release builds
        if (d < 0) { n = -n; d = -d; }            // ensure den > 0
        int g = detail::gcd((n < 0) ? -n : n, d);
        num = n / g;
        den = d / g;
    }

    bool is_zero()    const { return num == 0; }
    bool is_integer() const { return den == 1; }

    double to_double() const {
        return static_cast<double>(num) / static_cast<double>(den);
    }

    // Returns "2", "-1", "1/2", "-3/4", etc.
    std::string to_string() const {
        if (den == 1) return std::to_string(num);
        return std::to_string(num) + "/" + std::to_string(den);
    }

    bool operator==(const Rational& o) const { return num == o.num && den == o.den; }
    bool operator!=(const Rational& o) const { return !(*this == o); }

    Rational operator-() const { return Rational(-num, den); }

    Rational operator+(const Rational& o) const {
        return Rational(num * o.den + o.num * den, den * o.den);
    }
    Rational operator-(const Rational& o) const {
        return Rational(num * o.den - o.num * den, den * o.den);
    }
    Rational operator*(const Rational& o) const {
        return Rational(num * o.num, den * o.den);
    }
    // Division by a Rational; undefined if o.num == 0.
    Rational operator/(const Rational& o) const {
        assert(o.num != 0 && "Rational: division by zero");
        return Rational(num * o.den, den * o.num);
    }
};

} // namespace bucle::sem

#endif // BUCLE_SEM_RATIONAL_HPP
