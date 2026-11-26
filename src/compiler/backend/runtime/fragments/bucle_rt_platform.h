/* =============================================
 * File: src\compiler\backend\runtime\fragments\bucle_rt_platform.h
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCLE's Unified Chassis for Language Engineering
 *
 * Derivation: original. Declarations of the platform's and the C runtime's
 * documented interfaces, and this runtime's own doors over them; no other
 * implementation was a source.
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
extern void* calloc(size_t count, size_t size);
extern void* realloc(void* block, size_t size);
extern void  free(void* block);
extern void* memset(void* dst, int value, size_t size);
extern void* memcpy(void* dst, const void* src, size_t size);
extern void* memmove(void* dst, const void* src, size_t size);
extern int   memcmp(const void* a, const void* b, size_t size);
extern char* strstr(const char* haystack, const char* needle);
extern int    strcmp(const char* a, const char* b);
extern size_t strlen(const char* text);
extern double round(double x);
extern double floor(double x);
extern double ceil(double x);
extern double fmin(double a, double b);
extern double fmax(double a, double b);
extern double atof(const char* text);
extern double strtod(const char* text, char** end);
extern long long strtoll(const char* text, char** end, int base);
extern int    rand(void);
extern void   srand(unsigned int seed);
extern int    printf(const char* format, ...);
extern int    snprintf(char* buffer, size_t size, const char* format, ...);
extern int    scanf(const char* format, ...);
extern char*  getenv(const char* name);
_Noreturn extern void exit(int status);

/* ── memory ─────────────────────────────────────────────────────────────── */

BUCLE_RT_INLINE void* bucle_rt_alloc(size_t size) { return malloc(size); }

/* `count` elements of `size` bytes, zero-filled. A door of its own rather than
 * alloc-then-zero, for two reasons: the zeroing is the allocator's, so a large
 * block can come from freshly mapped pages nothing has to touch; and the
 * emitted call is `calloc`, which is the name HEAPTRC's redirect pass is keyed
 * on and the name the IRBuilder collection definers already emitted, so the
 * conversion neither widens the CRT surface nor moves an allocation out of
 * --heaptrc's view. Every caller is a collection runtime allocating exactly
 * that shape: a committed dynarray, a set's bucket table, a CSR row-offset
 * vector. */
BUCLE_RT_INLINE void* bucle_rt_alloc_zeroed(size_t count, size_t size) {
  return calloc(count, size);
}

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

/* Magnitude of a real. Lowers to an `and` of the sign bit rather than a libm
 * call - fabs sets no errno and has no edge case a call would handle
 * differently - and it is what the optimizer already turns an emitted `fabs`
 * call into, so the -O 2 IR is unchanged by preferring the builtin here. */
BUCLE_RT_INLINE double bucle_rt_abs_f64(double x) { return __builtin_fabs(x); }

/* Half away from zero, which no cast and no rounding-mode instruction gives:
 * (int64_t)x truncates and roundsd rounds half to even. This one has to stay a
 * call. */
BUCLE_RT_INLINE double bucle_rt_round(double x) { return round(x); }

/* ── the elementary functions ───────────────────────────────────────────────
 *
 * BUCLE/RUNTIME-7 (7-I) resolves DG-RT-I. Before it, BUCHAR's seventeen scalar
 * math builtins and BUBAS's eleven were mapped in the language lowering tables
 * straight to these libm names, which lowering emitted as external calls into
 * the *user's own* module: they reached no fragment, no ABI description and no
 * audit, and they put a whole CRT DLL into every program that used them.
 * bucle_math_rt.c is the fragment that ends that, and these are the doors it
 * reaches the CRT through - the same discipline as every other entry point
 * here, and the reason the CRT swap BUCLE/TOOLCHAIN performs still changes one
 * file.
 *
 * 7-I made each one forward to the CRT, and moved no value: the same CRT
 * function the lowering table had named, reached under a symbol with an owner.
 * 7-J owns every question about what these ought to compute - contraction, the
 * NaN reading of fmin/fmax.
 *
 * BUCLE/RUNTIME-15-LIBM ends the forwarding for the seventeen transcendental
 * doors, which no longer reach the CRT at all - see "the program's own
 * elementary functions" below. Writing correctly rounded transcendentals was
 * rejected in 7-I as a numerical-library project; DG-7-23-B took one instead,
 * LLVM libc, under the runtime's own licence. The `implementation` field in
 * bucle_abi.json is what made that a per-symbol change, and every language got
 * it at once because they all name the same symbols.
 *
 * Two of them never forwarded, and follow bucle_rt_sqrt's precedent instead:
 * bucle_rt_abs_f64 above is an `and` of the sign bit, and bucle_rt_sqrt is the
 * sqrtsd instruction. Both are exact, neither sets an errno any caller reads,
 * and each narrows the CRT surface by a name. floor and ceil do not join them
 * although __builtin_floor is equally exact: llvm.floor.f64 is roundsd only
 * from SSE4.1, and the fragments compile for the generic baseline, so the
 * builtin becomes a libcall to `floor` that the bitcode no longer NAMES -
 * measured on the emitted bitcode, and exactly the readability the
 * -fno-builtin-* flags in bucle_add_runtime_fragment exist to preserve.
 */

BUCLE_RT_INLINE double bucle_rt_floor(double x) { return floor(x); }
BUCLE_RT_INLINE double bucle_rt_ceil(double x) { return ceil(x); }

/* IEEE-754 minNum/maxNum as C spells them: a NaN operand loses to a number,
 * and the ordering of -0.0 against +0.0 is unspecified. That last clause is
 * why these forward rather than becoming __builtin_fmin - llvm.minnum.f64 IS
 * instructions on the SSE2 baseline, so the surface argument does not apply,
 * but clang stamps the call `nsz` and this slice moves no arithmetic. */
BUCLE_RT_INLINE double bucle_rt_fmin(double a, double b) { return fmin(a, b); }
BUCLE_RT_INLINE double bucle_rt_fmax(double a, double b) { return fmax(a, b); }

BUCLE_RT_INLINE double bucle_rt_copysign(double magnitude, double sign) {
  return __builtin_copysign(magnitude, sign);
}

BUCLE_RT_INLINE int bucle_rt_isinf(double x) { return __builtin_isinf(x); }
BUCLE_RT_INLINE double bucle_rt_infinity(void) { return __builtin_inf(); }

/* ── the program's own elementary functions ─────────────────────────────────
 *
 * BUCLE/RUNTIME-15-LIBM (DG-7-23-A). These seventeen doors forwarded to the C
 * runtime, so a program computed whatever the ucrtbase.dll of the machine
 * running it computed - and BUCHAR/7-23 measured two Windows builds rounding
 * pow(x, 3) differently under one unchanged executable. Each now calls the
 * bucle_libm_rt fragment, which is LLVM libc compiled into the program
 * (bucle_libm_rt.cpp), so the code that computes the value travels with the
 * program and the value is the same on every machine. The compiler folds
 * constants with the same code (bucle::runtime::libm).
 *
 * The entry points are declared here, beside the doors that call them, for the
 * reason every CRT name above is: this header is the one place a fragment's
 * reach is stated. They are runtime symbols, not CRT ones, so the fragment link
 * answers them and no program's import table names them. The doors keep their
 * names, so not one caller changed.
 *
 * Spelled as the CRT and LLVM spell them rather than as the languages do -
 * BUCHAR writes `ln`, BASIC writes `LN` - so the door, the entry point and the
 * shared symbol carry one vocabulary and nothing translates between them.
 *
 * BUCLE/LIBM-FOLD. Every entry point is declared `const`: its result depends
 * on its arguments alone, it writes nothing, and it returns. That is what lets
 * the program's optimizer merge sin(x) spelled three times into one call, and
 * drop a call whose result is unused - which it did for the CRT names before
 * this fragment, because LLVM knows `sin` and does not know `bucle_libm_sin`.
 * Nor can it infer the property from the body: LLVM libc asks the rounding
 * mode through a `static volatile` read (FPUtil/rounding_mode.h), and a
 * volatile access defeats every inference. So the property is stated, here,
 * where each caller's declaration comes from - the bodies are linked as they
 * are, and clang copies the claim onto every call site in the calling
 * fragments, which is where the optimizer reads it once those bodies inline.
 *
 * The claim is true under the floating-point environment the program has.
 * bucle_libm_config.h compiles LLVM libc with no errno and no exception flags,
 * so nothing is written; and the one thing read, the rounding mode, is the
 * default round-to-nearest that every fragment and every generated body is
 * compiled under and that no door can change. It is the assumption LLVM itself
 * makes of the CRT's `sin`, minus the errno write this library does not make.
 *
 * It buys merging, not folding. LLVM folds a call on a constant only for names
 * it knows, with the host's own library, and a host fold is exactly what
 * bucle::runtime::libm exists to replace. The backend's own pass folds these
 * names with that library instead (libm_fold.hpp), and finds them because
 * bucle_libm_rt.cpp keeps every entry point out of line.
 */
#define BUCLE_RT_LIBM extern __attribute__((const))

BUCLE_RT_LIBM double bucle_libm_sin(double x);
BUCLE_RT_LIBM double bucle_libm_cos(double x);
BUCLE_RT_LIBM double bucle_libm_tan(double x);
BUCLE_RT_LIBM double bucle_libm_asin(double x);
BUCLE_RT_LIBM double bucle_libm_acos(double x);
BUCLE_RT_LIBM double bucle_libm_atan(double x);
BUCLE_RT_LIBM double bucle_libm_atan2(double y, double x);
BUCLE_RT_LIBM double bucle_libm_hypot(double x, double y);
BUCLE_RT_LIBM double bucle_libm_sinh(double x);
BUCLE_RT_LIBM double bucle_libm_cosh(double x);
BUCLE_RT_LIBM double bucle_libm_exp(double x);
BUCLE_RT_LIBM double bucle_libm_expm1(double x);
BUCLE_RT_LIBM double bucle_libm_log(double x);
BUCLE_RT_LIBM double bucle_libm_log2(double x);
BUCLE_RT_LIBM double bucle_libm_log10(double x);
BUCLE_RT_LIBM double bucle_libm_log1p(double x);
BUCLE_RT_LIBM double bucle_libm_pow(double base, double exponent);

BUCLE_RT_INLINE double bucle_rt_pow(double base, double exponent) {
  return bucle_libm_pow(base, exponent);
}

BUCLE_RT_INLINE double bucle_rt_sin(double x) { return bucle_libm_sin(x); }
BUCLE_RT_INLINE double bucle_rt_cos(double x) { return bucle_libm_cos(x); }
BUCLE_RT_INLINE double bucle_rt_tan(double x) { return bucle_libm_tan(x); }
BUCLE_RT_INLINE double bucle_rt_asin(double x) { return bucle_libm_asin(x); }
BUCLE_RT_INLINE double bucle_rt_acos(double x) { return bucle_libm_acos(x); }
BUCLE_RT_INLINE double bucle_rt_atan(double x) { return bucle_libm_atan(x); }
BUCLE_RT_INLINE double bucle_rt_atan2(double y, double x) {
  return bucle_libm_atan2(y, x);
}
BUCLE_RT_INLINE double bucle_rt_hypot(double x, double y) {
  return bucle_libm_hypot(x, y);
}
BUCLE_RT_INLINE double bucle_rt_sinh(double x) { return bucle_libm_sinh(x); }
BUCLE_RT_INLINE double bucle_rt_cosh(double x) { return bucle_libm_cosh(x); }

BUCLE_RT_INLINE double bucle_rt_exp(double x) { return bucle_libm_exp(x); }
BUCLE_RT_INLINE double bucle_rt_log(double x) { return bucle_libm_log(x); }
BUCLE_RT_INLINE double bucle_rt_log2(double x) { return bucle_libm_log2(x); }
BUCLE_RT_INLINE double bucle_rt_log10(double x) { return bucle_libm_log10(x); }

/* exp(x)-1 and log(1+x), accurate near zero where the obvious spellings are
 * not. */
BUCLE_RT_INLINE double bucle_rt_expm1(double x) { return bucle_libm_expm1(x); }
BUCLE_RT_INLINE double bucle_rt_log1p(double x) { return bucle_libm_log1p(x); }

/* ── standard output ────────────────────────────────────────────────────── */

/* One `printf` per call, matching what the IRBuilder materializers emit and
 * what jit.cpp's host thunk resolves. */
BUCLE_RT_INLINE void bucle_rt_print_cstr(const char* text) {
  printf("%s", text);
}

BUCLE_RT_INLINE void bucle_rt_print_f64_g(double value) {
  printf("%g", value);
}

BUCLE_RT_INLINE void bucle_rt_print_i64(int64_t value) {
  printf("%lld", value);
}

/* The unsigned reading of the same 64 bits. A separate door rather than a cast
 * at the call site because the conversion is the *format's*, not the caller's:
 * a runtime that reports a length as %llu keeps reporting a negative one as a
 * very large number, which is a diagnostic's wording to change and not a
 * conversion's. */
BUCLE_RT_INLINE void bucle_rt_print_u64(uint64_t value) {
  printf("%llu", value);
}

/* Always carries a sign, so a caller printing a complex number's imaginary part
 * gets `a-bi` rather than `a+-bi` without inspecting the value itself. */
BUCLE_RT_INLINE void bucle_rt_print_f64_g_signed(double value) {
  printf("%+g", value);
}

/* ── standard input ─────────────────────────────────────────────────────────
 *
 * Both readers leave their destination untouched when the conversion fails,
 * which is what the IRBuilder bodies they replace already did: neither checks
 * the return value, so a failed read yields whatever the storage held. That is
 * a language question - a BASIC INPUT that rejects `abc` is a diagnostic
 * decision, not a platform one - so the door reports the count and the caller
 * decides. */

BUCLE_RT_INLINE int bucle_rt_read_f64(double* out) {
  return scanf("%lf", out);
}

/* One whitespace-delimited word, leading whitespace skipped, at most
 * `max_chars` characters plus the NUL - so the buffer must hold max_chars + 1.
 *
 * A macro rather than a wrapper because scanf takes its field width inside the
 * format string, where it has to be a literal: a `size_t capacity` parameter
 * cannot reach it. Every caller's buffer is a fixed-size array, so the width is
 * a constant at every call site anyway, and spelling it as a macro keeps the
 * CRT surface pinned to `scanf` exactly as a wrapper would. */
#define BUCLE_RT_STRINGIZE_(x) #x
#define BUCLE_RT_STRINGIZE(x) BUCLE_RT_STRINGIZE_(x)
#define BUCLE_RT_READ_WORD(buffer, max_chars)   scanf(" %" BUCLE_RT_STRINGIZE(max_chars) "s", (buffer))

