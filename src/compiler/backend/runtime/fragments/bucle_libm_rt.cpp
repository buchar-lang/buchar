// =============================================
// File: src\compiler\backend\runtime\fragments\bucle_libm_rt.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering
//
// Derivation: derived from LLVM libc at llvmorg-22.1.8 (Apache-2.0 WITH
// LLVM-exception, the runtime's own licence), vendored unmodified under
// third_party/llvm-libc (DG-7-23-B). This file is the wrapper around it; its
// sinh and cosh, which that tag lacks, are written here over exp and expm1
// from their defining identities.
//
// BUCLE/RUNTIME-15-LIBM - the program's own elementary functions, and the first
// runtime fragment written in C++.
//
// WHAT THIS FIXES. Every transcendental bucle_rt_* door in bucle_rt_platform.h
// forwarded to the C runtime, so a program's numbers were whatever the
// ucrtbase.dll of the machine running it computed. BUCHAR/7-23 measured it: one
// executable, run unchanged on two Windows builds, rewrote 18 tracked result
// files, because ucrtbase 10.0.26100 and 10.0.19041 round pow(x, 3) differently.
// Those doors now call the entry points below, so the code that computes a
// transcendental function is inside the program and is the same on every
// machine (DG-7-23-A).
//
// WHERE THE CODE COMES FROM. LLVM libc at llvmorg-22.1.8, vendored under
// third_party/llvm-libc (DG-7-23-B). Its licence is the runtime's own, so the
// promise NOTICE-COMPILED-PROGRAM.txt makes - a compiled program owes nothing -
// still holds. At that tag sin, cos, tan, asin, acos, exp, expm1, log, log2,
// log10, log1p and hypot are correctly rounded and pow, atan and atan2 are
// within one ulp. sinh and cosh have no double implementation there and are
// written below over its exp and expm1.
//
// WHY C++. LLVM libc is templated C++; DG-7-23-B rejected translating it into C
// because the translation would stay correctly rounded only while every detail
// survived it, and would drift from upstream the day it landed. A C++ fragment
// keeps every rule a C fragment keeps: its entry points are extern "C" and
// described by bucle_abi.json, it is compiled with -ffp-contract=off and -fwrapv,
// and it reaches nothing outside itself - no C runtime, no C++ standard library
// (-nostdinc++), no errno and no floating-point environment, which
// bucle_libm_config.h switches off. check_runtime_fragments.py audits the
// result rather than this paragraph.
//
// WHY SEVERAL TRANSLATION UNITS. Nine of the functions are header-only in LLVM
// libc and are included below. The other six exist only as src/math/generic/
// sources, and three of those - log2, log10 and log1p - define file-scope
// tables under the same names, so they cannot share one translation unit.
// bucle_add_runtime_fragment compiles each as a UNIT under a LIBC_NAMESPACE of
// its own and links the units into this file's bitcode, which is why the six
// are declared here in six namespaces rather than in LIBC_NAMESPACE.
//
// THE SAME CODE AT COMPILE TIME. The compiler folds these functions while it
// compiles a program, and folded with the host's std:: math until this phase -
// a different library again. CMakeLists.txt compiles this file and its units a
// second time into the compiler itself (bucle_libm), with the same flags and the
// same x86-64-v3 target, and bucle::runtime::libm calls these entry points. The
// target matters: LLVM libc chooses its FMA or non-FMA algorithm at compile
// time, and the two differ in the last bit of atan on about 1% of inputs and
// of pow on about 0.07%, so a fold and a run agree only when both took the same
// path.

#include "bucle_rt_abi.h"

#include "src/__support/math/acos.h"
#include "src/__support/math/asin.h"
#include "src/__support/math/atan.h"
#include "src/__support/math/atan2.h"
#include "src/__support/math/cos.h"
#include "src/__support/math/exp.h"
#include "src/__support/math/expm1.h"
#include "src/__support/math/log.h"
#include "src/__support/math/sin.h"

// The six src/math/generic/ functions, each defined in its own unit. The
// namespace is the one bucle_add_runtime_fragment gives that unit:
// <fragment>_<source stem>.
namespace bucle_libm_rt_hypot { double hypot(double x, double y); }
namespace bucle_libm_rt_log10 { double log10(double x); }
namespace bucle_libm_rt_log1p { double log1p(double x); }
namespace bucle_libm_rt_log2  { double log2(double x); }
namespace bucle_libm_rt_pow   { double pow(double x, double y); }
namespace bucle_libm_rt_tan   { double tan(double x); }

namespace {

namespace libc_math = LIBC_NAMESPACE::math;

// Where exp(|x|) overflows while sinh and cosh do not yet. log(DBL_MAX) is
// 709.78; both functions stay finite up to 710.47, because each is about half
// of exp there. Below this bound the direct formulas are used.
constexpr double kHalfExpBound = 709.0;

// exp(a) / 2 for an `a` past kHalfExpBound, as (exp(a/2) / 2) * exp(a/2), so the
// intermediate stays finite exactly as long as the result does. a/2 and the
// halving are exact; the result rounds twice, which is the price of a value
// whose single-rounded form would need an exponent the format does not have.
double halfExp(double a) {
  const double h = libc_math::exp(0.5 * a);
  return (0.5 * h) * h;
}

} // namespace

