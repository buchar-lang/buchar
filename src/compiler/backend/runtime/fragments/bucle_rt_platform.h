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
extern double pow(double base, double exponent);
extern double round(double x);
extern double floor(double x);
extern double ceil(double x);
extern double fmin(double a, double b);
extern double fmax(double a, double b);
extern double sin(double x);
extern double cos(double x);
extern double tan(double x);
extern double asin(double x);
extern double acos(double x);
extern double atan(double x);
extern double exp(double x);
extern double log(double x);
extern double log10(double x);
extern double expm1(double x);
extern double log1p(double x);
extern double atof(const char* text);
extern long long strtoll(const char* text, char** end, int base);
extern int    rand(void);
extern void   srand(unsigned int seed);
extern int    printf(const char* format, ...);
extern int    snprintf(char* buffer, size_t size, const char* format, ...);
extern int    scanf(const char* format, ...);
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

BUCLE_RT_INLINE double bucle_rt_pow(double base, double exponent) {
  return pow(base, exponent);
}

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
 * Each one forwards. The value a program computes does not move with this
 * slice: it is the same CRT function the lowering table named before, reached
 * under a symbol that has an owner. 7-J owns every question about what these
 * ought to compute - contraction, the NaN reading of fmin/fmax - and this
 * header states no answer to any of them.
 *
 * There is no correctly-rounded BUCLE implementation behind any of them, and
 * that was the decision rather than an omission: writing one is a numerical
 * library project this campaign should not absorb. The migration path is per
 * symbol - bucle_abi.json carries an `implementation` field, so one door at a
 * time can stop forwarding once accuracy or a vector form justifies it, and
 * every language gets the change at once because they all name the same symbol.
 *
 * Two of them do NOT forward, and follow bucle_rt_sqrt's precedent instead:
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

BUCLE_RT_INLINE double bucle_rt_sin(double x) { return sin(x); }
BUCLE_RT_INLINE double bucle_rt_cos(double x) { return cos(x); }
BUCLE_RT_INLINE double bucle_rt_tan(double x) { return tan(x); }
BUCLE_RT_INLINE double bucle_rt_asin(double x) { return asin(x); }
BUCLE_RT_INLINE double bucle_rt_acos(double x) { return acos(x); }
BUCLE_RT_INLINE double bucle_rt_atan(double x) { return atan(x); }

BUCLE_RT_INLINE double bucle_rt_exp(double x) { return exp(x); }

/* The natural logarithm. Spelled as the CRT and LLVM spell it rather than as
 * the languages do - BUCHAR writes `ln`, BASIC writes `LN` - so the door, the
 * intrinsic and the shared symbol carry one vocabulary and nothing translates
 * between them. bucle_rt_log10 and bucle_rt_log1p sit beside it for the same
 * reason. */
BUCLE_RT_INLINE double bucle_rt_log(double x) { return log(x); }
BUCLE_RT_INLINE double bucle_rt_log10(double x) { return log10(x); }

/* exp(x)-1 and log(1+x), accurate near zero where the obvious spellings are
 * not. Neither has an LLVM intrinsic, so neither needs an exclusion flag. */
BUCLE_RT_INLINE double bucle_rt_expm1(double x) { return expm1(x); }
BUCLE_RT_INLINE double bucle_rt_log1p(double x) { return log1p(x); }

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

/* ── formatting ─────────────────────────────────────────────────────────────
 *
 * Returns the length the formatted text would have had, as snprintf does, so a
 * caller that trusts its buffer can use the result as the length directly. */

BUCLE_RT_INLINE int bucle_rt_format_f64_g(char* buffer, size_t size,
                                          double value) {
  return snprintf(buffer, size, "%g", value);
}

BUCLE_RT_INLINE int bucle_rt_format_i64(char* buffer, size_t size,
                                        int64_t value) {
  return snprintf(buffer, size, "%lld", value);
}

/* ── process ────────────────────────────────────────────────────────────────
 *
 * Declared _Noreturn above, so a runtime body that ends in this one ends in
 * `unreachable`, which is what the IRBuilder definers spelled by hand. */

_Noreturn BUCLE_RT_INLINE void bucle_rt_exit(int status) { exit(status); }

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

#endif /* BUCLE_RT_PLATFORM_H */
