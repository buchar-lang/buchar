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
extern double atan2(double y, double x);
extern double hypot(double x, double y);
extern double sinh(double x);
extern double cosh(double x);
extern double exp(double x);
extern double log(double x);
extern double log10(double x);
extern double expm1(double x);
extern double log1p(double x);
extern double atof(const char* text);
extern double strtod(const char* text, char** end);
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
BUCLE_RT_INLINE double bucle_rt_atan2(double y, double x) {
  return atan2(y, x);
}
BUCLE_RT_INLINE double bucle_rt_hypot(double x, double y) {
  return hypot(x, y);
}
BUCLE_RT_INLINE double bucle_rt_sinh(double x) { return sinh(x); }
BUCLE_RT_INLINE double bucle_rt_cosh(double x) { return cosh(x); }

BUCLE_RT_INLINE double bucle_rt_copysign(double magnitude, double sign) {
  return __builtin_copysign(magnitude, sign);
}

BUCLE_RT_INLINE int bucle_rt_isinf(double x) { return __builtin_isinf(x); }
BUCLE_RT_INLINE double bucle_rt_infinity(void) { return __builtin_inf(); }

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

BUCLE_RT_INLINE int bucle_rt_format_f64_g_signed(char* buffer, size_t size,
                                                 double value) {
  return snprintf(buffer, size, "%+g", value);
}

BUCLE_RT_INLINE int bucle_rt_format_i64(char* buffer, size_t size,
                                        int64_t value) {
  return snprintf(buffer, size, "%lld", value);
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
 * resolve under the JIT by ordinary process search. This is why jit.cpp needs
 * no host thunk for any of them - unlike printf/scanf/snprintf, which the UCRT
 * declares inline over __stdio_common_* and exports not at all.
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

extern BucleRtFile* fopen(const char* path, const char* mode);
extern int          fclose(BucleRtFile* stream);
extern size_t       fread(void* dst, size_t size, size_t count, BucleRtFile* stream);
extern size_t       fwrite(const void* src, size_t size, size_t count, BucleRtFile* stream);
extern int          fflush(BucleRtFile* stream);
extern int          ferror(BucleRtFile* stream);
extern int          _fseeki64(BucleRtFile* stream, int64_t offset, int origin);
extern int          fgetpos(BucleRtFile* stream, int64_t* position);
extern int          remove(const char* path);
extern int*         _errno(void);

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

/* Open in binary mode, always. Windows text mode translates a newline to CRLF
 * on write and honours 0x1A as end of file on read, either of which silently
 * corrupts a .bud file - and the caller cannot opt into that, because the mode
 * string never leaves this block either. The four spellings are the four modes
 * BUCHAR's `open` accepts; an unrecognized one yields null rather than guessing.
 */
BUCLE_RT_INLINE BucleRtFile* bucle_rt_file_open(const char* path, int mode) {
  bucle_rt_io_clear_error();
  switch (mode) {
    case 0:  return fopen(path, "rb");    /* read      */
    case 1:  return fopen(path, "wb");    /* write     */
    case 2:  return fopen(path, "ab");    /* append    */
    case 3:  return fopen(path, "r+b");   /* readwrite */
    default: return 0;
  }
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
  bucle_rt_io_clear_error();
  return remove(path);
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