// BUCLE/LIBM-FOLD. Every entry point stays a call wherever a program calls it.
// The program's optimizer reads two things off that call and nothing else:
// the `const` claim bucle_rt_platform.h puts on it, which lets it merge
// repeated calls, and the callee's name, which is how the backend's libm fold
// (libm_fold.cpp) finds a call on constant arguments and replaces it with the
// value bucle::runtime::libm computes from these same sources. A wrapper small
// enough to inline - exp, expm1, sinh, cosh - loses both: its body lands in the
// caller as calls to LLVM libc's internal functions, which carry no claim and
// no name the fold knows. One call per evaluation is the price, and next to the
// evaluation it is small.
#define BUCLE_LIBM_ENTRY __attribute__((noinline))

extern "C" {

// ── the header-only functions ────────────────────────────────────────────────

BUCLE_LIBM_ENTRY double bucle_libm_sin(double x) { return libc_math::sin(x); }
BUCLE_LIBM_ENTRY double bucle_libm_cos(double x) { return libc_math::cos(x); }
BUCLE_LIBM_ENTRY double bucle_libm_asin(double x) { return libc_math::asin(x); }
BUCLE_LIBM_ENTRY double bucle_libm_acos(double x) { return libc_math::acos(x); }
BUCLE_LIBM_ENTRY double bucle_libm_atan(double x) { return libc_math::atan(x); }
BUCLE_LIBM_ENTRY double bucle_libm_atan2(double y, double x) { return libc_math::atan2(y, x); }
BUCLE_LIBM_ENTRY double bucle_libm_exp(double x) { return libc_math::exp(x); }
BUCLE_LIBM_ENTRY double bucle_libm_expm1(double x) { return libc_math::expm1(x); }
BUCLE_LIBM_ENTRY double bucle_libm_log(double x) { return libc_math::log(x); }

// ── the src/math/generic/ functions ─────────────────────────────────────────

BUCLE_LIBM_ENTRY double bucle_libm_tan(double x) { return bucle_libm_rt_tan::tan(x); }
BUCLE_LIBM_ENTRY double bucle_libm_hypot(double x, double y) {
  return bucle_libm_rt_hypot::hypot(x, y);
}
BUCLE_LIBM_ENTRY double bucle_libm_pow(double base, double exponent) {
  return bucle_libm_rt_pow::pow(base, exponent);
}
BUCLE_LIBM_ENTRY double bucle_libm_log2(double x) { return bucle_libm_rt_log2::log2(x); }
BUCLE_LIBM_ENTRY double bucle_libm_log10(double x) { return bucle_libm_rt_log10::log10(x); }
BUCLE_LIBM_ENTRY double bucle_libm_log1p(double x) { return bucle_libm_rt_log1p::log1p(x); }

// ── the two this repository writes ──────────────────────────────────────────
//
// Neither is correctly rounded; both are fixed code, which is what makes the
// answer the same everywhere (DG-7-23-B). Each works on a = |x| and is built
// from exp and expm1 so that no step cancels:
//
//   with t = expm1(a), e^a = 1 + t and e^-a = 1 / (1 + t), so
//   sinh(a) = (e^a - e^-a) / 2 = (t + t / (1 + t)) / 2
//   cosh(a) = (e^a + e^-a) / 2 = 1 + t*t / (2 * (1 + t))
//
// The sinh form adds two positive terms at every a, so it is accurate from the
// smallest argument to the overflow bound; the cosh form is used only while
// t*t is small beside 1, and the plain sum of exponentials after that. A NaN
// fails every comparison and reaches the last branch, which returns it.

BUCLE_LIBM_ENTRY double bucle_libm_sinh(double x) {
  const double a = __builtin_fabs(x);
  // Below 2^-26, sinh(a) = a + a^3/6 and a^3/6 is under half an ulp of a.
  // Returning x itself also keeps the sign of a negative zero.
  if (a < 0x1p-26) return x;
  double r;
  if (a < kHalfExpBound) {
    const double t = libc_math::expm1(a);
    r = 0.5 * (t + t / (t + 1.0));
  } else {
    r = halfExp(a);
  }
  return __builtin_copysign(r, x);
}

BUCLE_LIBM_ENTRY double bucle_libm_cosh(double x) {
  const double a = __builtin_fabs(x);
  if (a < 1.0) {
    const double t = libc_math::expm1(a);
    return 1.0 + (t * t) / (2.0 * (1.0 + t));
  }
  if (a < kHalfExpBound) {
    const double e = libc_math::exp(a);
    return 0.5 * e + 0.5 / e;
  }
  return halfExp(a);
}

} // extern "C"