/* Everything up to the next newline, which stays in the stream - a caller that
 * wants the line consumed follows with bucle_rt_skip_char. Leading whitespace
 * is NOT skipped, unlike READ_WORD, so an empty line reads as an empty result
 * rather than blocking for the next non-blank one; the scan set is what gives
 * that, and it is why this cannot be spelled with `%s`.
 *
 * A macro for READ_WORD's reason: the field width lives inside the format
 * string. The buffer must hold max_chars + 1. */
#define BUCLE_RT_READ_LINE(buffer, max_chars)   scanf("%" BUCLE_RT_STRINGIZE(max_chars) "[^\n]", (buffer))

/* Consume one character without storing it - the newline BUCLE_RT_READ_LINE
 * leaves behind. `%*c` takes no argument, so unlike the readers this one is an
 * ordinary wrapper. */
BUCLE_RT_INLINE void bucle_rt_skip_char(void) { scanf("%*c"); }

/* One character exactly as it stands, whitespace and newline included - `%c`
 * is the one conversion that skips nothing. Returns scanf's count, so 1 when a
 * character was read and EOF at the end of input, which leaves *out as it was. */
BUCLE_RT_INLINE int bucle_rt_read_char(char* out) { return scanf("%c", out); }

/* The rest of the current line, newline included. The scan set alone stops
 * before the newline and fails on an empty remainder, which is why the newline
 * is a second, unconditional conversion. */
BUCLE_RT_INLINE void bucle_rt_skip_line(void) {
  scanf("%*[^\n]");
  scanf("%*c");
}

/* ── formatting ─────────────────────────────────────────────────────────────
 *
 * Returns the length the formatted text would have had, as snprintf does, so a
 * caller that trusts its buffer can use the result as the length directly. */

BUCLE_RT_INLINE int bucle_rt_format_f64_g(char* buffer, size_t size,
                                          double value) {
  return snprintf(buffer, size, "%g", value);
}

BUCLE_RT_INLINE int bucle_rt_format_f64_g_signed(char* buffer, size_t size,
                                                 double value) {
  return snprintf(buffer, size, "%+g", value);
}

BUCLE_RT_INLINE int bucle_rt_format_i64(char* buffer, size_t size,
                                        int64_t value) {
  return snprintf(buffer, size, "%lld", value);
}

/* BUCHAR/1-52: the unsigned reading, beside bucle_rt_print_u64 and for the same
 * reason - the conversion is the format's. */
BUCLE_RT_INLINE int bucle_rt_format_u64(char* buffer, size_t size,
                                        uint64_t value) {
  return snprintf(buffer, size, "%llu", value);
}

/* BUCHAR/1-18D - formatting at a caller-chosen significant-digit count.
 *
 * A door of its own rather than a `precision` parameter added to the `%g` one,
 * because the two answer different questions and DG-1-18-K3 settled which
 * belongs where. `%g` is six significant digits and is what `print` shows a
 * human; seventeen is what round-trips a double exactly, which is what a text
 * checkpoint has to do to be a checkpoint at all. Sharing one door would have
 * meant every existing `print` call site passing a precision it does not care
 * about, and a default parameter is not a thing C has.
 *
 * `%.*g` takes the precision as an argument, so the caller's value reaches the
 * format without the format string being built at run time. */
BUCLE_RT_INLINE int bucle_rt_format_f64_prec(char* buffer, size_t size,
                                             int precision, double value) {
  return snprintf(buffer, size, "%.*g", precision, value);
}

/* ── process ────────────────────────────────────────────────────────────────
 *
 * Declared _Noreturn above, so a runtime body that ends in this one ends in
 * `unreachable`, which is what the IRBuilder definers spelled by hand. */

_Noreturn BUCLE_RT_INLINE void bucle_rt_exit(int status) { exit(status); }

/* ── files ───────────────────────────────────────────────────
 *
 * BUCHAR/1-18A, and DG-1-18-F's platform block in its final home. Every CRT
 * call the I/O runtime makes goes through a door here; bucle_io_rt.c names no
 * CRT function at all. A future Linux or macOS backend replaces this section
 * and nothing else.
 *
 * W10's measurement, recorded where the next port will look for it. All nine
 * entry points below are defined in the packaged LLVM-MinGW UCRT sysroot's
 * lib/libmsvcrt.a AND exported by ucrtbase.dll, so they link ahead of time and
 * resolve under the JIT without a host thunk - unlike printf/scanf/snprintf,
 * which the UCRT declares inline over __stdio_common_* and exports not at all.
 *
 * BUCLE/RUNTIME-11 corrects the second half of that sentence, which used to say
 * "by ordinary process search" and drew the wrong conclusion from a correct
 * measurement. The search was real; what it found was not the UCRT. Two C
 * runtimes are mapped into the compiler process - ucrtbase.dll and, behind
 * ADVAPI32, the legacy msvcrt.dll - and the process-wide search walked loaded
 * modules in reverse load order, which reached msvcrt.dll first. All nine of
 * these were therefore msvcrt's under the JIT and the UCRT's ahead of time. It
 * worked only because the set is self-consistent: msvcrt's fopen paired with
 * msvcrt's _errno, so no handle and no errno ever crossed between runtimes.
 * Consistency by luck is not a property a port can rely on, which is why this
 * paragraph exists rather than the sentence it replaces. jit.cpp now names
 * ucrtbase.dll as a generator ahead of that search, so these nine resolve to
 * the same C runtime the link line binds - by construction now, not by
 * coincidence.
 *
 * _fseeki64/_ftelli64 are the spelling, and that was a measurement rather than
 * a preference: they were the MSVC-CRT names, they survived the LLVM-MinGW
 * transition as genuine exports, and MinGW-w64's fseeko64/ftello64 shims are
 * present too and are the fallback if a future CRT drops the underscored pair.
 *
 * FILE is opaque here on purpose. A fragment may not include <stdio.h> - doing
 * so would pull in the inline printf family and silently widen the emitted CRT
 * surface - so BucleRtFile stands in for it. C has no name mangling, so the
 * pointer type never reaches the linker; only this translation unit's own
 * consistency depends on it. clang knows fopen, fread and fwrite as library
 * builtins and warns -Wbuiltin-requires-header on the bare declarations below,
 * which is why bucle_add_runtime_fragment passes -fno-builtin-fopen,
 * -fno-builtin-fread and -fno-builtin-fwrite.
 */

typedef struct BucleRtFile BucleRtFile;

/* BUCHAR/1-95, DG-1-95-E: the WIDE pair, and the reason is a divergence rather
 * than a preference. The narrow fopen and remove read a path's bytes through
 * the process's active code page, and the two domains do not share one:
 * bucle.exe carries a UTF-8 activeCodePage manifest and a generated executable
 * carries none. Every string a program holds is UTF-8, so a non-ASCII path
 * named one file under `bucle run` and another in the built program. The doors
 * below convert UTF-8 to UTF-16 exactly once and call these, so the path means
 * the same thing in both - and the same thing the directory doors further down
 * mean, which take the wide Win32 entry points for the same reason. Both are
 * ucrtbase exports and in the sysroot's import library, so they link ahead of
 * time and resolve under the JIT through jit.cpp's named ucrtbase.dll
 * generator, exactly as the narrow pair did. */
extern BucleRtFile* _wfopen(const uint16_t* path, const uint16_t* mode);
extern int          fclose(BucleRtFile* stream);
extern size_t       fread(void* dst, size_t size, size_t count, BucleRtFile* stream);
extern size_t       fwrite(const void* src, size_t size, size_t count, BucleRtFile* stream);
extern int          fflush(BucleRtFile* stream);
extern int          ferror(BucleRtFile* stream);
extern int          _fseeki64(BucleRtFile* stream, int64_t offset, int origin);
extern int          fgetpos(BucleRtFile* stream, int64_t* position);
extern int          _wremove(const uint16_t* path);
extern int*         _errno(void);

/* BUCHAR/1-102. The UCRT's standard streams by index - 0 in, 1 out, 2 error -
 * which is what <stdio.h>'s `stdout` expands to on this target. It is a
 * ucrtbase export, so under the JIT it resolves through the named ucrtbase.dll
 * generator to the same FILE the host's printf thunk writes through: the stream
 * a program's print reaches is the stream this flushes, in both domains. */
extern BucleRtFile* __acrt_iob_func(unsigned index);

/* Seek origins, spelled here so no caller includes <stdio.h> for SEEK_SET. The
 * values are C's and are the same on every target this could reach. */
#define BUCLE_RT_SEEK_SET 0
#define BUCLE_RT_SEEK_CUR 1
#define BUCLE_RT_SEEK_END 2

/* ── the neutral failure vocabulary ────────────────────────────────
 *
 * A raw errno never leaves this block. The doors normalize it into these
 * categories, so the I/O runtime, lowering, and every language's own status
 * enumeration share one vocabulary that names no operating system. Zero is
 * success, as it is in bucle_rt_status.h, and is the only value the compiler
 * hard-codes.
 *
 * HAND-SYNC OBLIGATION. These ordinals are mirrored by each language's surface
 * enumeration - BUCHAR's `io_status` in languages/buchar/sem/buchar_sem.json.
 * Nothing generates one from the other yet, so adding a category here means
 * adding it there in the same position. Appending is safe; reordering is not.
 */
enum {
  BUCLE_IO_OK         = 0,  /* the operation succeeded                        */
  BUCLE_IO_NOT_FOUND  = 1,  /* no such file or directory                      */
  BUCLE_IO_PERMISSION = 2,  /* access denied, or the file is in use           */
  BUCLE_IO_EXISTS     = 3,  /* the path already exists where it must not      */
  BUCLE_IO_CLOSED     = 4,  /* the handle is closed, or its open failed       */
  BUCLE_IO_INVALID    = 5,  /* a bad argument, or a short read where the
                             * transfer was required to be exact              */
  BUCLE_IO_FULL       = 6,  /* no space left on the device                    */
  BUCLE_IO_DEVICE     = 7,  /* any other reported failure of the device       */
  BUCLE_IO_FORMAT     = 8   /* the file was read, and its contents are not
                             * what they claim: a bad magic, a forward
                             * version, a failed checksum, a torn frame, or a
                             * schema the destination cannot accept. Kept
                             * apart from BUCLE_IO_INVALID, which is a fault
                             * in the CALL - a bad argument or a short exact
                             * transfer - because the two ask the program for
                             * opposite responses: fix the code, or go and
                             * look at the file.                              */
};

/* The one place an errno is read, and the one place its values are named.
 *
 * The numbers are C's, and UCRT agrees with them: ENOENT 2, EIO 5, EACCES 13,
 * EEXIST 17, EINVAL 22, EMFILE 24, ENOSPC 28. They are spelled as literals
 * rather than included from <errno.h> for the reason FILE is opaque above -
 * a fragment's include set is exactly three headers, and widening it to reach
 * eight integers would be a poor trade.
 *
 * EMFILE - too many open files - maps to BUCLE_IO_DEVICE rather than to a
 * category of its own. It is a real and diagnosable condition, but a program
 * cannot do anything different about it than about any other exhausted
 * resource, and a category nobody branches on is a category that only makes the
 * vocabulary harder to mirror. */
BUCLE_RT_INLINE int bucle_rt_io_category(void) {
  const int e = *_errno();
  switch (e) {
    case 0:  return BUCLE_IO_OK;
    case 2:  return BUCLE_IO_NOT_FOUND;
    case 13: return BUCLE_IO_PERMISSION;
    case 17: return BUCLE_IO_EXISTS;
    case 22: return BUCLE_IO_INVALID;
    case 28: return BUCLE_IO_FULL;
    default: return BUCLE_IO_DEVICE;
  }
}

/* Clear the errno slot before an operation whose failure will be classified by
 * the door above. Without this a stale value from an unrelated earlier call -
 * the CRT sets errno but never clears it on success - would be read as this
 * operation's cause. */
BUCLE_RT_INLINE void bucle_rt_io_clear_error(void) { *_errno() = 0; }

/* ── a path, as the platform spells it ──────────────────────────────────────
 *
 * BUCHAR/1-95, DG-1-95-E. Every path door converts the runtime's UTF-8 bytes to
 * UTF-16 here, once, and hands the wide form to a wide entry point.
 *
 * THE BUFFER IS ON THE STACK, AND ITS BOUND IS THE PLATFORM'S. Neither a
 * generated executable nor bucle.exe declares itself longPathAware, so every
 * wide path call on this target already refuses a path past MAX_PATH (260
 * units, 248 for a directory being created). 1024 units is four times that, so
 * the bound never refuses a path the platform would have accepted, and keeping
 * the conversion here - where no allocator is reachable - is what lets the
 * file doors keep their UTF-8 signatures for all three I/O fragments. A path
 * that does not fit, and bytes that are not well-formed UTF-8, are refused
 * rather than truncated or replaced: either would name a DIFFERENT file. The
 * refusal is reported through the errno slot as EINVAL, so every caller that
 * already classifies a failed open through bucle_rt_io_category reports
 * BUCLE_IO_INVALID with no change of its own. */
#define BUCLE_RT_PATH_UNITS 1024

/* CP_UTF8, and MB_ERR_INVALID_CHARS: refuse ill-formed input rather than
 * substituting U+FFFD, for the reason above. */
#define BUCLE_RT_PATH_CODEPAGE_UTF8 65001u
#define BUCLE_RT_PATH_STRICT        0x00000008u

/* Declared here as well as in the loader's block below, because the file doors
 * reach it first. C admits the repeated, identical declaration. */
extern int MultiByteToWideChar(uint32_t codepage, uint32_t flags,
                               const char* bytes, int byte_count,
                               uint16_t* wide, int wide_count);

/* UTF-8 `path` into `wide`, which holds BUCLE_RT_PATH_UNITS units, terminator
 * included. Returns 1 on success; 0, with EINVAL in the errno slot, for a null
 * path, ill-formed UTF-8, or a path that does not fit. */
BUCLE_RT_INLINE int bucle_rt_path_widen(const char* path, uint16_t* wide) {
  if (!path ||
      MultiByteToWideChar(BUCLE_RT_PATH_CODEPAGE_UTF8, BUCLE_RT_PATH_STRICT,
                          path, -1, wide, BUCLE_RT_PATH_UNITS) <= 0) {
    *_errno() = 22;
    return 0;
  }
  return 1;
}

/* The four open modes, named for the CRT behaviour each selects rather than for
 * any surface word, and this block is their one definition.
 *
 * BUCLE/RUNTIME-13. They were four bare literals in a switch and eleven more at
 * the call sites of the three I/O fragments, with the meaning carried in a
 * trailing comment - so a renumbering was a silent change of which file opened
 * how, and nothing could compare the ordinal a surface language folds to
 * against the ordinal this door acts on. Naming them is what gives
 * tests/runtime/check_vocabulary_agreement.py something to hold: it pairs each
 * name with the surface spelling of whichever language reaches here and fails
 * on a position that moved. The pairing lives in the checker and in neither
 * tree, which is the point - a language's words must not enter this file (LA1),
 * and an ordinal is meant to be an agreed interface rather than a shared one. */
