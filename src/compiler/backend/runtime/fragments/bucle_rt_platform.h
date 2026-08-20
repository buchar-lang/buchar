/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_platform.h
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCLE's Unified Chassis for Language Engineering
 *
 * BUCLE/RUNTIME-2 - the runtime fragments' only door to the C runtime.
 *
 * A fragment includes this header and its own generated <owner>_rt_abi.h, and
 * nothing else. Every CRT entry point a fragment is allowed to reach is
 * *declared* here rather than pulled in from a platform header, for two
 * reasons:
 *
 *   1. BUCLE/TOOLCHAIN changes one file. Swapping the CRT - the LLVM-MinGW UCRT
 *      sysroot, a /MT rebuild, a different platform - rewrites these
 *      declarations and their wrappers, not every fragment. This is the same
 *      discipline DG-1-18-F adopted for the BUCHAR I/O runtime.
 *   2. <stdio.h> on the MSVC target does not declare `printf`; it defines it as
 *      an inline calling __stdio_common_vfprintf through __acrt_iob_func.
 *      Including it would silently widen the emitted CRT surface past what the
 *      IRBuilder materializers emit and past what jit.cpp resolves by hand.
 *      Declaring the entry point pins the surface to exactly one symbol.
 *
 * <stddef.h> and <stdint.h> are compiler-provided freestanding headers carrying
 * types rather than CRT entry points, so they are not part of that surface.
 *
 * The wrappers are always_inline on purpose. HEAPTRC's redirect pass is a module
 * pass keyed on the *called function's* name, so it tracks a fragment's
 * allocations only while the call site still reads `malloc`/`free`; an
 * out-of-line wrapper would make embedded-bitcode allocations invisible to
 * --heaptrc while looking correct.
 */

#ifndef BUCLE_RT_PLATFORM_H
#define BUCLE_RT_PLATFORM_H

#include <stddef.h>
#include <stdint.h>

#define BUCLE_RT_INLINE static inline __attribute__((always_inline))

/* ── the permitted CRT surface, declared rather than included ────────────── */
extern void* malloc(size_t size);
extern void* realloc(void* block, size_t size);
extern void  free(void* block);
extern void* memset(void* dst, int value, size_t size);
extern void* memcpy(void* dst, const void* src, size_t size);
extern void* memmove(void* dst, const void* src, size_t size);
extern int   memcmp(const void* a, const void* b, size_t size);
extern char* strstr(const char* haystack, const char* needle);
extern double pow(double base, double exponent);
extern double round(double x);
extern int    printf(const char* format, ...);

/* ── memory ─────────────────────────────────────────────────────────────── */

BUCLE_RT_INLINE void* bucle_rt_alloc(size_t size) { return malloc(size); }

BUCLE_RT_INLINE void* bucle_rt_realloc(void* block, size_t size) {
  return realloc(block, size);
}

BUCLE_RT_INLINE void bucle_rt_free(void* block) { free(block); }

BUCLE_RT_INLINE void bucle_rt_zero(void* dst, size_t size) {
  memset(dst, 0, size);
}

/* clang recognizes memcpy/memmove and emits llvm.memcpy/llvm.memmove, which is
 * what the IRBuilder materializers' memcpy/memmove calls already optimize into;
 * the backend expands a non-constant length back into the CRT call of the same
 * name, which is why collectRuntimeFragmentExternals reads those intrinsics as
 * the CRT surface they really are. */
BUCLE_RT_INLINE void bucle_rt_copy(void* dst, const void* src, size_t size) {
  memcpy(dst, src, size);
}

BUCLE_RT_INLINE void bucle_rt_move(void* dst, const void* src, size_t size) {
  memmove(dst, src, size);
}

/* Non-zero when the two blocks compare equal. Spelled as a predicate rather
 * than as memcmp's three-way result because every runtime caller so far only
 * asks about equality. Note for a future port: clang rewrites a memcmp whose
 * result is only compared against zero into `bcmp`, which the MSVC CRT does not
 * have - it does not do so here, because the target's library description says
 * bcmp is unavailable, and that was measured on the emitted bitcode rather than
 * assumed. A target where it does needs -fno-builtin-memcmp on the fragment
 * build, and this wrapper is the one place that has to know. */
BUCLE_RT_INLINE int bucle_rt_equal(const void* a, const void* b, size_t size) {
  return memcmp(a, b, size) == 0;
}

/* ── math ───────────────────────────────────────────────────────────────── */

/* Lowers to the sqrtsd instruction rather than a libm call: the callers never
 * read errno, and -fno-math-errno on the fragment compile makes that legal. */
BUCLE_RT_INLINE double bucle_rt_sqrt(double x) { return __builtin_sqrt(x); }

BUCLE_RT_INLINE double bucle_rt_pow(double base, double exponent) {
  return pow(base, exponent);
}

/* Half away from zero, which no cast and no rounding-mode instruction gives:
 * (int64_t)x truncates and roundsd rounds half to even. This one has to stay a
 * call. */
BUCLE_RT_INLINE double bucle_rt_round(double x) { return round(x); }

/* ── standard output ────────────────────────────────────────────────────── */

/* One `printf` per call, matching what the IRBuilder materializers emit and
 * what jit.cpp's host thunk resolves. */
BUCLE_RT_INLINE void bucle_rt_print_cstr(const char* text) {
  printf("%s", text);
}

BUCLE_RT_INLINE void bucle_rt_print_f64_g(double value) {
  printf("%g", value);
}

/* ── strings ────────────────────────────────────────────────────────────────
 *
 * Both operands must be NUL-terminated; every BUCLE string payload is. Returns
 * null when the needle does not occur. */
BUCLE_RT_INLINE const char* bucle_rt_find(const char* haystack,
                                          const char* needle) {
  return strstr(haystack, needle);
}

#endif /* BUCLE_RT_PLATFORM_H */
