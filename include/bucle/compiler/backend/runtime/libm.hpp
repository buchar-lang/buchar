// =============================================
// File: include\bucle\compiler\backend\runtime\libm.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_RUNTIME_LIBM_HPP
#define BUCLE_COMPILER_BACKEND_RUNTIME_LIBM_HPP

namespace bucle::runtime::libm {

// BUCLE/RUNTIME-15-LIBM: the elementary functions a compiled program computes,
// for the compiler to fold with.
//
// A constant the compiler folds has to be the value the program would have
// computed, or the same source gives two answers depending on whether an
// operand happened to be known. Before this phase the compiler folded with the
// host's std:: math and the program computed with the machine's ucrtbase.dll -
// two libraries, each free to round differently, and neither the same on every
// machine. Each function here is the runtime's own entry point, compiled into
// the compiler from the same sources and with the same flags as the bucle_libm_rt
// fragment (see bucle_libm_rt.cpp), so a fold and a run agree bit for bit.
//
// A fold site that evaluates one of these functions calls it here, never
// through std::. std::sqrt, std::fabs, std::floor, std::ceil, std::round,
// std::trunc, std::fmin and std::fmax stay: each is an exact IEEE-754 operation
// and already the same everywhere.

double sin(double x);
double cos(double x);
double tan(double x);
double asin(double x);
double acos(double x);
double atan(double x);
double atan2(double y, double x);
double hypot(double x, double y);
double sinh(double x);
double cosh(double x);
double exp(double x);
double expm1(double x);
double log(double x);
double log2(double x);
double log10(double x);
double log1p(double x);
double pow(double base, double exponent);

// The real cube root. Not a runtime door - no program computes it at run
// time - but the polynomial simplifier folds with it, so it comes from the same
// vendored library and is correctly rounded there.
double cbrt(double x);

} // namespace bucle::runtime::libm

#endif // BUCLE_COMPILER_BACKEND_RUNTIME_LIBM_HPP