#define BUCLE_RT_FILE_MODE_READ     0  /* rb  - an existing file, from byte 0 */
#define BUCLE_RT_FILE_MODE_TRUNCATE 1  /* wb  - create or empty, write only   */
#define BUCLE_RT_FILE_MODE_APPEND   2  /* ab  - create or keep, write at end  */
#define BUCLE_RT_FILE_MODE_UPDATE   3  /* r+b - an existing file, read+write  */

/* Open in binary mode, always. Windows text mode translates a newline to CRLF
 * on write and honours 0x1A as end of file on read, either of which silently
 * corrupts a .bud file - and the caller cannot opt into that, because the mode
 * string never leaves this block either. The four spellings above are the four
 * modes a surface `open` selects between; an unrecognized one yields null
 * rather than guessing. */
/* The mode is spelled narrow and widened here, one unit per byte, rather than
 * held as `static const uint16_t` arrays: a function-local static is a named
 * global the program-runtime check refuses as state with no stable name, and
 * a mode string is four ASCII bytes. */
BUCLE_RT_INLINE BucleRtFile* bucle_rt_file_open(const char* path, int mode) {
  const char* narrow = 0;
  uint16_t wide_mode[4];
  uint16_t wide[BUCLE_RT_PATH_UNITS];
  int i = 0;
  switch (mode) {
    case BUCLE_RT_FILE_MODE_READ:     narrow = "rb";  break;
    case BUCLE_RT_FILE_MODE_TRUNCATE: narrow = "wb";  break;
    case BUCLE_RT_FILE_MODE_APPEND:   narrow = "ab";  break;
    case BUCLE_RT_FILE_MODE_UPDATE:   narrow = "r+b"; break;
    default: return 0;
  }
  for (i = 0; narrow[i]; ++i) wide_mode[i] = (uint16_t)narrow[i];
  wide_mode[i] = 0;
  if (!bucle_rt_path_widen(path, wide)) return 0;
  bucle_rt_io_clear_error();
  return _wfopen(wide, wide_mode);
}

BUCLE_RT_INLINE int bucle_rt_file_close(BucleRtFile* stream) {
  bucle_rt_io_clear_error();
  return fclose(stream);
}

/* Both transfers are byte-granular - size 1, count n - so a short result is a
 * byte count and never a partially transferred element. The typed layer above
 * is what decides whether short is acceptable; this door only reports. */
BUCLE_RT_INLINE size_t bucle_rt_file_read(BucleRtFile* stream, void* dst, size_t n) {
  bucle_rt_io_clear_error();
  return fread(dst, 1, n, stream);
}

BUCLE_RT_INLINE size_t bucle_rt_file_write(BucleRtFile* stream, const void* src, size_t n) {
  bucle_rt_io_clear_error();
  return fwrite(src, 1, n, stream);
}

BUCLE_RT_INLINE int bucle_rt_file_flush(BucleRtFile* stream) {
  bucle_rt_io_clear_error();
  return fflush(stream);
}

/* BUCHAR/1-102. Standard output, which every printf door above writes into,
 * pushed to its device now. The result is discarded by the caller: a failed
 * flush of standard output - a reader that closed its pipe - has nobody left
 * to report to. */
BUCLE_RT_INLINE int bucle_rt_stdout_flush(void) {
  return fflush(__acrt_iob_func(1));
}

/* Non-zero when the stream's error indicator is set. Distinct from a short read,
 * which is ordinarily just end of file: a caller separates the two by asking
 * this after a transfer returned less than it wanted. */
BUCLE_RT_INLINE int bucle_rt_file_error(BucleRtFile* stream) {
  return ferror(stream);
}

/* 64-bit seek and tell, always. fseek/ftell take a 32-bit long on this target,
 * and simulation output routinely exceeds 2 GB - which is the workload the whole
 * I/O campaign exists for, so the narrow pair has no caller here and no door. */
BUCLE_RT_INLINE int bucle_rt_file_seek(BucleRtFile* stream, int64_t offset, int origin) {
  bucle_rt_io_clear_error();
  return _fseeki64(stream, offset, origin);
}

/* Reading the position is the one door that could NOT be spelled the obvious
 * way, and the reason is worth keeping.
 *
 * `_ftelli64` is the CRT's own 64-bit tell, it is present in the sysroot's
 * import library, and an `--emit exe` program that calls it is correct. Under
 * the JIT it SEGFAULTS: the compiler executable carries only `__imp__ftelli64`,
 * an import-table slot rather than callable code, and the process-symbol search
 * hands the JIT that slot's address to call. A host thunk in jit.cpp did not
 * displace it, and mingw-w64's `ftello64` is worse - a libmingwex static that
 * does not resolve under the JIT at all.
 *
 * `fgetpos` sidesteps all of it. It is a genuine ucrtbase export AND a real
 * definition in libmsvcrt.a, it reports through a pointer out-parameter rather
 * than a 64-bit return, and fpos_t on this target is a signed 64-bit byte
 * offset - so it answers exactly the question _ftelli64 does. It is also the
 * more portable spelling, being ISO C rather than an MSVC extension.
 *
 * `_fseeki64` keeps its own door below: it is unaffected, verified working under
 * both execution modes, and expresses an absolute seek that fsetpos cannot. */
BUCLE_RT_INLINE int64_t bucle_rt_file_tell(BucleRtFile* stream) {
  bucle_rt_io_clear_error();
  int64_t at = -1;
  if (fgetpos(stream, &at) != 0) return -1;
  return at;
}

BUCLE_RT_INLINE int bucle_rt_file_remove(const char* path) {
  uint16_t wide[BUCLE_RT_PATH_UNITS];
  if (!bucle_rt_path_widen(path, wide)) return -1;
  bucle_rt_io_clear_error();
  return _wremove(wide);
}

/* ── process environment ────────────────────────────────────────────────────
 *
 * BUCHAR/7-2D. One door, for one job: reading DEPLOYMENT CONFIGURATION - where
 * an optional provider pack was installed - which is a property of the machine
 * a program was installed on rather than of what the program computes.
 *
 * The narrowness is the design. This is emphatically not a general environment
 * facility, no language surface reaches it, and nothing in a compiled program's
 * numerical behaviour depends on it: a variable that is absent, empty or wrong
 * leaves the program on its built-in solvers, which is the same answer it gives
 * on a machine that never heard of a provider. That is what separates it from
 * the ambient reads the provider policy refuses by name - %PATH% and the
 * registry - where the danger is a DIFFERENT LIBRARY being loaded because the
 * environment happened to be arranged a certain way. Here the variable names
 * one absolute file and nothing is searched.
 *
 * The returned pointer is the C runtime's own, valid until the environment is
 * next modified, which no BUCLE code does. A caller that keeps the value past
 * its own call copies it.
 *
 * Reading it per call rather than caching it is deliberate (DG-1-18-D): a
 * static holding the first answer would be process-wide state, and the whole
 * point of the loader beneath this is that every result of a call is returned
 * by that call. */
BUCLE_RT_INLINE const char* bucle_rt_env(const char* name) {
  return getenv(name);
}

/* ── dynamic libraries ──────────────────────────────────────────────────────
 *
 * BUCLE/DYNLOAD-1, and the `── files ──` block's shape applied a second time.
 * Every operating-system call the loader makes goes through a door here;
 * bucle_dynlib_rt.c names no platform entry point at all, and a future Linux or
 * macOS backend replaces this section - the eight declarations, the constants,
 * and the nine doors - and nothing else.
 *
 * These are NOT the C runtime. The section sits in this header because the
 * header is the platform door rather than only the CRT door: BUCLE/TOOLCHAIN's
 * property is that swapping the platform rewrites one file, and a loader
 * declaring LoadLibraryExW in its own .c would break that for the sake of a
 * distinction no caller can observe. check_runtime_fragments.py states the
 * resulting surface separately from ALLOWED_CRT for the same reason: one door,
 * two hosts.
 *
 * WHY NOT <windows.h>. The same answer the CRT surface gives, doubled. It would
 * widen the emitted surface past what is declared here, and it would drag in
 * MAX_PATH, HMODULE and the whole BOOL/DWORD vocabulary that the runtime then
 * has to keep out of its own types. Every parameter below is spelled in
 * fixed-width C: a DWORD is 32-bit unsigned and a BOOL is a plain `int` on
 * every Windows ABI, so these declarations are exact rather than approximate.
 *
 * `BucleRtModule` stands in for `HMODULE` exactly as `BucleRtFile` stands in
 * for `FILE`. C has no name mangling, so the pointer type never reaches the
 * linker; only this translation unit's consistency depends on it.
 *
 * All eight resolve under the JIT by ordinary process search - kernel32.dll is
 * mapped into every Windows process before any BUCLE code runs - and link ahead
 * of time because `kernel32` is already in the target sysroot's defaultLibs.
 * Neither needed a change for this phase, and both were measured rather than
 * assumed. Unlike the CRT surface above, the search is a safe answer here and
 * BUCLE/RUNTIME-11 left it alone: no second module in the process exports these,
 * so there is nothing for a load order to choose between.
 */

typedef struct BucleRtModule BucleRtModule;

extern BucleRtModule* LoadLibraryExW(const uint16_t* path, void* reserved,
                                     uint32_t flags);
extern void*          GetProcAddress(BucleRtModule* module, const char* name);
extern int            FreeLibrary(BucleRtModule* module);
extern int            GetModuleHandleExW(uint32_t flags, const uint16_t* name,
                                         BucleRtModule** module);
extern uint32_t       GetLastError(void);
extern int            MultiByteToWideChar(uint32_t codepage, uint32_t flags,
                                          const char* bytes, int byte_count,
                                          uint16_t* wide, int wide_count);
extern int            WideCharToMultiByte(uint32_t codepage, uint32_t flags,
                                          const uint16_t* wide, int wide_count,
                                          char* bytes, int byte_count,
                                          const char* fallback,
                                          int* used_fallback);
extern uint32_t       GetModuleFileNameW(BucleRtModule* module, uint16_t* path,
                                         uint32_t units);

/* The safe dependent-library search, and the whole reason the loader is a
 * mechanism rather than one LoadLibrary call at a call site.
 *
 * LOAD_LIBRARY_SEARCH_DEFAULT_DIRS (0x1000) restricts the search for whatever
 * the named library itself imports to the application directory, System32, and
 * directories a program added deliberately with AddDllDirectory. It excludes
 * the CURRENT WORKING DIRECTORY and %PATH%, which is the property that matters:
 * a dependent DLL picked up from the directory the user happened to be in is a
 * preloading vector, and one picked up from %PATH% makes a program's behaviour
 * depend on an environment variable nobody audited.
 *
 * LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR (0x0100) adds back the one directory that
 * should be searched: the loaded library's own. A provider pack ships its
 * dependencies beside itself, so this is what lets it resolve them while none
 * of the above is reachable.
 *
 * Both flags require an absolute path, which bucle_dynlib_open enforces before
 * it ever reaches this door - so the requirement is checked rather than
 * documented.
 */
#define BUCLE_RT_LIB_SEARCH_SAFE 0x00001100u

/* GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS. The second argument is then an
 * address inside the module rather than a name, and an HMODULE *is* the base
 * address of the mapped image, so a module's own handle is such an address.
 * Without GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT (0x2) the call
 * increments the reference count, which is the retain this door is for. */
#define BUCLE_RT_LIB_FROM_ADDRESS 0x00000004u

/* CP_UTF8. Every path the runtime holds is UTF-8 bytes and the loader's entry
 * point is the wide form, so exactly one conversion happens per open. */
#define BUCLE_RT_LIB_CODEPAGE_UTF8 65001u

/* ── the platform loader failure vocabulary ─────────────────────────────────
 *
 * A raw operating-system error code never decides anything above this block.
 * The door normalizes it into these categories, so the loader, its callers and
 * every language's own reporting share one vocabulary that names no operating
 * system - the same discipline BUCLE_IO_* follows for errno. Zero is success.
 *
 * The numeric code is not discarded: every entry point hands it back through an
 * `os_error` out-parameter, because the category answers "what kind of failure"
 * and only the platform's own number answers "which one".
 *
 * No text is formatted here. FormatMessage was weighed and declined: the
 * Windows message for the case that actually matters - a library that is
 * present but whose dependency is not - is the same "The specified module could
 * not be found." as for an absent library, so it distinguishes nothing the
 * category does not, and it would put a second character-encoding conversion on
 * a failure path.
 */
enum {
  BUCLE_DL_OK           = 0,  /* the operation succeeded                     */
  BUCLE_DL_INVALID      = 1,  /* the request was wrong: a null or empty      */
                              /* argument, a path that is not absolute, or   */
                              /* one too long to convert                     */
  BUCLE_DL_NOT_FOUND    = 2,  /* the library, or something it imports, is    */
                              /* not there                                   */
  BUCLE_DL_NOT_LOADABLE = 3,  /* it is there and the loader refused it:      */
                              /* wrong machine, malformed image, or its      */
                              /* initialization failed                       */
  BUCLE_DL_NO_SYMBOL    = 4,  /* the module loaded and exports no such name  */
  BUCLE_DL_PLATFORM     = 5   /* anything else; read os_error                */
};

/* The Windows status codes this block reads. Spelled here so no caller includes
 * <winerror.h>, exactly as the seek origins above are spelled so no caller
 * includes <stdio.h>. */
#define BUCLE_RT_LIB_E_FILE_NOT_FOUND  2u
#define BUCLE_RT_LIB_E_PATH_NOT_FOUND  3u
#define BUCLE_RT_LIB_E_INVALID_NAME    123u
#define BUCLE_RT_LIB_E_MOD_NOT_FOUND   126u
#define BUCLE_RT_LIB_E_PROC_NOT_FOUND  127u
#define BUCLE_RT_LIB_E_BAD_EXE_FORMAT  193u
#define BUCLE_RT_LIB_E_FILENAME_EXCED  206u
#define BUCLE_RT_LIB_E_NOACCESS        998u
#define BUCLE_RT_LIB_E_DLL_INIT_FAILED 1114u
#define BUCLE_RT_LIB_E_DLL_NOT_FOUND   1157u

/* Normalize a failure the platform has already reported. Never returns OK: it
 * is reached only once a call has failed, and a platform that failed while
 * leaving its last error at zero is still a failure - BUCLE_DL_PLATFORM with an
 * os_error of 0 is exactly that state, stated rather than hidden. */
