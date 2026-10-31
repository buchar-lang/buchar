/* =============================================
 * File: src\compiler\backend\runtime\libm\bucle_libm_config.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCLE/RUNTIME-15-LIBM - how the vendored LLVM libc is configured.
 *
 * Force-included (-include) into every translation unit of the bucle_libm_rt
 * fragment and of the compiler's own copy, bucle_libm, so the two are configured
 * by one statement rather than by two flag lists that could drift. Only
 * LIBC_NAMESPACE is not here, because it differs per unit - see
 * bucle_add_runtime_fragment's UNITS.
 *
 * LLVM libc's math is built in overlay mode, the mode its shared/ headers are
 * written for, with two of its reporting channels switched off:
 *
 *   LIBC_MATH_NO_ERRNO    no runtime fragment reads errno, which is the
 *                         -fno-math-errno policy every C fragment already
 *                         states. Left on, a domain error would write errno
 *                         through the C runtime's _errno(), an entry point
 *                         outside bucle_rt_platform.h's surface.
 *   LIBC_MATH_NO_EXCEPT   no runtime fragment tests a floating-point exception
 *                         flag, so raising one is work nobody reads. Left on,
 *                         it would also read and write MXCSR around exceptional
 *                         arguments.
 *
 * Neither changes a returned value: a NaN, an infinity and a correctly rounded
 * result are the same with either switch. The accurate pass stays on, and so
 * do the full tables - LIBC_MATH_SKIP_ACCURATE_PASS and LIBC_MATH_SMALL_TABLES
 * would trade correct rounding for speed and size, and correct rounding is what
 * makes the answer equal to every other correctly rounded library's.
 *
 * The flags are named rather than written as their value because optimization.h
 * defines them before it first reads LIBC_MATH, and a macro is expanded where
 * it is read.
 */

#ifndef BUCLE_LIBM_CONFIG_H
#define BUCLE_LIBM_CONFIG_H

#define LIBC_MATH (LIBC_MATH_NO_ERRNO | LIBC_MATH_NO_EXCEPT)

#endif /* BUCLE_LIBM_CONFIG_H */
