// =============================================
// File: src\compiler\backend\runtime\libm\libm.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering
//
// BUCLE/RUNTIME-15-LIBM: the compiler's door to the runtime's elementary
// functions. Compiled into bucle_libm together with bucle_libm_rt.cpp and its
// vendored units, at x86-64-v3 like them.
//
// That target is why this file includes nothing but its own header, the
// generated ABI declarations and one vendored header, and why bucle_libm is
// built with -nostdinc++ as the fragment is. An inline function a v3
// translation unit instantiates from a header the rest of the compiler also
// includes would be one ODR definition for the linker to pick, and the copy it
// picked could then run AVX2 or FMA code from anywhere in a compiler built for
// generic x86-64. Only declarations cross this file's boundary; everything the
// vendored headers define lives in a LIBC_NAMESPACE no other file names.

#include <bucle/compiler/backend/runtime/libm.hpp>

#include "bucle_rt_abi.h"

#include "src/__support/math/cbrt.h"

namespace bucle::runtime::libm {

double sin(double x) { return bucle_libm_sin(x); }
double cos(double x) { return bucle_libm_cos(x); }
double tan(double x) { return bucle_libm_tan(x); }
double asin(double x) { return bucle_libm_asin(x); }
double acos(double x) { return bucle_libm_acos(x); }
double atan(double x) { return bucle_libm_atan(x); }
double atan2(double y, double x) { return bucle_libm_atan2(y, x); }
double hypot(double x, double y) { return bucle_libm_hypot(x, y); }
double sinh(double x) { return bucle_libm_sinh(x); }
double cosh(double x) { return bucle_libm_cosh(x); }
double exp(double x) { return bucle_libm_exp(x); }
double expm1(double x) { return bucle_libm_expm1(x); }
double log(double x) { return bucle_libm_log(x); }
double log2(double x) { return bucle_libm_log2(x); }
double log10(double x) { return bucle_libm_log10(x); }
double log1p(double x) { return bucle_libm_log1p(x); }
double pow(double base, double exponent) {
  return bucle_libm_pow(base, exponent);
}

double cbrt(double x) { return LIBC_NAMESPACE::math::cbrt(x); }

} // namespace bucle::runtime::libm