BUCLE_RT_INLINE int32_t bucle_rt_lib_category(uint32_t os_error) {
  switch (os_error) {
    case BUCLE_RT_LIB_E_FILE_NOT_FOUND:
    case BUCLE_RT_LIB_E_PATH_NOT_FOUND:
    case BUCLE_RT_LIB_E_MOD_NOT_FOUND:
    case BUCLE_RT_LIB_E_DLL_NOT_FOUND:
      return BUCLE_DL_NOT_FOUND;
    case BUCLE_RT_LIB_E_INVALID_NAME:
    case BUCLE_RT_LIB_E_FILENAME_EXCED:
      return BUCLE_DL_INVALID;
    case BUCLE_RT_LIB_E_BAD_EXE_FORMAT:
    case BUCLE_RT_LIB_E_NOACCESS:
    case BUCLE_RT_LIB_E_DLL_INIT_FAILED:
      return BUCLE_DL_NOT_LOADABLE;
    case BUCLE_RT_LIB_E_PROC_NOT_FOUND:
      return BUCLE_DL_NO_SYMBOL;
    default:
      return BUCLE_DL_PLATFORM;
  }
}

BUCLE_RT_INLINE uint32_t bucle_rt_lib_error(void) { return GetLastError(); }

/* UTF-8 bytes to UTF-16 code units, NUL terminated, into a caller buffer.
 * Returns the number of code units written including the terminator, or zero
 * when the text does not fit or is not well-formed UTF-8. Passing -1 as the
 * byte count is how this interface asks for a NUL-terminated input and gets a
 * NUL-terminated output. */
BUCLE_RT_INLINE int32_t bucle_rt_lib_widen(const char* text, uint16_t* wide,
                                           int32_t wide_count) {
  return (int32_t)MultiByteToWideChar(BUCLE_RT_LIB_CODEPAGE_UTF8, 0, text, -1,
                                      wide, (int)wide_count);
}

/* The inverse, for the one direction BUCHAR/7-2D added: a path the platform
 * hands back wide, which the rest of the runtime holds as UTF-8 bytes. Returns
 * the number of bytes written including the terminator, or zero when the text
 * does not fit.
 *
 * The two trailing arguments of WideCharToMultiByte are null because CP_UTF8
 * REQUIRES them to be: UTF-8 can encode every code point, so there is no
 * unconvertible character and no fallback to supply, and passing one makes the
 * call fail with an invalid-parameter code. */
BUCLE_RT_INLINE int32_t bucle_rt_lib_narrow(const uint16_t* wide, char* text,
                                            int32_t byte_count) {
  return (int32_t)WideCharToMultiByte(BUCLE_RT_LIB_CODEPAGE_UTF8, 0, wide, -1,
                                      text, (int)byte_count, 0, 0);
}

/* The absolute path of the running executable, wide, NUL terminated. Returns
 * the number of code units written excluding the terminator, or zero on
 * failure - including the case where the path did not fit, which Windows
 * reports by filling the buffer, truncating, and setting ERROR_INSUFFICIENT_
 * BUFFER while still returning `units`. Comparing against `units` is what turns
 * that into a failure rather than a silently truncated path naming a different
 * directory.
 *
 * A null module handle means the executable of the current process, which is
 * exactly the anchor an application-local provider pack is relative to.
 *
 * Under the JIT the current process is the COMPILER, so the anchor is then the
 * compiler's own directory. That is worth stating plainly rather than leaving a
 * reader to discover it: a GENERATED executable can never reach the compiler
 * installation, which is the property BUCHAR/7-2D's discovery policy requires
 * and tests, but a `bucle run` anchors on `bucle.exe`. No pack is installed
 * there and none should be; the supported channel for a JIT run is the
 * configured absolute path. */
BUCLE_RT_INLINE int32_t bucle_rt_lib_executable_path(uint16_t* path,
                                                     int32_t units) {
  const uint32_t written = GetModuleFileNameW(0, path, (uint32_t)units);
  if (written == 0 || written >= (uint32_t)units) return 0;
  return (int32_t)written;
}

/* Map an absolute UTF-16 path under the safe search above. Null on failure,
 * with the reason in bucle_rt_lib_error(). */
BUCLE_RT_INLINE void* bucle_rt_lib_open(const uint16_t* path) {
  return (void*)LoadLibraryExW(path, 0, BUCLE_RT_LIB_SEARCH_SAFE);
}

BUCLE_RT_INLINE void* bucle_rt_lib_symbol(void* module, const char* name) {
  return GetProcAddress((BucleRtModule*)module, name);
}

/* One more reference on an already-mapped module. Non-zero on success, and
 * `*retained` is the same handle - that identity is what makes a caller's
 * retain-then-close pair balance against the open it shares. */
BUCLE_RT_INLINE int bucle_rt_lib_retain(void* module, void** retained) {
  BucleRtModule* out = 0;
  const int ok = GetModuleHandleExW(BUCLE_RT_LIB_FROM_ADDRESS,
                                    (const uint16_t*)module, &out);
  *retained = ok ? (void*)out : 0;
  return ok;
}

/* Drop one reference. Non-zero on success; the module is unmapped when the last
 * reference goes. */
BUCLE_RT_INLINE int bucle_rt_lib_close(void* module) {
  return FreeLibrary((BucleRtModule*)module);
}

/* ── directories, names and the environment ────────────────────────────────
 *
 * BUCHAR/1-95, and the operating system's door rather than the C runtime's, for
 * the loader's and the clocks' reason: swapping the platform rewrites this file
 * and nothing else. A program that writes a run - a folder made as
 * `<id>.partial`, renamed when complete, with a manifest - reached every one of
 * these through `cmd.exe` before, which made it a Windows program by
 * construction rather than by target.
 *
 * WHY THE WIN32 ENTRY POINTS AND NOT THE CRT. The UCRT has `_wmkdir`,
 * `_wrename`, `_wstat64` and `_wfindfirst64`, and each was weighed. `_wrename`
 * states nothing about an existing target, `_wstat64`'s struct would be a
 * layout this header has to restate, and `_wfindfirst64` is a second search API
 * over the same kernel call. The kernel32 forms are what each of those wraps;
 * they take no struct but WIN32_FIND_DATAW, they report through GetLastError -
 * which the loader already declares - and, as for every name in the loader's
 * and the clocks' blocks, they link ahead of time because kernel32 is in the
 * target sysroot's defaultLibs and resolve under the JIT by process search
 * because only kernel32.dll exports them.
 *
 * EVERY PATH IS WIDENED BY bucle_rt_path_widen, the one conversion the file
 * doors use, so a directory made here and a file opened in it name the same
 * thing (DG-1-95-E).
 *
 * WHY NOT <windows.h>. The loader's answer: these declarations are spelled in
 * fixed-width C, and a DWORD is 32-bit unsigned and a BOOL a plain `int` on
 * every Windows ABI, so they are exact rather than approximate. A HANDLE is a
 * pointer, and INVALID_HANDLE_VALUE is all bits set.
 */

extern uint32_t GetFileAttributesW(const uint16_t* path);
extern int      CreateDirectoryW(const uint16_t* path, void* security);
extern int      MoveFileExW(const uint16_t* from, const uint16_t* to,
                            uint32_t flags);
extern void*    FindFirstFileW(const uint16_t* pattern, void* data);
extern int      FindNextFileW(void* search, void* data);
extern int      FindClose(void* search);
extern uint32_t GetEnvironmentVariableW(const uint16_t* name, uint16_t* value,
                                        uint32_t units);

/* GetFileAttributesW's failure answer, and the one attribute bit read. */
#define BUCLE_RT_ATTRIBUTES_NONE 0xFFFFFFFFu
#define BUCLE_RT_ATTRIBUTE_DIR   0x00000010u

/* WIN32_FIND_DATAW, spelled in fixed-width C: three FILETIMEs are six DWORDs,
 * and the name is MAX_PATH units. 592 bytes, which the assertion pins - a
 * layout this header restates is a layout it must be held to. Only the
 * attributes and the name are read. */
typedef struct BucleRtFindData {
  uint32_t attributes;
  uint32_t times[6];
  uint32_t size_high;
  uint32_t size_low;
  uint32_t reserved0;
  uint32_t reserved1;
  uint16_t name[260];
  uint16_t alternate[14];
} BucleRtFindData;
_Static_assert(sizeof(BucleRtFindData) == 592, "WIN32_FIND_DATAW is 592 bytes");

#define BUCLE_RT_FIND_INVALID ((void*)(intptr_t)-1)

/* A Win32 error code, normalized into the BUCLE_IO_* categories, as
 * bucle_rt_io_category does for errno. The codes are the platform's own and
 * are spelled as literals for the reason errno's are.
 *
 *   2 FILE_NOT_FOUND, 3 PATH_NOT_FOUND, 15 INVALID_DRIVE, 53 BAD_NETPATH,
 *   67 BAD_NET_NAME                                         -> not found
 *   5 ACCESS_DENIED, 19 WRITE_PROTECT, 32 SHARING_VIOLATION,
 *   33 LOCK_VIOLATION                                       -> permission
 *   80 FILE_EXISTS, 183 ALREADY_EXISTS                      -> exists
 *   17 NOT_SAME_DEVICE, 87 INVALID_PARAMETER, 123 INVALID_NAME,
 *   206 FILENAME_EXCED_RANGE, 267 DIRECTORY                 -> invalid
 *   39 HANDLE_DISK_FULL, 112 DISK_FULL                      -> full
 *
 * NOT_SAME_DEVICE is a fault in the CALL: a rename that would cross volumes is
 * refused rather than turned into a copy, because a copy is not atomic and the
 * atomic finish of a run is the reason the operation exists. Everything not
 * named is a failure of the device. */
BUCLE_RT_INLINE int bucle_rt_os_io_category(uint32_t code) {
  switch (code) {
    case 0:
      return BUCLE_IO_OK;
    case 2: case 3: case 15: case 53: case 67:
      return BUCLE_IO_NOT_FOUND;
    case 5: case 19: case 32: case 33:
      return BUCLE_IO_PERMISSION;
    case 80: case 183:
      return BUCLE_IO_EXISTS;
    case 17: case 87: case 123: case 206: case 267:
      return BUCLE_IO_INVALID;
    case 39: case 112:
      return BUCLE_IO_FULL;
    default:
      return BUCLE_IO_DEVICE;
  }
}

/* The attributes of `path`, or BUCLE_RT_ATTRIBUTES_NONE when there is nothing
 * there, the path cannot be converted, or the platform will not say. One call
 * answers `exists`, `isdir` and `isfile`, and none of the three opens anything:
 * a file that exists and cannot be read still exists (DG-1-95-A). */
BUCLE_RT_INLINE uint32_t bucle_rt_path_attributes(const char* path) {
  uint16_t wide[BUCLE_RT_PATH_UNITS];
  if (!bucle_rt_path_widen(path, wide)) return BUCLE_RT_ATTRIBUTES_NONE;
  return GetFileAttributesW(wide);
}

/* Create one directory, whose parent must exist. Returns a BUCLE_IO_*
 * category; a path that already exists, as anything, is BUCLE_IO_EXISTS. */
BUCLE_RT_INLINE int bucle_rt_dir_create(const char* path) {
  uint16_t wide[BUCLE_RT_PATH_UNITS];
  if (!bucle_rt_path_widen(path, wide)) return BUCLE_IO_INVALID;
  if (CreateDirectoryW(wide, 0)) return BUCLE_IO_OK;
  return bucle_rt_os_io_category(GetLastError());
}

/* Rename a file or a directory, on one volume, refusing an existing target.
 *
 * Flags zero, and each absent flag is a decision. Without
 * MOVEFILE_REPLACE_EXISTING an existing `to` is ERROR_ALREADY_EXISTS, so a
 * finished run can never overwrite another (DG-1-95-B). Without
 * MOVEFILE_COPY_ALLOWED a rename across volumes is ERROR_NOT_SAME_DEVICE
 * rather than a copy and a delete, which is what keeps it atomic. */
BUCLE_RT_INLINE int bucle_rt_path_rename(const char* from, const char* to) {
  uint16_t wide_from[BUCLE_RT_PATH_UNITS];
  uint16_t wide_to[BUCLE_RT_PATH_UNITS];
  if (!bucle_rt_path_widen(from, wide_from)) return BUCLE_IO_INVALID;
  if (!bucle_rt_path_widen(to, wide_to)) return BUCLE_IO_INVALID;
  if (MoveFileExW(wide_from, wide_to, 0u)) return BUCLE_IO_OK;
  return bucle_rt_os_io_category(GetLastError());
}

/* Open a listing of the directory `path`. The pattern is the path, one
 * separator unless it already ends in one or in a drive colon, and `*`.
 * Returns the search, or BUCLE_RT_FIND_INVALID with `*why` set; the first entry
 * is already in `data`. An empty directory still yields `.` and `..`, which the
 * caller skips. */
BUCLE_RT_INLINE void* bucle_rt_dir_first(const char* path,
                                         BucleRtFindData* data, int* why) {
  uint16_t pattern[BUCLE_RT_PATH_UNITS];
  int32_t n = 0;
  void* search = 0;
  if (!bucle_rt_path_widen(path, pattern)) {
    *why = BUCLE_IO_INVALID;
    return BUCLE_RT_FIND_INVALID;
  }
  while (pattern[n]) ++n;
  if (n + 3 > BUCLE_RT_PATH_UNITS) {
    *why = BUCLE_IO_INVALID;
    return BUCLE_RT_FIND_INVALID;
  }
  if (n > 0 && pattern[n - 1] != '\\' && pattern[n - 1] != '/' &&
      pattern[n - 1] != ':')
    pattern[n++] = '\\';
  pattern[n++] = '*';
  pattern[n] = 0;
  search = FindFirstFileW(pattern, data);
  *why = (search == BUCLE_RT_FIND_INVALID)
             ? bucle_rt_os_io_category(GetLastError())
             : BUCLE_IO_OK;
  return search;
}

/* The next entry into `data`: 1 when there was one, 0 at the end with `*why`
 * BUCLE_IO_OK, and 0 with `*why` set when the listing failed part way. 18 is
 * ERROR_NO_MORE_FILES, the end rather than a failure. */
BUCLE_RT_INLINE int bucle_rt_dir_next(void* search, BucleRtFindData* data,
                                      int* why) {
  uint32_t code = 0;
  if (FindNextFileW(search, data)) return 1;
  code = GetLastError();
  *why = (code == 18u) ? BUCLE_IO_OK : bucle_rt_os_io_category(code);
  return 0;
}

BUCLE_RT_INLINE void bucle_rt_dir_close(void* search) {
  (void)FindClose(search);
}

/* UTF-16 to UTF-8 for a name the platform handed back: `units` code units into
 * `text` of `capacity` bytes, WITHOUT a terminator; with a null buffer and zero
 * capacity, the bytes needed. Zero units is zero bytes. */
BUCLE_RT_INLINE int32_t bucle_rt_name_utf8(const uint16_t* wide, int32_t units,
                                           char* text, int32_t capacity) {
  if (units <= 0) return 0;
  return (int32_t)WideCharToMultiByte(BUCLE_RT_PATH_CODEPAGE_UTF8, 0, wide,
                                      units, text, capacity, 0, 0);
}

/* The value of environment variable `name`, as UTF-16 into `value` of `units`
 * units, terminator included.
 *
 * GetEnvironmentVariableW's three answers are kept apart by its return: the
 * units written EXCLUDING the terminator when the value fit, the units needed
 * INCLUDING it when it did not, and zero for a variable that is unset or empty.
 * Unset and empty are one answer here, deliberately: the surface spells both as
 * the empty string, as it spells a missing command-line argument.
 *
 * This is NOT bucle_rt_env, BUCHAR/7-2D's door. That one reads deployment
 * configuration through the narrow CRT, has no language surface, and says so;
 * this one is the surface a program reads its environment through, and it is
 * wide for DG-1-95-E's reason. A name that cannot be converted reads as unset. */
BUCLE_RT_INLINE uint32_t bucle_rt_env_wide(const char* name, uint16_t* value,
                                           uint32_t units) {
  uint16_t wide[BUCLE_RT_PATH_UNITS];
  if (!bucle_rt_path_widen(name, wide)) return 0;
  return GetEnvironmentVariableW(wide, value, units);
}

/* ── clocks ─────────────────────────────────────────────────────────────────
 *
 * BUCLE/RUNTIME-10, and the second block here that is the OPERATING SYSTEM's
 * door rather than the C runtime's. It sits in this header for the reason the
 * loader's block does: BUCLE/TOOLCHAIN's property is that swapping the platform
 * rewrites one file, and a fragment declaring QueryPerformanceCounter in its own
 * .c would break that for a distinction no caller can observe. A future Linux or
 * macOS backend replaces these three declarations and the three doors over them
 * - clock_gettime(CLOCK_MONOTONIC) and CLOCK_REALTIME - and nothing else.
 *
 * WHY THREE AND NOT ONE. They answer three different questions and are not
 * substitutes for each other. The monotonic clock answers "how long did that
 * take"; it never moves backwards and no clock adjustment touches it. The cycle
 * counter answers "how many cycles did that take", which is a different question
 * whenever the core's frequency is not fixed. The wall clock answers "what time
 * is it", which is the only one of the three that can jump - NTP and DST move
 * it, so it must never be subtracted from itself to measure anything.
 *
 * A fourth was weighed and declined. GetProcessTimes reports CPU actually
 * consumed, which is the honest number for a descheduled process, but its
 * granularity is the scheduler quantum - about 15 ms. Offering it beside a door
 * whose granularity is 100 ns would invite it to be read as an equal, and
 * nothing has asked for it.
 *
 * WHY NOT <windows.h>, and WHY NOT <time.h>. The same answer the CRT surface
 * gives. Including either would widen the emitted surface past what is declared
 * here, and <time.h> would additionally drag in time_t, whose width is a
 * platform argument this runtime has no reason to have. Every parameter below is
 * spelled in fixed-width C: a LARGE_INTEGER is a 64-bit signed integer and a
 * FILETIME is a pair of 32-bit words that Windows itself documents as a 64-bit
 * count, so these declarations are exact rather than approximate.
 *
 * All three are kernel32 exports, so they link ahead of time - kernel32 is in
 * the target sysroot's defaultLibs - and resolve under the JIT by ordinary
 * process search, because kernel32.dll is mapped into every Windows process
 * before any BUCLE code runs and no other module exports these. That is
 * DYNLOAD-1's finding applied again rather than assumed: it was measured for
 * this phase too, and --check-runtime-fragments is the standing gate - which
 * since BUCLE/RUNTIME-11 states kernel32.dll by name rather than trusting the
 * search to reach it.
 *
 * The cycle counter needs none of that. __builtin_readcyclecounter is an LLVM
 * intrinsic that becomes a single rdtsc, so it names no symbol at all - no CRT
 * surface, no platform surface, and nothing for the JIT to resolve. It is the
 * cheapest door in this header and the one with the most caveats attached; both
 * facts are stated at its own door below.
 */

extern int  QueryPerformanceCounter(int64_t* count);
extern int  QueryPerformanceFrequency(int64_t* frequency);
extern void GetSystemTimePreciseAsFileTime(uint64_t* file_time);

/* Hundred-nanosecond intervals between 1601-01-01 and 1970-01-01, which is the
 * whole of the difference between a Windows FILETIME and a Unix epoch. Spelled
 * here so no caller reaches for a platform header to rebase a timestamp. */
#define BUCLE_RT_FILETIME_UNIX_EPOCH 116444736000000000ULL

/* Hundred-nanosecond intervals per millisecond. */
#define BUCLE_RT_FILETIME_PER_MS 10000ULL

/* Seconds on a monotonic clock, with NO epoch of its own.
 *
 * The value is time since the machine booted, straight from the counter divided
 * by its frequency. DIFFERENCES ARE MEANINGFUL AND THE ABSOLUTE VALUE IS NOT,
 * and that is a decision rather than an omission: anchoring the clock at its
 * first call would need a static holding that first answer, which is exactly the
 * process-wide state DG-1-18-D refused for the environment door on the principle
 * that every result of a call is returned by that call.
 *
 * Refusing it costs nothing measurable. Binary64 at seconds-since-boot magnitude
 * carries a ulp around a tenth of a nanosecond, against a counter whose measured
 * step is 100 ns - so the arithmetic here is three orders of magnitude finer than
 * the thing it is reporting, and an anchored clock would be no more precise.
 *
 * The frequency is read per call rather than cached, for the same reason and at
 * no cost: it is fixed for the life of the system, so the read is a load from a
 * page the kernel shares with every process.
 *
 * Neither call can fail on any Windows version this toolchain targets - the
 * counter has been guaranteed present since Windows XP - so there is no failure
 * channel here to report through. A frequency of zero would be a platform in a
 * state no program could continue from; it is tested anyway, and yields zero
 * rather than a division that traps. */
BUCLE_RT_INLINE double bucle_rt_monotonic_seconds(void) {
  int64_t count = 0;
  int64_t frequency = 0;
  QueryPerformanceCounter(&count);
  QueryPerformanceFrequency(&frequency);
  if (frequency == 0) return 0.0;
  return (double)count / (double)frequency;
}

/* The processor's cycle counter, raw.
 *
 * One rdtsc, no symbol, no call. The caveats are the reason a caller should
 * usually prefer the monotonic clock above, and they are properties of the
 * instruction rather than of this door:
 *
 *   - IT IS NOT TIME. On a core whose frequency varies, a cycle is not a fixed
 *     duration. Modern x86 implements an INVARIANT TSC that ticks at a constant
 *     rate regardless of the core's actual frequency, which makes the counter
 *     usable as a clock and simultaneously makes it a poor cycle counter - the
 *     number is neither reliably cycles nor reliably seconds. Use it to compare
 *     two runs of the same code on the same machine, not to compute a rate.
 *   - IT IS NOT SERIALIZING. The instruction may be reordered against the work
 *     it brackets, so a single short measurement carries tens of cycles of
 *     out-of-order slop. A serializing form was declined: it would cost more
 *     than it measures for any interval worth measuring.
 *
 * The counter is unsigned in the hardware and returned signed here, because
 * every language surface above this is a signed 64-bit integer. At 3 GHz the
 * sign bit is 97 years away, so the conversion is exact for any uptime a machine
 * will see. */
BUCLE_RT_INLINE int64_t bucle_rt_cycles(void) {
  return (int64_t)__builtin_readcyclecounter();
}

/* Milliseconds since the Unix epoch, from the wall clock.
 *
 * THIS ONE JUMPS. It is the calendar, so a clock adjustment - NTP stepping the
 * machine, a daylight-saving transition on a system whose clock is local - moves
 * it forwards or backwards. Subtracting two readings to measure a duration is
 * therefore a defect wearing the shape of a measurement; that is what the
 * monotonic door above exists for.
 *
 * `Precise` is the point of the entry point chosen. GetSystemTimeAsFileTime is
 * updated on the timer tick, so it advances in steps of about 15 ms - it would
 * report a millisecond field that is wrong most of the time. The Precise form is
 * interpolated against the same counter the monotonic door reads, and delivers
 * the full 100 ns resolution the FILETIME format can express.
 *
 * The division truncates toward zero, which for a count of intervals since 1970
 * is truncation toward the past. That is the conventional reading of a
 * millisecond timestamp and matches every other epoch-milliseconds clock a
 * caller is likely to compare against. */
BUCLE_RT_INLINE int64_t bucle_rt_unix_ms(void) {
  uint64_t file_time = 0;
  GetSystemTimePreciseAsFileTime(&file_time);
  if (file_time < BUCLE_RT_FILETIME_UNIX_EPOCH) return 0;
  return (int64_t)((file_time - BUCLE_RT_FILETIME_UNIX_EPOCH)
                   / BUCLE_RT_FILETIME_PER_MS);
}

/* The calendar, read once and given twice: as UTC and as local time.
 *
 * BUCHAR/1-95. A run's manifest records when it ran, and a reader of it wants
 * the local wall clock AND the offset that makes it an instant - which is what
 * ISO 8601 with an offset states, and what unix_ms alone cannot: it is UTC, and
 * the zone was nowhere to be had.
 *
 * ONE READING, TWO CONVERSIONS. The UTC fields and the local fields come from
 * the same FILETIME, so their difference is exactly the offset in force at that
 * instant - daylight saving included - and the two can never disagree by the
 * tick that separating them into two clock reads would cost.
 * SystemTimeToTzSpecificLocalTime with a null zone converts through the zone
 * the machine is set to, which is the reading of "local" a person at the
 * machine shares.
 *
 * Both entry points are kernel32 exports, so this door is in the clocks' own
 * position: linked through defaultLibs, resolved under the JIT by process
 * search. SYSTEMTIME is eight WORDs, spelled as eight uint16_t; FILETIME is the
 * 64-bit count the precise wall clock already reads.
 *
 * Returns 1, or 0 when either conversion refuses - which neither does for any
 * instant after 1601, so the caller's fallback is a formality it must still
 * have. */
typedef struct BucleRtCalendar {
  uint16_t year;
  uint16_t month;
  uint16_t weekday;
  uint16_t day;
  uint16_t hour;
  uint16_t minute;
  uint16_t second;
  uint16_t millisecond;
} BucleRtCalendar;

extern int FileTimeToSystemTime(const uint64_t* file_time,
                                BucleRtCalendar* system_time);
extern int SystemTimeToTzSpecificLocalTime(const void* zone,
                                           const BucleRtCalendar* utc,
                                           BucleRtCalendar* local);

BUCLE_RT_INLINE int bucle_rt_calendar_now(BucleRtCalendar* utc,
                                          BucleRtCalendar* local) {
  uint64_t file_time = 0;
  GetSystemTimePreciseAsFileTime(&file_time);
  if (!FileTimeToSystemTime(&file_time, utc)) return 0;
  return SystemTimeToTzSpecificLocalTime(0, utc, local) != 0;
}

/* ── loopback sockets ───────────────────────────────────────────────────────
 *
 * BUCLE/NETWORKING, and the fourth block here that is the operating system's
 * door rather than the C runtime's. It sits in this header for the reason the
 * loader's block and the clocks' do: BUCLE/TOOLCHAIN's property is that
 * swapping the platform rewrites one file, and a fragment declaring WSAStartup
 * in its own .c would break that for a distinction no caller can observe. A
 * future Linux or macOS backend replaces these thirteen declarations, the
 * constants, the BUCLE_NET_* vocabulary and the doors over them - socket, bind,
 * listen, accept, recv, send, close and fcntl, with no initialisation pair to
 * write at all - and nothing else.
 *
 * LOOPBACK ONLY, AND THAT IS THE DESIGN. Every bind below is 127.0.0.1, and
 * there is no parameter that could ask for another interface. A numerical
 * program should not be able to become a network service on a shared machine,
 * and a door that is not there cannot be opened by accident. It also keeps
 * Windows Firewall silent, which is what lets check_clean_machine.py stay quiet
 * about a suite that now opens sockets.
 *
 * NON-BLOCKING IN PRACTICE (DG-NET-B, option B1). The runtime has no threads
 * and is not acquiring any, so a blocking accept would stop a solve between
 * steps waiting for a browser. bucle_net_listen sets the listener non-blocking
 * before it returns and bucle_net_accept sets the accepted socket the same way,
 * so a caller's loop is `step(); serve_poll();` and nothing more. The mode door
 * is exposed rather than hidden because a mode that cannot be observed cannot
 * be tested.
 *
 * SOCKETS ONLY (DG-NET-A, option A1). There is no HTTP here - no request line
 * is parsed and no response is composed. Framing a text protocol is generic
 * string handling with no platform in it, so it belongs above this line, in
 * whichever language acquires the surface; a parser in the runtime would be
 * logic no language can inspect and no harness can reach.
 *
 * WHY NOT <winsock2.h>. The same answer the CRT surface gives and the loader's
 * block repeats. It would widen the emitted surface far past what is declared
 * here, and it would drag in SOCKET, WORD, the whole BOOL/DWORD vocabulary and
 * a sockaddr family the runtime then has to keep out of its own types. Every
 * parameter below is spelled in fixed-width C: a SOCKET is a UINT_PTR, which is
 * 64-bit unsigned on this target, and Winsock's lengths are plain `int` on
 * every Windows ABI, so these declarations are exact rather than approximate.
 *
 * The ABI above this block does not inherit that width question. Every entry
 * point hands a socket back as a plain uint64_t and casts at this boundary, so
 * bucle_net_*'s signatures say nothing about how wide a platform's descriptor
 * is - which is what a platform door is for.
 *
 * THESE ARE ws2_32 EXPORTS, NOT kernel32's, and that is the one place this
 * phase differs from every platform block before it. kernel32 is in the target
 * sysroot's defaultLibs and is mapped into every Windows process before any
 * BUCLE code runs, so the loader and the clocks needed neither a link-recipe
 * line nor a jit.cpp line. ws2_32 is in neither position, so DG-NET-C gives it
 * both: the fragment declares the library it requires, fragment selection
 * carries that onto the program's link line, and jit.cpp names ws2_32.dll as a
 * generator so the JIT resolves these to a chosen module rather than to
 * whatever module load order reaches first (BUCLE/RUNTIME-11).
 */

/* A Winsock descriptor. UINT_PTR in Windows' own spelling, which is 64-bit
 * unsigned here; uintptr_t states the same thing without a platform header.
 * INVALID_SOCKET is (SOCKET)(~0), which is that type's all-ones value, and
 * SOCKET_ERROR is -1 - a different thing from an invalid socket, because the
 * calls that return one never return the other. */
typedef uintptr_t BucleRtSocket;

#define BUCLE_RT_SOCK_INVALID ((BucleRtSocket)~(uintptr_t)0)
#define BUCLE_RT_SOCK_ERROR   (-1)

/* IPv4, streaming, TCP. Spelled here so no caller includes <winsock2.h>,
 * exactly as the seek origins are spelled so no caller includes <stdio.h>.
 * IPv6 is deliberately absent: loopback needs none of it, and the phase
 * excludes it by name. */
#define BUCLE_RT_SOCK_AF_INET      2
#define BUCLE_RT_SOCK_STREAM       1
#define BUCLE_RT_SOCK_IPPROTO_TCP  6

/* 127.0.0.1 as the four bytes sit in memory, which for an address is network
 * byte order - most significant first, so 127 is the low byte of the little
 * endian word. Written as the constant rather than obtained from inet_addr so
 * the surface stays one symbol narrower and so the value is reviewable.
 *
 * INADDR_ANY is not here, and its absence is the loopback property enforced
 * rather than documented: there is no constant in this block that binds to
 * anything but the local machine. */
#define BUCLE_RT_SOCK_LOOPBACK 0x0100007Fu

/* FIONBIO, the ioctl that sets non-blocking mode. The encoding is Winsock's
 * own - IOC_IN | ((sizeof(u_long) & IOCPARM_MASK) << 16) | ('f' << 8) | 126 -
 * and it is written as the resulting constant for the reason the address above
 * is: one number a reader can check against the platform's own header beats
 * four macros restated from it. */
#define BUCLE_RT_SOCK_FIONBIO 0x8004667Eu

/* SD_SEND. The half-close that tells a peer the response is complete, which is
 * what lets a client stop waiting without the whole connection being torn down
 * under it. SD_RECEIVE and SD_BOTH are not offered: closing the socket says
 * everything the second would, and refusing to read what a peer is still
 * sending is not a thing this mechanism has a reason to do. */
#define BUCLE_RT_SOCK_SHUT_SEND 1

/* The Winsock version bucle_net_init requests: 2.2, packed low byte major,
 * high byte minor, so (2 << 8) | 2. Every Windows this compiler targets has had
 * it since 1998; requesting it rather than 1.1 is what makes the non-blocking
 * and ioctl behaviour below the documented one. */
#define BUCLE_RT_SOCK_VERSION_2_2 0x0202u

/* WSADATA, as a buffer rather than as a layout.
 *
 * Nothing in this runtime reads a field of it - the version negotiation is the
 * return code's job and the description strings are for a human at a console -
 * so restating the structure would be restating a layout for no reader. Windows
 * documents it at just over 400 bytes on a 64-bit ABI; 512 with 8-byte
 * alignment is generous against that and still a stack local well under a page,
 * so no stack probe is introduced.
 *
 * WSAStartup is told nothing about the buffer's size, so the margin is the
 * protection rather than a check, and the number is stated here where a port
 * reviews it rather than inside a function where it would not be found. */
typedef struct BucleRtWsaData { uint64_t opaque[64]; } BucleRtWsaData;

/* The IPv4 socket address, which is the one layout this block cannot avoid
 * restating: it is passed by address to bind and getsockname, so its shape is
 * part of the call rather than of a header.
 *
 * Sixteen bytes, every field fixed-width: sin_family is a 16-bit `short`,
 * sin_port and sin_addr are already in network byte order, and the eight
 * trailing bytes are the padding that makes this structure the same size as the
 * generic sockaddr it is passed as. Declaring it here rather than including it
 * is what keeps `struct sockaddr`, `u_short` and `IN_ADDR` out of the runtime's
 * own type vocabulary. */
typedef struct BucleRtSockAddrIn {
  uint16_t family;
  uint16_t port;      /* network byte order */
  uint32_t address;   /* network byte order */
  uint8_t  zero[8];
} BucleRtSockAddrIn;

extern BucleRtSocket socket(int domain, int type, int protocol);
extern int           bind(BucleRtSocket s, const void* name, int name_length);
extern int           listen(BucleRtSocket s, int backlog);
extern BucleRtSocket accept(BucleRtSocket s, void* address, int* address_length);
extern int           recv(BucleRtSocket s, char* buffer, int length, int flags);
extern int           send(BucleRtSocket s, const char* buffer, int length,
                          int flags);
extern int           shutdown(BucleRtSocket s, int how);
extern int           closesocket(BucleRtSocket s);
extern int           ioctlsocket(BucleRtSocket s, long command,
                                 uint32_t* argument);
extern int           getsockname(BucleRtSocket s, void* name, int* name_length);
extern int           WSAStartup(uint16_t version, BucleRtWsaData* data);
extern int           WSACleanup(void);
extern int           WSAGetLastError(void);

/* ── the platform socket failure vocabulary ─────────────────────────────────
 *
 * A raw Winsock error code never decides anything above this block. The door
 * normalizes it into these categories, so the fragment, its callers and every
 * language's own reporting share one vocabulary that names no operating
 * system - the same discipline BUCLE_IO_* follows for errno and BUCLE_DL_* for
 * the loader. Zero is success.
 *
 * The numeric code is not discarded: every entry point hands it back through an
 * `os_error` out-parameter, because the category answers "what kind of failure"
 * and only the platform's own number answers "which one".
 *
 * BUCLE_NET_WOULD_BLOCK IS NOT A FAILURE, and it is why this vocabulary is not
 * BUCLE_IO_*'s. Under B1 it is the ordinary answer to "is there a connection
 * waiting" and "has the peer sent anything yet", so a caller's loop reads it
 * many times per second and must not treat it as an error. Folding it into
 * BUCLE_IO_INVALID, which is the nearest existing category, would make the
 * normal case indistinguishable from a caller defect.
 *
 * BUCLE_NET_CLOSED covers the orderly end of a connection - recv returning
 * zero - as well as a call on a handle that is not a socket. A caller tells
 * them apart by which call it made, and neither is a platform failure.
 */
enum {
  BUCLE_NET_OK          = 0,  /* the operation succeeded                      */
  BUCLE_NET_INVALID     = 1,  /* the request was wrong: a null out-parameter, */
                              /* a negative length, or a port out of range    */
  BUCLE_NET_WOULD_BLOCK = 2,  /* nothing to accept or receive right now, and  */
                              /* the ordinary answer rather than a failure    */
  BUCLE_NET_CLOSED      = 3,  /* the peer closed, or it is not a socket       */
  BUCLE_NET_IN_USE      = 4,  /* the address is already bound                 */
  BUCLE_NET_REFUSED     = 5,  /* the connection was reset, aborted or refused */
  BUCLE_NET_UNAVAILABLE = 6,  /* out of descriptors or buffers, the network   */
                              /* is down, or Winsock was never initialised    */
  BUCLE_NET_PLATFORM    = 7   /* anything else; read os_error                 */
};

/* The Winsock status codes this block reads. Spelled here so no caller includes
 * <winerror.h>, exactly as the loader's are. */
#define BUCLE_RT_SOCK_E_INTR           10004
#define BUCLE_RT_SOCK_E_BADF           10009
#define BUCLE_RT_SOCK_E_ACCES          10013
#define BUCLE_RT_SOCK_E_FAULT          10014
#define BUCLE_RT_SOCK_E_INVAL          10022
#define BUCLE_RT_SOCK_E_MFILE          10024
#define BUCLE_RT_SOCK_E_WOULDBLOCK     10035
#define BUCLE_RT_SOCK_E_NOTSOCK        10038
#define BUCLE_RT_SOCK_E_ADDRINUSE      10048
#define BUCLE_RT_SOCK_E_ADDRNOTAVAIL   10049
#define BUCLE_RT_SOCK_E_NETDOWN        10050
#define BUCLE_RT_SOCK_E_CONNABORTED    10053
#define BUCLE_RT_SOCK_E_CONNRESET      10054
#define BUCLE_RT_SOCK_E_NOBUFS         10055
#define BUCLE_RT_SOCK_E_NOTCONN        10057
#define BUCLE_RT_SOCK_E_SHUTDOWN       10058
#define BUCLE_RT_SOCK_E_CONNREFUSED    10061
#define BUCLE_RT_SOCK_E_NOTINITIALISED 10093

/* Normalize a failure the platform has already reported. Never returns OK: it
 * is reached only once a call has failed, and a platform that failed while
 * leaving its last error at zero is still a failure - BUCLE_NET_PLATFORM with
 * an os_error of 0 is exactly that state, stated rather than hidden.
 *
 * WSAEINTR maps to WOULD_BLOCK rather than to a failure class. An interrupted
 * call did not happen, which from a poller's point of view is the same
 * situation as nothing having arrived: retry on the next iteration. */
BUCLE_RT_INLINE int32_t bucle_rt_sock_category(int32_t os_error) {
  switch (os_error) {
    case BUCLE_RT_SOCK_E_WOULDBLOCK:
    case BUCLE_RT_SOCK_E_INTR:
      return BUCLE_NET_WOULD_BLOCK;
    case BUCLE_RT_SOCK_E_NOTSOCK:
    case BUCLE_RT_SOCK_E_BADF:
    case BUCLE_RT_SOCK_E_NOTCONN:
    case BUCLE_RT_SOCK_E_SHUTDOWN:
      return BUCLE_NET_CLOSED;
    case BUCLE_RT_SOCK_E_ADDRINUSE:
      return BUCLE_NET_IN_USE;
    case BUCLE_RT_SOCK_E_CONNRESET:
    case BUCLE_RT_SOCK_E_CONNABORTED:
    case BUCLE_RT_SOCK_E_CONNREFUSED:
      return BUCLE_NET_REFUSED;
    case BUCLE_RT_SOCK_E_MFILE:
    case BUCLE_RT_SOCK_E_NOBUFS:
    case BUCLE_RT_SOCK_E_NETDOWN:
    case BUCLE_RT_SOCK_E_NOTINITIALISED:
      return BUCLE_NET_UNAVAILABLE;
    case BUCLE_RT_SOCK_E_INVAL:
    case BUCLE_RT_SOCK_E_FAULT:
    case BUCLE_RT_SOCK_E_ACCES:
    case BUCLE_RT_SOCK_E_ADDRNOTAVAIL:
      return BUCLE_NET_INVALID;
    default:
      return BUCLE_NET_PLATFORM;
  }
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_error(void) {
  return (int32_t)WSAGetLastError();
}

/* Winsock's own reference count is the initialisation state, and this runtime
 * keeps none of its own beside it.
 *
 * That is DG-1-18-D honoured rather than sidestepped: a static holding "have we
 * started up yet" would be exactly the process-wide mutable state the file
 * handle and the environment door both refused, and it would be wrong in the
 * one case that matters - two independent parts of a program each starting up
 * and each shutting down. Windows counts the pairs itself and tears the library
 * down on the last one, so the honest answer is to pass the pairing through and
 * hold nothing.
 *
 * WSAStartup reports its failure as the return value rather than through
 * WSAGetLastError, because there is no initialised library for a last error to
 * live in yet. It is the one call in this block whose code the caller reads
 * directly. */
BUCLE_RT_INLINE int32_t bucle_rt_sock_startup(void) {
  BucleRtWsaData data;
  return (int32_t)WSAStartup(BUCLE_RT_SOCK_VERSION_2_2, &data);
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_cleanup(void) {
  return (int32_t)WSACleanup();
}

BUCLE_RT_INLINE BucleRtSocket bucle_rt_sock_open(void) {
  return socket(BUCLE_RT_SOCK_AF_INET, BUCLE_RT_SOCK_STREAM,
                BUCLE_RT_SOCK_IPPROTO_TCP);
}

/* Bind to 127.0.0.1 on `port`, which may be 0 to let the platform choose one.
 *
 * The address is composed here rather than taken from the caller, which is the
 * loopback restriction expressed as a signature: there is no argument that
 * could name another interface, so no caller above this line can ask for one.
 *
 * SO_REUSEADDR is deliberately not set, and on this platform that is a
 * correctness decision rather than a stylistic one: Windows' SO_REUSEADDR lets
 * a second socket bind an address another socket is actively listening on and
 * silently take its connections, which is the opposite of what the option means
 * elsewhere. The lingering-TIME_WAIT problem it is usually reached for does not
 * arise here, because the port is ephemeral. */
BUCLE_RT_INLINE int32_t bucle_rt_sock_bind_loopback(BucleRtSocket s,
                                                    uint16_t port) {
  BucleRtSockAddrIn address;
  int i;
  address.family  = BUCLE_RT_SOCK_AF_INET;
  address.port    = __builtin_bswap16(port);
  address.address = BUCLE_RT_SOCK_LOOPBACK;
  for (i = 0; i < 8; ++i) address.zero[i] = 0;
  return (int32_t)bind(s, &address, (int)sizeof address);
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_listen(BucleRtSocket s, int32_t backlog) {
  return (int32_t)listen(s, (int)backlog);
}

/* The port the platform actually bound, in host byte order, or 0 on failure.
 *
 * This is what makes an ephemeral bind usable, and DG-NET-D's test rests on it:
 * a suite that pinned a fixed port would fail on a machine already using it and
 * would collide with itself under --jobs auto. Asking for 0 and reading the
 * answer back is the only arrangement with neither property. */
BUCLE_RT_INLINE int32_t bucle_rt_sock_port(BucleRtSocket s) {
  BucleRtSockAddrIn address;
  int length = (int)sizeof address;
  if (getsockname(s, &address, &length) == BUCLE_RT_SOCK_ERROR) return 0;
  return (int32_t)__builtin_bswap16(address.port);
}

/* The accepted connection, or BUCLE_RT_SOCK_INVALID. The peer's address is
 * deliberately not reported: on a loopback-only listener it is always the local
 * machine, so a caller could learn nothing from it the bind did not already
 * decide. */
BUCLE_RT_INLINE BucleRtSocket bucle_rt_sock_accept(BucleRtSocket s) {
  return accept(s, 0, 0);
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_set_non_blocking(BucleRtSocket s,
                                                       int32_t non_blocking) {
  uint32_t mode = non_blocking ? 1u : 0u;
  return (int32_t)ioctlsocket(s, (long)BUCLE_RT_SOCK_FIONBIO, &mode);
}

/* Winsock's lengths are `int`, so these doors are too, and the entry points
 * above clamp a caller's 64-bit length before it reaches here. Clamping rather
 * than refusing is right for a stream: a short transfer is already the normal
 * outcome and the caller is already reading how much moved, so a clamp costs an
 * extra iteration while a refusal would cost a special case. */
BUCLE_RT_INLINE int32_t bucle_rt_sock_receive(BucleRtSocket s, void* buffer,
                                              int32_t capacity) {
  return (int32_t)recv(s, (char*)buffer, (int)capacity, 0);
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_send(BucleRtSocket s, const void* buffer,
                                           int32_t length) {
  return (int32_t)send(s, (const char*)buffer, (int)length, 0);
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_shutdown_send(BucleRtSocket s) {
  return (int32_t)shutdown(s, BUCLE_RT_SOCK_SHUT_SEND);
}

BUCLE_RT_INLINE int32_t bucle_rt_sock_close(BucleRtSocket s) {
  return (int32_t)closesocket(s);
}

/* ── child processes ────────────────────────────────────────────────────────
 *
 * BUCLE/SYSTEM, and the fifth block here that is the operating system's door
 * rather than the C runtime's. It sits in this header for the reason the
 * loader's, the clocks' and the sockets' do: BUCLE/TOOLCHAIN's property is that
 * swapping the platform rewrites one file, and a fragment declaring
 * CreateProcessW in its own .c would break that for a distinction no caller can
 * observe. A future POSIX backend replaces these eleven declarations, the three
 * structures, the constants, the BUCLE_PROC_* vocabulary and the doors over
 * them - fork, execv, waitpid, mkstemp, open, read and close, with no command
 * line to compose at all - and nothing else.
 *
 * WINDOWS ONLY (DG-SYS-F). The phase specification's S1 asked for both
 * platforms; that was declined, and the reason is the one the `dynamic
 * libraries`, `clocks` and `loopback sockets` blocks each state in their own
 * words. There is no #if here and none is wanted: a second branch this
 * repository cannot build, test or review is the speculative infrastructure the
 * change discipline forbids, and it would put an unmeasured platform inside the
 * one file whose whole value is that a port rewrites it entirely.
 *
 * AN EXECUTABLE PATH, NOT A COMMAND (DG-SYS-D). Every spawn below passes the
 * path as `lpApplicationName`, which is the parameter that makes Windows run
 * exactly that file and search neither %PATH% nor the application directory for
 * it. Passing null there instead - and letting the command line's first token
 * choose the file - is the whole of what "admit a shell line" would have cost,
 * and it would have re-engaged a search order this runtime deliberately does
 * not perform, for the reason the loader's block gives: discovery is the
 * caller's, and a door that cannot search cannot be talked into searching.
 *
 * WINDOWS HAS NO argv, WHICH IS WHY THE DOOR TAKES A COMMAND LINE (DG-SYS-A).
 * CreateProcessW takes one string and the child's C runtime parses it back, so
 * an argument vector has to be composed into a line somewhere. That somewhere
 * is bucle_proc_rt.c rather than this header, because it is string work with no
 * platform call in it and because the rules it implements are the exact inverse
 * of the ones bucle_args_rt.c already implements for reading a line back. Both
 * are BUCLE's, both are audited against each other, and a port that has a real
 * argv drops the composer and keeps the door.
 *
 * WHY THE COMMAND LINE IS NOT const. CreateProcessW is documented to be able to
 * modify the buffer it is given, in place, so the parameter is `uint16_t*` and
 * every caller hands it writable storage. A caller that passed a literal would
 * be writing into read-only memory on a path nothing here could check.
 *
 * WHY NOT <windows.h>. The same answer the CRT surface gives and the three OS
 * blocks above repeat. It would widen the emitted surface past what is declared
 * here and drag in HANDLE, DWORD, BOOL, LPWSTR and a STARTUPINFOW whose fields
 * this runtime would then have to keep out of its own type vocabulary. Every
 * parameter below is spelled in fixed-width C: a HANDLE is a void*, a DWORD is
 * a uint32_t and a BOOL is an int on every Windows ABI, so these declarations
 * are exact rather than approximate.
 *
 * THE THREE STRUCTURES ARE RESTATED, AND THAT IS UNAVOIDABLE. Each is passed by
 * address, so its shape is part of the call rather than of a header - the same
 * position BucleRtSockAddrIn is in and for the same reason. Each is spelled
 * with naturally aligned fixed-width fields so the compiler's own padding
 * reproduces Windows' layout rather than a hand-counted offset doing it: 104
 * bytes for the startup information, 24 for the process information and 24 for
 * the security attributes, on this ABI.
 *
 * THESE ARE kernel32 EXPORTS, and that is the one way this block is cheaper
 * than the socket block rather than dearer. kernel32 is already in the target
 * sysroot's defaultLibs and is mapped into every Windows process before any
 * BUCLE code runs, so the fragment over these doors needs no
 * `requiresLibraries` claim, no link-recipe line, no jit.cpp generator and no
 * sysroot staging entry - exactly the position the loader, the clocks and the
 * command line were in. Measured rather than assumed:
 * check_runtime_fragments.py attributes each of the eleven names below to
 * kernel32.dll by asking the running system for its exports.
 */

/* An operating-system object handle is a void* on every Windows ABI.
 * INVALID_HANDLE_VALUE is (HANDLE)(-1), which is a different thing from null:
 * CreateFileW reports failure with the former while the process-creation call
 * reports it with a zero return, so a caller tests what each call documents
 * rather than one shared sentinel. */
#define BUCLE_RT_PROC_INVALID_HANDLE ((void*)(intptr_t)-1)

/* STARTF_USESTDHANDLES. Without it the three standard-handle fields below are
 * ignored and the child inherits the parent's console, which is precisely what
 * an uncaptured run wants and precisely what a captured one must not get. */
#define BUCLE_RT_PROC_USE_STD_HANDLES 0x00000100u

/* STD_INPUT_HANDLE, as the negative DWORD Windows defines it to be. A captured
 * child is given the parent's own standard input rather than nothing, so a
 * program that pipes input to its parent still reaches it; only the two output
 * directions are redirected. */
#define BUCLE_RT_PROC_STD_INPUT ((uint32_t)-10)

/* INFINITE. Both entry points in this mechanism wait for the child to finish -
 * asynchronous children are excluded by the phase specification by name - so
 * there is no timeout parameter anywhere above this line and no constant for
 * one here. */
#define BUCLE_RT_PROC_WAIT_FOREVER 0xFFFFFFFFu

/* WAIT_OBJECT_0. Given no timeout the wait below can only return this or
 * WAIT_FAILED, so the door tests for this one and reports everything else as a
 * failure. */
#define BUCLE_RT_PROC_WAIT_SIGNALLED 0x00000000u

/* The file access, sharing, disposition and attribute constants the capture
 * files are created and reopened with. Spelled here so no caller includes
 * <fileapi.h>, exactly as the seek origins are spelled so no caller includes
 * <stdio.h>.
 *
 * FILE_SHARE_READ | FILE_SHARE_WRITE on the write handle is not optional: the
 * parent holds the file open across the spawn and the child holds its own
 * inherited handle to it, so a capture file opened exclusively would be a
 * sharing violation against the mechanism's own second handle.
 * FILE_ATTRIBUTE_TEMPORARY asks the platform to keep the contents in cache and
 * avoid writing them back where it can, which for a file created, filled and
 * deleted inside one call is the whole of its life. */
#define BUCLE_RT_PROC_GENERIC_READ   0x80000000u
#define BUCLE_RT_PROC_GENERIC_WRITE  0x40000000u
#define BUCLE_RT_PROC_SHARE_READ     0x00000001u
#define BUCLE_RT_PROC_SHARE_WRITE    0x00000002u
#define BUCLE_RT_PROC_CREATE_ALWAYS  2u
#define BUCLE_RT_PROC_OPEN_EXISTING  3u
#define BUCLE_RT_PROC_TEMPORARY      0x00000100u
#define BUCLE_RT_PROC_NORMAL         0x00000080u

/* The UTF-16 code units a temporary directory and a temporary file name need,
 * including the terminator. GetTempPathW is documented to want MAX_PATH+1 and
 * GetTempFileNameW to want MAX_PATH; 512 is generous against both and still
 * leaves the frame well under a page, so no stack probe is introduced on a path
 * whose alternative was a heap allocation with a failure mode of its own. */
#define BUCLE_RT_PROC_TEMP_UNITS 512

/* STARTUPINFOW. Only `cb`, `flags` and the three standard handles are ever
 * written by this runtime; every other field is zeroed and left to the
 * platform's own defaults, which is what a child started by a numerical program
 * should get. The full layout is restated because the structure is passed by
 * address and CreateProcessW reads all of it. */
typedef struct BucleRtStartupInfoW {
  uint32_t  cb;
  uint16_t* reserved;
  uint16_t* desktop;
  uint16_t* title;
  uint32_t  x;
  uint32_t  y;
  uint32_t  x_size;
  uint32_t  y_size;
  uint32_t  x_count_chars;
  uint32_t  y_count_chars;
  uint32_t  fill_attribute;
  uint32_t  flags;
  uint16_t  show_window;
  uint16_t  reserved2_count;
  uint8_t*  reserved2;
  void*     std_input;
  void*     std_output;
  void*     std_error;
} BucleRtStartupInfoW;

/* PROCESS_INFORMATION. Both handles are the CALLER's to close, and both are
 * closed by bucle_proc_rt.c on every exit path including the failing ones - a
 * thread handle nobody closes is the classic leak of this API, because the
 * child still runs, still exits and nothing ever looks wrong. */
typedef struct BucleRtProcessInformation {
  void*    process;
  void*    thread;
  uint32_t process_id;
  uint32_t thread_id;
} BucleRtProcessInformation;

/* SECURITY_ATTRIBUTES, used for one field only: `inherit_handle`. It is what
 * makes a capture file's write handle cross into the child, and it is applied
 * to nothing else - the descriptor is always null, which asks for the default
 * security a file in the temporary directory would get anyway. */
typedef struct BucleRtSecurityAttributes {
  uint32_t length;
  void*    descriptor;
  int32_t  inherit_handle;
} BucleRtSecurityAttributes;

extern int      CreateProcessW(const uint16_t* application, uint16_t* command,
                               void* process_attributes,
                               void* thread_attributes, int inherit_handles,
                               uint32_t flags, void* environment,
                               const uint16_t* directory,
                               BucleRtStartupInfoW* startup,
                               BucleRtProcessInformation* information);
extern uint32_t WaitForSingleObject(void* handle, uint32_t milliseconds);
extern int      GetExitCodeProcess(void* process, uint32_t* exit_code);
extern int      CloseHandle(void* object);
extern void*    GetStdHandle(uint32_t which);
extern uint32_t GetTempPathW(uint32_t capacity, uint16_t* path);
extern uint32_t GetTempFileNameW(const uint16_t* directory,
                                 const uint16_t* prefix, uint32_t unique,
                                 uint16_t* name);
extern void*    CreateFileW(const uint16_t* name, uint32_t access,
                            uint32_t share, BucleRtSecurityAttributes* security,
                            uint32_t disposition, uint32_t attributes,
                            void* template_file);
extern int      ReadFile(void* file, void* buffer, uint32_t count,
                         uint32_t* read, void* overlapped);
extern int      GetFileSizeEx(void* file, int64_t* size);
extern int      DeleteFileW(const uint16_t* name);

/* ── the platform process failure vocabulary ────────────────────────────────
 *
 * A raw Windows error code never decides anything above this block. The door
 * normalizes it into these categories, so the fragment, its callers and every
 * language's own reporting share one vocabulary that names no operating
 * system - the same discipline BUCLE_IO_* follows for errno, BUCLE_DL_* for the
 * loader and BUCLE_NET_* for sockets. Zero is success.
 *
 * The numeric code is not discarded: every entry point hands it back through an
 * `os_error` out-parameter, because the category answers "what kind of failure"
 * and only the platform's own number answers "which one".
 *
 * A CHILD THAT CANNOT BE STARTED IS NOT A CHILD THAT FAILED, which is DG-SYS-C
 * and the reason this vocabulary exists at all. The alternative was a reserved
 * exit code, and it was refused because an exit code is the CHILD's to choose:
 * any value reserved here is a value a real program can return, so a caller
 * could not tell "the executable is not there" from "the executable ran and
 * said 127". The category answers the first and the exit code stays entirely
 * the child's.
 *
 * BUCLE_PROC_CAPTURE is the one category that reports a child which RAN. It
 * means the spawn succeeded, the wait succeeded and the exit code is real, but
 * the output could not be read back - so a caller that wants the exit code
 * still has it, and a caller that wanted the text knows not to read an empty
 * answer as an empty child. Every other non-zero category means no child ran
 * and no exit code was written.
 */
enum {
  BUCLE_PROC_OK             = 0,  /* the child ran and its exit code is set   */
  BUCLE_PROC_INVALID        = 1,  /* the request was wrong: a null path, a    */
                                  /* null out-parameter, a negative count     */
  BUCLE_PROC_NOT_FOUND      = 2,  /* no such executable, or a missing part of */
                                  /* the path leading to it                   */
  BUCLE_PROC_NOT_EXECUTABLE = 3,  /* the file is there and the platform will  */
                                  /* not run it                               */
  BUCLE_PROC_DENIED         = 4,  /* permission refused the spawn             */
  BUCLE_PROC_UNAVAILABLE    = 5,  /* out of memory, handles or temporary      */
                                  /* files: the request was fine and the      */
                                  /* machine could not serve it               */
  BUCLE_PROC_CAPTURE        = 6,  /* the child RAN; its output was lost       */
  BUCLE_PROC_PLATFORM       = 7   /* anything else; read os_error             */
};

/* Which captured stream an accessor is asking about. Two values, closed here
 * the way the categories are: a language maps its own spelling onto these and
 * must not invent a third, because there are exactly two streams to redirect. */
#define BUCLE_PROC_STREAM_OUTPUT 0
#define BUCLE_PROC_STREAM_ERROR  1

/* The Windows status codes this block reads. Spelled here so no caller includes
 * <winerror.h>, exactly as the loader's and the sockets' are.
 *
 * The loader's block already names four of these numbers for its own mapping,
 * and they are restated under this block's prefix rather than shared. That is
 * deliberate: the two mechanisms map the same number to their own vocabulary -
 * 126 is a missing dependent DLL to the loader and means nothing here, 193 is a
 * bad image to both but reaches BUCLE_DL_NOT_LOADABLE on one side and
 * BUCLE_PROC_NOT_EXECUTABLE on the other - so a shared table would make a
 * future change to either mapping silently move the other. */
#define BUCLE_RT_PROC_E_FILE_NOT_FOUND    2u
#define BUCLE_RT_PROC_E_PATH_NOT_FOUND    3u
#define BUCLE_RT_PROC_E_TOO_MANY_OPEN     4u
#define BUCLE_RT_PROC_E_ACCESS_DENIED     5u
#define BUCLE_RT_PROC_E_NOT_ENOUGH_MEMORY 8u
#define BUCLE_RT_PROC_E_OUTOFMEMORY       14u
#define BUCLE_RT_PROC_E_NO_MORE_FILES     18u
#define BUCLE_RT_PROC_E_SHARING_VIOLATION 32u
#define BUCLE_RT_PROC_E_INVALID_NAME      123u
#define BUCLE_RT_PROC_E_BAD_EXE_FORMAT    193u
#define BUCLE_RT_PROC_E_FILENAME_EXCED    206u

/* Normalize a Windows error code into the vocabulary above. Reached only once a
 * call has already failed, so BUCLE_PROC_OK is never a result of this. */
BUCLE_RT_INLINE int32_t bucle_rt_proc_category(uint32_t os_error) {
  switch (os_error) {
    case BUCLE_RT_PROC_E_FILE_NOT_FOUND:
    case BUCLE_RT_PROC_E_PATH_NOT_FOUND:
      return BUCLE_PROC_NOT_FOUND;
    case BUCLE_RT_PROC_E_ACCESS_DENIED:
    case BUCLE_RT_PROC_E_SHARING_VIOLATION:
      return BUCLE_PROC_DENIED;
    case BUCLE_RT_PROC_E_BAD_EXE_FORMAT:
      return BUCLE_PROC_NOT_EXECUTABLE;
    case BUCLE_RT_PROC_E_INVALID_NAME:
    case BUCLE_RT_PROC_E_FILENAME_EXCED:
      return BUCLE_PROC_INVALID;
    case BUCLE_RT_PROC_E_TOO_MANY_OPEN:
    case BUCLE_RT_PROC_E_NOT_ENOUGH_MEMORY:
    case BUCLE_RT_PROC_E_OUTOFMEMORY:
    case BUCLE_RT_PROC_E_NO_MORE_FILES:
      return BUCLE_PROC_UNAVAILABLE;
    default:
      return BUCLE_PROC_PLATFORM;
  }
}

/* The platform's current failure. A door of this block's own rather than a call
 * to the loader's identical one, so that a process fragment's source names no
 * loader vocabulary; both are always_inline forwards to one call, so the
 * duplication reaches no object file. */
BUCLE_RT_INLINE uint32_t bucle_rt_proc_error(void) { return GetLastError(); }

/* Start the executable at `application` with the command line `command`.
 *
 * `application` is never null, which is DG-SYS-D enforced by the shape of the
 * call rather than by a check inside it: Windows searches for an executable
 * only when this parameter IS null, so a door that always passes it cannot be
 * asked to search. `command` is writable because CreateProcessW may modify it.
 *
 * `inherit_handles` is the one parameter a caller varies. An uncaptured run
 * passes 0, so the child inherits the console and nothing else; a captured run
 * passes 1, which is what carries the two capture-file handles across, and is
 * why those two handles are the only inheritable ones the caller creates.
 *
 * Returns non-zero on success, at which point `information` holds two handles
 * the caller owns and must close. */
BUCLE_RT_INLINE int bucle_rt_proc_spawn(const uint16_t* application,
                                        uint16_t* command, int inherit_handles,
                                        BucleRtStartupInfoW* startup,
                                        BucleRtProcessInformation* information) {
  return CreateProcessW(application, command, 0, 0, inherit_handles, 0, 0, 0,
                        startup, information);
}

/* Wait for a child to finish. No timeout: a caller that wanted one would want
 * an asynchronous child, which the phase excludes by name. Returns non-zero
 * when the child is finished and zero when the wait itself failed. */
BUCLE_RT_INLINE int bucle_rt_proc_wait(void* process) {
  return WaitForSingleObject(process, BUCLE_RT_PROC_WAIT_FOREVER)
         == BUCLE_RT_PROC_WAIT_SIGNALLED;
}

/* A finished child's exit code. Meaningful only after the wait above
 * succeeded - asked any earlier it answers STILL_ACTIVE, which is an ordinary
 * number a real program can also return, so the ordering is the correctness
 * condition rather than a check either side could make. */
BUCLE_RT_INLINE int bucle_rt_proc_exit_code(void* process, uint32_t* code) {
  return GetExitCodeProcess(process, code);
}

/* Drop one operating-system handle. Null and the invalid sentinel are both
 * accepted and do nothing, so the cleanup paths in bucle_proc_rt.c can close
 * whatever they hold without first asking which of them were opened. */
BUCLE_RT_INLINE void bucle_rt_proc_close_handle(void* object) {
  if (object && object != BUCLE_RT_PROC_INVALID_HANDLE) CloseHandle(object);
}

/* The parent's own standard input, for a captured child to inherit. May be the
 * invalid handle on a process started without one, which is passed through
 * unchanged: a child with no standard input is a state Windows already has a
 * meaning for, and inventing one here would be this runtime deciding something
 * the parent's own environment already decided. */
BUCLE_RT_INLINE void* bucle_rt_proc_std_input(void) {
  return GetStdHandle(BUCLE_RT_PROC_STD_INPUT);
}

/* The directory temporary files belong in, NUL terminated, with its trailing
 * separator. Returns the code units written, or 0 on failure.
 *
 * The platform is asked rather than a directory being chosen here, because
 * where a temporary file belongs is the machine's policy and not this
 * runtime's: a program run inside a sandbox, under a service account or in a
 * container gets that environment's answer without this file knowing such
 * things exist. */
BUCLE_RT_INLINE uint32_t bucle_rt_proc_temp_directory(uint16_t* path,
                                                      uint32_t capacity) {
  return GetTempPathW(capacity, path);
}

/* Create a uniquely named, empty file in `directory` and report its full path.
 *
 * The platform both chooses the name and creates the file, atomically, which is
 * the property that matters: two programs capturing at the same moment - or one
 * harness under --jobs auto - cannot be handed the same name, and no window
 * exists in which a name is known but the file is not yet taken. A name
 * composed here from a counter or a clock would have both problems.
 *
 * Returns non-zero on success. */
BUCLE_RT_INLINE int bucle_rt_proc_temp_file(const uint16_t* directory,
                                            uint16_t* name) {
  /* A local rather than a static, deliberately: a `static const` here would put
     one module-level constant into every fragment that inlines this door, and
     the runtime's audits read a fragment's globals. Four code units on the
     stack cost nothing a process spawn can measure. */
  const uint16_t prefix[4] = {'b', 'l', 'c', 0};
  return GetTempFileNameW(directory, prefix, 0, name) != 0;
}

/* Open a capture file for the child to write into, inheritable.
 *
 * `inherit` is security attributes the caller owns and has filled in; it is a
 * parameter rather than a local because this body is always_inline and the
 * structure must outlive the call from the compiler's point of view, and
 * because one caller uses the same one for both streams. */
BUCLE_RT_INLINE void* bucle_rt_proc_open_capture(
    const uint16_t* name, BucleRtSecurityAttributes* inherit) {
  return CreateFileW(name, BUCLE_RT_PROC_GENERIC_WRITE,
                     BUCLE_RT_PROC_SHARE_READ | BUCLE_RT_PROC_SHARE_WRITE,
                     inherit, BUCLE_RT_PROC_CREATE_ALWAYS,
                     BUCLE_RT_PROC_TEMPORARY, 0);
}

/* Reopen a finished capture file for reading, not inheritable.
 *
 * A fresh handle rather than a seek on the write handle, which is one platform
 * declaration fewer and removes the state a seek would have introduced: this
 * handle starts at byte zero because it was just opened, rather than because
 * something set it there. */
BUCLE_RT_INLINE void* bucle_rt_proc_open_captured(const uint16_t* name) {
  return CreateFileW(name, BUCLE_RT_PROC_GENERIC_READ,
                     BUCLE_RT_PROC_SHARE_READ, 0, BUCLE_RT_PROC_OPEN_EXISTING,
                     BUCLE_RT_PROC_NORMAL, 0);
}

/* The size of an open file in bytes, or -1 when the platform refused to say. */
BUCLE_RT_INLINE int64_t bucle_rt_proc_file_size(void* file) {
  int64_t size = 0;
  if (!GetFileSizeEx(file, &size)) return -1;
  return size;
}

/* Read up to `capacity` bytes, reporting how many arrived. Returns non-zero on
 * success; zero bytes with a successful return is end of file. `capacity` is a
 * uint32_t because ReadFile's own count is, and the caller loops. */
BUCLE_RT_INLINE int bucle_rt_proc_read(void* file, void* buffer,
                                       uint32_t capacity, uint32_t* read) {
  return ReadFile(file, buffer, capacity, read, 0);
}

/* Remove a capture file once its bytes are held in memory. Its result is
 * deliberately discarded at the one call site: the capture has already
 * succeeded by then, and failing a completed run because a temporary file
 * outlived it would report the wrong thing about the child. */
BUCLE_RT_INLINE int bucle_rt_proc_remove(const uint16_t* name) {
  return DeleteFileW(name);
}

/* UTF-8 to UTF-16, into a caller buffer of `capacity` code units, terminator
 * included. With a null buffer and zero capacity, the units the conversion
 * needs. Returns 0 on failure.
 *
 * This is bucle_rt_lib_widen under a name that does not say "library". The
 * bodies are identical and deliberately not shared: renaming the loader's door
 * would be the opportunistic refactor the change discipline forbids, and
 * calling it from a process fragment would put the loader's vocabulary into a
 * file that has nothing to do with loading. Both are always_inline forwards to
 * one platform call, so the duplication reaches no object file. */
BUCLE_RT_INLINE int32_t bucle_rt_proc_widen(const char* text, uint16_t* wide,
                                            int32_t capacity) {
  return (int32_t)MultiByteToWideChar(BUCLE_RT_LIB_CODEPAGE_UTF8, 0, text, -1,
                                      wide, capacity);
}

/* ── process command line ───────────────────────────────────────────────────
 *
 * BUCLE/CMDLN-ARGS-1, and the third block here that is the operating system's
 * door rather than the C runtime's, for the clocks' reason: swapping the
 * platform rewrites this file and nothing else.
 *
 * WHY THE WIDE COMMAND LINE AND NOT argv. The narrow `argv` crt2.o hands `main`
 * is converted through the process's active code page, and a generated
 * executable carries no UTF-8 manifest, so any argument outside that code page
 * arrives lossy before a BUCLE body ever runs. The wide command line is the
 * platform's own record of what the process was started with, and it converts
 * to UTF-8 exactly - one conversion per argument read, by the fragment.
 *
 * WHY IT STAYS CORRECT UNDER THE JIT. Under `bucle run` the running process is
 * the compiler, whose command line is not the program's. jit.cpp therefore
 * defines this name in its hand-defined table - which a JITDylib consults
 * before any generator - with a host thunk returning the command line composed
 * from the `run` arguments. The fragment is the same body in both domains and
 * the splitting is done by it alone, so exe and JIT cannot disagree about where
 * one argument ends.
 *
 * NO STATE. The line is read per call and nothing is cached (DG-1-18-D). The
 * pointer is the process's own, valid for its life. */

extern uint16_t* GetCommandLineW(void);

/* The process command line, UTF-16, NUL terminated. Never null on Windows. */
BUCLE_RT_INLINE const uint16_t* bucle_rt_command_line(void) {
  return GetCommandLineW();
}

/* `units` UTF-16 code units to UTF-8, into a caller buffer of `capacity` bytes,
 * WITHOUT a terminator. Returns the byte count; with a null buffer and zero
 * capacity, the byte count the conversion needs. An unpaired surrogate becomes
 * U+FFFD rather than a failure, which is the platform's default and the only
 * answer a program asking for its own arguments can use. Zero units convert to
 * zero bytes here, because the platform call treats a zero count as an error. */
BUCLE_RT_INLINE int32_t bucle_rt_utf8_from_utf16(const uint16_t* wide,
                                                 int32_t units, char* bytes,
                                                 int32_t capacity) {
  if (units <= 0) return 0;
  return (int32_t)WideCharToMultiByte(BUCLE_RT_LIB_CODEPAGE_UTF8, 0, wide,
                                      (int)units, bytes, (int)capacity, 0, 0);
}

/* ── pseudo-random source ───────────────────────────────────────────────────
 *
 * CRT state, deliberately: a language runtime that kept its own generator would
 * still have to seed it, and no language has asked for a reproducible stream
 * independent of the process. The consequence is worth stating - under
 * `bucle run` the compiled program shares the *compiler process's* RNG, because
 * the JIT executes inside it. A fixed seed makes that unobservable; it stops
 * being unobservable the moment a language lets a program choose its seed. */

BUCLE_RT_INLINE int bucle_rt_random(void) { return rand(); }

BUCLE_RT_INLINE void bucle_rt_seed_random(unsigned int seed) { srand(seed); }

/* ── strings ────────────────────────────────────────────────────────────────
 *
 * Both operands must be NUL-terminated; every BUCLE string payload is. Returns
 * null when the needle does not occur. */
BUCLE_RT_INLINE const char* bucle_rt_find(const char* haystack,
                                          const char* needle) {
  return strstr(haystack, needle);
}

/* Three-way ordering of two NUL-terminated payloads, as strcmp gives it: the
 * sign is meaningful and the magnitude is not. bucle_rt_equal above answers the
 * commoner question over a known length; this one is for a caller that needs
 * `<` and `>` as well. */
BUCLE_RT_INLINE int bucle_rt_compare(const char* a, const char* b) {
  return strcmp(a, b);
}

/* The NUL-terminated length of a payload the runtime did not itself measure -
 * a buffer filled by the CRT, in practice. A runtime string carries its own
 * length and must not be measured with this. */
BUCLE_RT_INLINE size_t bucle_rt_length(const char* text) {
  return strlen(text);
}

/* Parse a leading real. No error is reported and a non-numeric prefix yields
 * zero - BASIC's VAL and BUCHAR's float(string) both want exactly that, so the
 * door offers it and neither language restates it. `atof` is strtod with the
 * end pointer discarded, which is what both callers pass. */
BUCLE_RT_INLINE double bucle_rt_parse_f64(const char* text) {
  return atof(text);
}

/* Parse a leading base-10 integer. No error is reported and a non-numeric
 * prefix yields zero, which is strtoll's own behaviour with a discarded end
 * pointer - the same contract bucle_rt_parse_f64 offers for reals. */
BUCLE_RT_INLINE int64_t bucle_rt_parse_i64(const char* text) {
  return (int64_t)strtoll(text, 0, 10);
}

/* ── numeric scanning ───────────────────────────────────────────────────────
 *
 * BUCHAR/1-18D. The two doors above with the end pointer KEPT, which is the
 * whole of the difference and the reason they are four doors rather than two:
 * `parse` answers "what number does this string mean", which is what VAL and
 * `float(string)` ask and neither wants a cursor; `scan` answers "what number
 * is here, and where does the next one start", which is what a text loader
 * asks. A scanner built on the `parse` pair would have to copy every field into
 * a NUL-terminated scratch to find its end, which is exactly the per-number
 * allocation 1-18D exists to avoid.
 *
 * `strtod` returns to ALLOWED_CRT here. It left with RUNTIME-5, when its only
 * emitter became the `atof` door above; this is the first caller that needs the
 * end pointer, and there is no way to span-parse without one.
 *
 * Both leave the caller to decide what an unconsumed suffix means: `end` equal
 * to `text` is "no number here", and `end` short of the field's end is trailing
 * garbage. The door reports and decides nothing, as every door does. */
BUCLE_RT_INLINE double bucle_rt_scan_f64(const char* text, char** end) {
  return strtod(text, end);
}

/* Base ten, always. A text numeric file that meant hexadecimal would have to
 * say so in a header, and 1-18D's format has none - so reading `0x10` as
 * sixteen here would accept a file no writer of that format can produce. A
 * leading `0` is likewise decimal, not octal, for the same reason. */
BUCLE_RT_INLINE int64_t bucle_rt_scan_i64(const char* text, char** end) {
  return (int64_t)strtoll(text, end, 10);
}

#endif /* BUCLE_RT_PLATFORM_H */
