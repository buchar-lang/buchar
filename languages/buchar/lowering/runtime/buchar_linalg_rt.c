/* =============================================
 * File: languages\buchar\lowering\runtime\buchar_linalg_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: original. Textbook dense and sparse linear-algebra kernels, the
 * sparse product by Gustavson's published algorithm, written over this
 * runtime's own payloads; no other implementation was a source.
 *
 * BUCHAR/5-8b — linear-algebra compute kernels (DG-5-Y, DG-5-Z).
 *
 * A BUCLE/RUNTIME-2 runtime fragment: compiled to LLVM bitcode by the build
 * (bucle_add_runtime_fragment in CMakeLists.txt), embedded into the compiler as
 * a byte array, and linked into a module that has declared one of the kernels.
 * Nothing extra ships: the bitcode lives inside the compiler executable.
 *
 * The CRT is reached only through bucle_rt_platform.h, so BUCLE/TOOLCHAIN
 * changes that one header rather than every fragment.
 *
 * BUCLE/RUNTIME-7 (7-A) closed DG-RT-C's last exception. These kernels used to
 * be the one fragment that could not include its own generated header, because
 * the descriptions spelled every buffer `ptr` - LLVM pointers are opaque and
 * RUNTIME-0 harvested the signatures from emitted IR - so the generated C
 * prototypes said `void*` where the kernels take `double*` and
 * `const int64_t*`, which is an incompatible declaration in C rather than
 * merely a coarser one. buchar_abi.json now carries a typed `buf:` spelling and
 * every signature below is generated from it, so a drift between the two is a
 * compile error rather than a comment nobody reads.
 *
 * DG-RT-F fixes the aliasing contract per parameter, and `restrict` in a
 * signature below IS that contract. The elementwise kernels - scale, hadamard,
 * axpy, axpby, spscale - deliberately carry none, because the standard library
 * calls them with the destination aliasing a source: `scale_into(f, d, ref d)`
 * is how sparse.bu spells a Krylov direction update and how it clears a vector.
 * The reducing and structural kernels carry it on every buffer, because a
 * destination that aliased a source there would read values the same call has
 * already overwritten. Removing a `restrict` is always safe; adding one to an
 * elementwise kernel makes existing standard-library calls undefined.
 *
 * Deliberate boundary — these kernels know nothing about ARC or about the
 * BucharDynArray / BucharSparseMatrix payload structs. They take raw buffers
 * and extents; the lowering side extracts those from the payloads, where the
 * layout is already defined, and owns every allocation that ARC must track.
 * That keeps the struct layout stated in exactly one place and keeps every
 * reference-counting decision in the lowering, not here.
 *
 * The two exceptions are the sparse-times-sparse product and the sparse sum,
 * whose result nonzero count is not known before the computation runs. Those
 * allocate their own CSR buffers and hand them back through out parameters; the
 * caller wraps them in an ARC object and frees them through the ordinary sparse
 * destructor, which already calls free on exactly these three buffers.
 *
 * BUCLE/RUNTIME-7 (7-E) states that as a contract rather than leaving it as
 * precedent. Both kernels allocate through a bucle_rt_workspace, which owns the
 * bookkeeping and not the allocation policy: a request is sticky-failing so one
 * test replaces one null check per block, scratch and result are distinguished
 * at request time, and every exit runs through exactly one terminator - abort,
 * which frees the whole table so a failed kernel leaves its out parameters null
 * and nothing half-built, or commit, which drops the scratch and releases the
 * results as plain allocations the ARC destructor can free. The four
 * hand-written free lists that used to encode this are gone, and the byte-count
 * overflow the sizes were computed with is now the door's to check. See
 * bucle_rt_workspace.h.
 *
 * BUCLE/RUNTIME-7 (7-F) gives every rank-1 kernel an element stride beside each
 * buffer it walks, because a `view` operand is a borrowed strided window rather
 * than a contiguous buffer and copying one out is what the slice exists to
 * remove. A stride is counted in ELEMENTS, never bytes, and is the step between
 * consecutive indices of the operand in the storage it borrows - so a whole
 * dynarray payload passes 1, a row of a row-major matrix also passes 1, and a
 * column of an m-by-n matrix passes n.
 *
 * Each such kernel branches once on its strides being all 1 and runs the loop it
 * ran before. That guard is the reason the contiguous path is not paid for at
 * all: a matrix ROW is stride 1, so the case this slice was written for reaches
 * the vectorized loop, and no caller has to know which loop it wants. The
 * exceptions are noted at the kernel that makes them, and each is a loop that
 * would not vectorize at any stride.
 *
 * The rank-2 kernels - matvec, matmul, transpose - and the operator-only
 * spscale take no stride: the operators stay dynarray-only, so no view reaches
 * them.
 *
 * BUCLE/RUNTIME-7 (7-G) adds the fused and reducing halves of the same
 * contract. `axpby` stops being operator-only - it is now also the `axpby_into`
 * builtin, so it joins the strided family - and `sum`, `min` and `max` join
 * `dot` and `norm` as whole-vector reductions. Nothing here is re-associated or
 * re-spelled on the way: the fused loop performs the same multiply and the same
 * addition the two passes it replaces performed, and `sum` accumulates
 * left to right because that is what the BUCHAR loop it replaces does.
 *
 * BUCLE/RUNTIME-7 (7-H) compiles this file, and only this file, at x86-64-v3
 * (DG-RT-G). It changes nothing written below: there is no intrinsic, no
 * pragma and no ISA assumption in the source, and the flag lives in
 * bucle_add_runtime_fragment's TARGET argument in CMakeLists.txt. What it
 * changes is the width clang's vectorizer chooses for the loops here - 256 bits
 * rather than 128 - which is a choice nothing downstream can revisit, because a
 * loop already vectorized narrow is not re-vectorized wide by the program's own
 * optimizer. Real-valued reductions stay scalar and left to right either way,
 * because no fast-math flag is in play, so a wider loop is faster and not
 * differently rounded.
 *
 * Dense storage is row-major throughout: A[i*n + j] for an m-by-n matrix.
 * CSR follows the 5-8a payload: row r occupies [rowptr[r], rowptr[r+1]), column
 * indices ascending within a row.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_workspace.h"
#include "buchar_rt_abi.h"

/* Exactly the generated header's index type, so a prototype and a definition
 * below are the same type rather than two spellings that happen to agree. */
typedef int64_t bu_i64;

/* BUCHAR/1-3G numeric-domain tags. These are language-local ABI values and
 * deliberately match buchar_sparse_rt.c: 0 integer, 1 real, 2 complex. A
 * complex result is always the fixed pair below; tags describe inputs only. */
typedef struct BucharLinalgComplex {
  double re;
  double im;
} BucharLinalgComplex;

enum {
  BUCHAR_LINALG_INTEGER = 0,
  BUCHAR_LINALG_REAL = 1,
  BUCHAR_LINALG_COMPLEX = 2
};

static BucharLinalgComplex buchar_linalg_load_number(
    const void* data, int64_t stride, int64_t domain, int64_t index) {
  BucharLinalgComplex value;
  value.im = 0.0;
  if (domain == BUCHAR_LINALG_COMPLEX)
    return ((const BucharLinalgComplex*)data)[index * stride];
  if (domain == BUCHAR_LINALG_REAL) {
    value.re = ((const double*)data)[index * stride];
    return value;
  }
  value.re = (double)((const int64_t*)data)[index * stride];
  return value;
}

static BucharLinalgComplex buchar_linalg_cadd(BucharLinalgComplex a,
                                               BucharLinalgComplex b) {
  BucharLinalgComplex value = {a.re + b.re, a.im + b.im};
  return value;
}

static BucharLinalgComplex buchar_linalg_cmul(BucharLinalgComplex a,
                                               BucharLinalgComplex b) {
  BucharLinalgComplex value = {
      a.re * b.re - a.im * b.im,
      a.re * b.im + a.im * b.re};
  return value;
}

static BucharLinalgComplex buchar_linalg_cdiv(BucharLinalgComplex a,
                                               BucharLinalgComplex b) {
  BucharLinalgComplex value;
  if (bucle_rt_abs_f64(b.re) >= bucle_rt_abs_f64(b.im)) {
    const double ratio = b.im / b.re;
    const double denominator = b.re + b.im * ratio;
    value.re = (a.re + a.im * ratio) / denominator;
    value.im = (a.im - a.re * ratio) / denominator;
  } else {
    const double ratio = b.re / b.im;
    const double denominator = b.im + b.re * ratio;
    value.re = (a.re * ratio + a.im) / denominator;
    value.im = (a.im * ratio - a.re) / denominator;
  }
  return value;
}

static BucharLinalgComplex buchar_linalg_cconj(BucharLinalgComplex value) {
  value.im = -value.im;
  return value;
}

void buchar_linalg_matvec_c128(void* out, void* a, int64_t a_domain,
                               void* x, int64_t x_domain, int64_t m,
                               int64_t n) {
  BucharLinalgComplex* y = (BucharLinalgComplex*)out;
  for (bu_i64 i = 0; i < m; ++i) {
    BucharLinalgComplex acc = {0.0, 0.0};
    for (bu_i64 j = 0; j < n; ++j)
      acc = buchar_linalg_cadd(
          acc, buchar_linalg_cmul(
                   buchar_linalg_load_number(a, 1, a_domain, i * n + j),
                   buchar_linalg_load_number(x, 1, x_domain, j)));
    y[i] = acc;
  }
}

void buchar_linalg_matmul_c128(void* out, void* a, int64_t a_domain,
                               void* b, int64_t b_domain, int64_t m,
                               int64_t k, int64_t n) {
  BucharLinalgComplex* c = (BucharLinalgComplex*)out;
  for (bu_i64 i = 0; i < m; ++i) {
    for (bu_i64 j = 0; j < n; ++j) {
      BucharLinalgComplex acc = {0.0, 0.0};
      for (bu_i64 p = 0; p < k; ++p)
        acc = buchar_linalg_cadd(
            acc, buchar_linalg_cmul(
                     buchar_linalg_load_number(a, 1, a_domain, i * k + p),
                     buchar_linalg_load_number(b, 1, b_domain, p * n + j)));
      c[i * n + j] = acc;
    }
  }
}

void buchar_linalg_axpby_c128(void* out, int64_t so, void* a,
                              int64_t sa, int64_t a_domain, void* s,
                              int64_t s_domain, void* b, int64_t sb,
                              int64_t b_domain, int64_t n) {
  BucharLinalgComplex* result = (BucharLinalgComplex*)out;
  const BucharLinalgComplex scale =
      buchar_linalg_load_number(s, 1, s_domain, 0);
  for (bu_i64 i = 0; i < n; ++i)
    result[i * so] = buchar_linalg_cadd(
        buchar_linalg_load_number(a, sa, a_domain, i),
        buchar_linalg_cmul(scale,
                           buchar_linalg_load_number(b, sb, b_domain, i)));
}

void buchar_linalg_scale_c128(void* out, int64_t so, void* a,
                              int64_t sa, int64_t a_domain, void* s,
                              int64_t s_domain, int64_t n) {
  BucharLinalgComplex* result = (BucharLinalgComplex*)out;
  const BucharLinalgComplex scale =
      buchar_linalg_load_number(s, 1, s_domain, 0);
  for (bu_i64 i = 0; i < n; ++i)
    result[i * so] = buchar_linalg_cmul(
        buchar_linalg_load_number(a, sa, a_domain, i), scale);
}

void buchar_linalg_divide_c128(void* out, int64_t so, void* a,
                               int64_t sa, int64_t a_domain, void* s,
                               int64_t s_domain, int64_t n) {
  BucharLinalgComplex* result = (BucharLinalgComplex*)out;
  const BucharLinalgComplex divisor =
      buchar_linalg_load_number(s, 1, s_domain, 0);
  for (bu_i64 i = 0; i < n; ++i)
    result[i * so] = buchar_linalg_cdiv(
        buchar_linalg_load_number(a, sa, a_domain, i), divisor);
}

void buchar_linalg_dot_c128(void* out, void* a, int64_t sa,
                            int64_t a_domain, void* b, int64_t sb,
                            int64_t b_domain, int64_t n) {
  BucharLinalgComplex acc = {0.0, 0.0};
  for (bu_i64 i = 0; i < n; ++i)
    acc = buchar_linalg_cadd(
        acc, buchar_linalg_cmul(
                 buchar_linalg_cconj(
                     buchar_linalg_load_number(a, sa, a_domain, i)),
                 buchar_linalg_load_number(b, sb, b_domain, i)));
  *(BucharLinalgComplex*)out = acc;
}

double buchar_linalg_norm_c128(void* a, int64_t sa, int64_t n) {
  double scale = 0.0;
  double sum = 1.0;
  double infinite = 0.0;
  int nonzero = 0;
  int sawInfinite = 0;
  for (bu_i64 i = 0; i < n; ++i) {
    const BucharLinalgComplex value =
        buchar_linalg_load_number(a, sa, BUCHAR_LINALG_COMPLEX, i);
    const double component[2] = {value.re, value.im};
    for (int k = 0; k < 2; ++k) {
      const double magnitude = bucle_rt_abs_f64(component[k]);
      if (magnitude != magnitude) return magnitude;
      if (bucle_rt_isinf(magnitude)) {
        sawInfinite = 1;
        infinite = magnitude;
        continue;
      }
      if (magnitude == 0.0) continue;
      nonzero = 1;
      if (scale < magnitude) {
        const double ratio = scale / magnitude;
        sum = 1.0 + sum * ratio * ratio;
        scale = magnitude;
      } else {
        const double ratio = magnitude / scale;
        sum += ratio * ratio;
      }
    }
  }
  if (sawInfinite) return infinite;
  return nonzero ? scale * bucle_rt_sqrt(sum) : 0.0;
}

void buchar_linalg_outer_c128(void* out, void* a, int64_t sa,
                              int64_t a_domain, void* b, int64_t sb,
                              int64_t b_domain, int64_t m, int64_t n) {
  BucharLinalgComplex* c = (BucharLinalgComplex*)out;
  for (bu_i64 i = 0; i < m; ++i)
    for (bu_i64 j = 0; j < n; ++j)
      c[i * n + j] = buchar_linalg_cmul(
          buchar_linalg_load_number(a, sa, a_domain, i),
          buchar_linalg_load_number(b, sb, b_domain, j));
}

void buchar_linalg_transpose_c128(void* out, void* a, int64_t m,
                                  int64_t n, int64_t conjugate) {
  BucharLinalgComplex* c = (BucharLinalgComplex*)out;
  const BucharLinalgComplex* source = (const BucharLinalgComplex*)a;
  for (bu_i64 j = 0; j < n; ++j)
    for (bu_i64 i = 0; i < m; ++i)
      c[j * m + i] = conjugate ? buchar_linalg_cconj(source[i * n + j])
                               : source[i * n + j];
}

void buchar_linalg_hadamard_c128(void* out, int64_t so, void* a,
                                 int64_t sa, int64_t a_domain, void* b,
                                 int64_t sb, int64_t b_domain, int64_t n) {
  BucharLinalgComplex* c = (BucharLinalgComplex*)out;
  for (bu_i64 i = 0; i < n; ++i)
    c[i * so] = buchar_linalg_cmul(
        buchar_linalg_load_number(a, sa, a_domain, i),
        buchar_linalg_load_number(b, sb, b_domain, i));
}

void buchar_linalg_axpy_c128(void* y, int64_t sy, void* s,
                             int64_t s_domain, void* x, int64_t sx,
                             int64_t x_domain, int64_t n) {
  BucharLinalgComplex* result = (BucharLinalgComplex*)y;
  const BucharLinalgComplex scale =
      buchar_linalg_load_number(s, 1, s_domain, 0);
  for (bu_i64 i = 0; i < n; ++i)
    result[i * sy] = buchar_linalg_cadd(
        result[i * sy],
        buchar_linalg_cmul(scale,
                           buchar_linalg_load_number(x, sx, x_domain, i)));
}

void buchar_linalg_fill_c128(void* out, int64_t so, void* value,
                             int64_t value_domain, int64_t n) {
  BucharLinalgComplex* result = (BucharLinalgComplex*)out;
  const BucharLinalgComplex fill =
      buchar_linalg_load_number(value, 1, value_domain, 0);
  for (bu_i64 i = 0; i < n; ++i) result[i * so] = fill;
}

void buchar_linalg_copy_c128(void* out, int64_t so, void* source,
                             int64_t ss, int64_t source_domain, int64_t n) {
  BucharLinalgComplex* result = (BucharLinalgComplex*)out;
  for (bu_i64 i = 0; i < n; ++i)
    result[i * so] =
        buchar_linalg_load_number(source, ss, source_domain, i);
}

/* ── dense kernels ──────────────────────────────────────────────────────── */

/* y[m] = A[m*n] * x[n] */
void buchar_linalg_matvec_f64(double* restrict y, const double* restrict a,
                              const double* restrict x, int64_t m, int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    double acc = 0.0;
    const double* row = a + i * n;
    for (bu_i64 j = 0; j < n; ++j) acc += row[j] * x[j];
    y[i] = acc;
  }
}

/* c[m*n] = a[m*k] * b[k*n].
 * Loop order i-k-j rather than the textbook i-j-k: the inner loop then walks
 * both b and c contiguously, which is the difference between streaming and
 * striding for any matrix that does not fit in cache. */
void buchar_linalg_matmul_f64(double* restrict c, const double* restrict a,
                              const double* restrict b, int64_t m, int64_t k,
                              int64_t n) {
  bucle_rt_zero(c, (size_t)(m * n) * sizeof(double));
  for (bu_i64 i = 0; i < m; ++i) {
    double* crow = c + i * n;
    const double* arow = a + i * k;
    for (bu_i64 p = 0; p < k; ++p) {
      const double aip = arow[p];
      if (aip == 0.0) continue;
      const double* brow = b + p * n;
      for (bu_i64 j = 0; j < n; ++j) crow[j] += aip * brow[j];
    }
  }
}

/* out[n] = a[n] + s*b[n].
 *
 * Two callers with one shape. The `+` and `-` operators reach it with s = 1.0
 * and s = -1.0 and a freshly allocated destination; BUCLE/RUNTIME-7 (7-G) adds
 * the `axpby_into` builtin, which is the same expression with the destination
 * named and the scale a runtime value. Both spellings the standard library used
 * to need two passes for - `d = b - A*x` written as copy-then-axpy, and
 * `d = r + beta*d` written as scale-then-axpy - are this one loop.
 *
 * The fused form reads and writes the destination once instead of twice, which
 * is the whole gain: these vectors do not fit in cache in any problem worth
 * solving, so the second pass is a second trip to memory rather than a second
 * pass over registers.
 *
 * Arithmetic, stated rather than assumed. `a[i] + s*b[i]` is one multiply and
 * one add in the source order the two-pass spelling had, so the fused kernel
 * computes what the loop it replaces computed - the addition is commutative and
 * the multiply is the same multiply. What the C statement permits is
 * CONTRACTION into an fma, which would round once where the two-pass rounds
 * twice; every other kernel in this file already permits it (dot, axpy and
 * matvec all emit llvm.fmuladd), the current fragment target has no FMA so the
 * intrinsic expands to a separate multiply and add, and DG-RT-G's move to
 * x86-64-v3 in 7-H is where that stops being true. 7-J owns the contraction
 * contract; this kernel is not an exception to it in either direction.
 *
 * No `restrict`: `axpby_into(r, beta, d, ref d)` aliases the destination with
 * the second operand by design, and the operators alias nothing. */
void buchar_linalg_axpby_f64(double* out, int64_t so, const double* a,
                             int64_t sa, const double* b, int64_t sb, double s,
                             int64_t n) {
  if (so == 1 && sa == 1 && sb == 1) {
    for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] + s * b[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) out[i * so] = a[i * sa] + s * b[i * sb];
}

/* out[n] = a[n] * s */
void buchar_linalg_scale_f64(double* out, int64_t so, const double* a,
                             int64_t sa, double s, int64_t n) {
  if (so == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] * s;
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) out[i * so] = a[i * sa] * s;
}

/* Integer twins. `int` elements are admitted by semantics, and i64 and f64 are
 * both eight bytes, so the width cannot tell the two apart — the caller selects
 * the kernel from the element type it already knows. */
void buchar_linalg_matvec_i64(int64_t* restrict y, const int64_t* restrict a,
                              const int64_t* restrict x, int64_t m,
                              int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 acc = 0;
    const bu_i64* row = a + i * n;
    for (bu_i64 j = 0; j < n; ++j) acc += row[j] * x[j];
    y[i] = acc;
  }
}

void buchar_linalg_matmul_i64(int64_t* restrict c, const int64_t* restrict a,
                              const int64_t* restrict b, int64_t m, int64_t k,
                              int64_t n) {
  bucle_rt_zero(c, (size_t)(m * n) * sizeof(bu_i64));
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64* crow = c + i * n;
    const bu_i64* arow = a + i * k;
    for (bu_i64 p = 0; p < k; ++p) {
      const bu_i64 aip = arow[p];
      if (aip == 0) continue;
      const bu_i64* brow = b + p * n;
      for (bu_i64 j = 0; j < n; ++j) crow[j] += aip * brow[j];
    }
  }
}

void buchar_linalg_axpby_i64(int64_t* out, int64_t so, const int64_t* a,
                             int64_t sa, const int64_t* b, int64_t sb,
                             int64_t s, int64_t n) {
  if (so == 1 && sa == 1 && sb == 1) {
    for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] + s * b[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) out[i * so] = a[i * sa] + s * b[i * sb];
}

void buchar_linalg_scale_i64(int64_t* out, int64_t so, const int64_t* a,
                             int64_t sa, int64_t s, int64_t n) {
  if (so == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] * s;
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) out[i * so] = a[i * sa] * s;
}

/* out[n] = a[n] / s.
 *
 * BUCLE/RUNTIME-7 (7-F): the division is real, and that is the entire point of
 * the kernel existing beside `scale`. `scale_into(1/s, a, ref d)` computes
 * x * (1/s), which is not x / s in binary64, so a standard-library loop that
 * divides could not be spelled as a kernel without changing the arithmetic. The
 * two GMRES basis normalisations are exactly that loop.
 *
 * Both twins follow the language's own `/`: IEEE-754 for reals, so a zero
 * divisor yields an infinity or a NaN rather than trapping, and truncating for
 * integers, matching `let q: int = 7 / 2;` giving 3. An integer zero divisor is
 * undefined here for the same reason it is undefined for the scalar operator -
 * this adds no new hazard class, and DG-RT-J's answer covers the operator and
 * this kernel together when 7-J implements it.
 *
 * Neither destination carries `restrict`: the standard library divides in place. */
void buchar_linalg_divide_f64(double* out, int64_t so, const double* a,
                              int64_t sa, double s, int64_t n) {
  if (so == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] / s;
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) out[i * so] = a[i * sa] / s;
}

void buchar_linalg_divide_i64(int64_t* out, int64_t so, const int64_t* a,
                              int64_t sa, int64_t s, int64_t n) {
  if (so == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) out[i] = a[i] / s;
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) out[i * so] = a[i * sa] / s;
}

/* ── named kernels behind the builtins (DG-5-Z) ─────────────────────────── */

/* Inner product. Also reachable as `a * b`; both spellings lower to this. */
double buchar_linalg_dot_f64(const double* a, int64_t sa, const double* b,
                             int64_t sb, int64_t n) {
  double acc = 0.0;
  if (sa == 1 && sb == 1) {
    for (bu_i64 i = 0; i < n; ++i) acc += a[i] * b[i];
    return acc;
  }
  for (bu_i64 i = 0; i < n; ++i) acc += a[i * sa] * b[i * sb];
  return acc;
}

bu_i64 buchar_linalg_dot_i64(const int64_t* a, int64_t sa, const int64_t* b,
                             int64_t sb, int64_t n) {
  bu_i64 acc = 0;
  if (sa == 1 && sb == 1) {
    for (bu_i64 i = 0; i < n; ++i) acc += a[i] * b[i];
    return acc;
  }
  for (bu_i64 i = 0; i < n; ++i) acc += a[i * sa] * b[i * sb];
  return acc;
}

/* Euclidean 2-norm. Computed without an explicit sqrt of a possibly huge sum:
 * scaling by the running maximum keeps `norm(v)` finite when the squares would
 * overflow, which is the difference between a working and a useless norm in an
 * iterative solver's stopping test. */
double buchar_linalg_norm_f64(const double* a, int64_t sa, int64_t n) {
  /* BUCLE/RUNTIME-7 (7-D): non-finite operands are settled before the scaled
   * recurrence runs, because the recurrence cannot represent either answer and
   * got both wrong in ways that read as success:
   *
   *   all NaN    ->  0.0    every comparison against a NaN is false, so the
   *                         running maximum never fired, `scale` stayed 0, and
   *                         the "nothing but zeros" arm answered 0. A solver
   *                         testing this residual against a tolerance saw
   *                         convergence and returned ns_success on a NaN answer.
   *   two Inf    ->  NaN    the second infinity took the `else` arm, where
   *                         Inf/Inf is NaN and poisoned the running sum.
   *
   * One infinity was already right, and a NaN mixed with finite values was too,
   * which is what let both defects survive: they need a whole vector of one
   * kind to show.
   *
   * The tests are arithmetic rather than <math.h> classifiers, which a fragment
   * has no door to: `v != v` holds only for NaN, and for a non-zero x,
   * `x * 0.5 == x` holds only for an infinity. Both are measured to survive -O2
   * here - clang may not fold them without -ffinite-math-only, which this
   * fragment is not built with.
   *
   * Each returns the observed value rather than a synthesized one, so a NaN
   * keeps its payload and no infinity constant is needed. */
  double scale = 0.0, ssq = 1.0, infinite = 0.0;
  int sawInfinite = 0;
  /* 7-F: no unit-stride fast path here, and the reason is measured rather than
   * assumed. Three data-dependent branches per element keep this loop scalar at
   * every stride, so the index multiply is noise beside them - unlike the
   * elementwise kernels below, whose contiguous loops vectorize and therefore
   * do carry the guard. */
  for (bu_i64 i = 0; i < n; ++i) {
    const double v = a[i * sa];
    if (v != v) return v;                    /* NaN dominates everything */
    const double x = v < 0.0 ? -v : v;
    if (x == 0.0) continue;
    if (x * 0.5 == x) {                      /* infinite; keep scanning for a
                                              * NaN, which would outrank it */
      sawInfinite = 1;
      infinite = x;
      continue;
    }
    if (scale < x) {
      const double r = scale / x;
      ssq = 1.0 + ssq * r * r;
      scale = x;
    } else {
      const double r = x / scale;
      ssq += r * r;
    }
  }
  if (sawInfinite) return infinite;
  if (scale == 0.0) return 0.0;
  /* sqrt without <math.h>: the platform wrapper defers to the compiler's
   * builtin, which lowers to sqrtsd rather than a libm call. */
  return scale * bucle_rt_sqrt(ssq);
}

/* BUCLE/RUNTIME-7 (7-D): set and copy, as themselves rather than as arithmetic.
 *
 * The standard library spelled both through `scale_into`, and one of the two
 * was wrong for it. Clearing was `scale_into(0., d, ref d)`, and multiplying by
 * zero does not clear: 0 * Inf and 0 * NaN are both NaN, so a workspace vector
 * that had gone non-finite stayed non-finite through the clear that was meant
 * to reset it, and the next iteration started from poison. Copying was
 * `scale_into(1., s, ref d)`, which is numerically correct - 1 * x is x for
 * every x including NaN and -0.0 - but spends a multiply per element on a move
 * the compiler would otherwise turn into memcpy.
 *
 * Neither reads the destination, so both are correct under exact overlap and
 * neither destination carries `restrict`. */
void buchar_linalg_fill_f64(double* d, int64_t sd, double value, int64_t n) {
  if (sd == 1) {
    for (bu_i64 i = 0; i < n; ++i) d[i] = value;
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) d[i * sd] = value;
}

void buchar_linalg_fill_i64(int64_t* d, int64_t sd, int64_t value, int64_t n) {
  if (sd == 1) {
    for (bu_i64 i = 0; i < n; ++i) d[i] = value;
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) d[i * sd] = value;
}

void buchar_linalg_copy_f64(double* d, int64_t sd, const double* a, int64_t sa,
                            int64_t n) {
  if (sd == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) d[i] = a[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) d[i * sd] = a[i * sa];
}

void buchar_linalg_copy_i64(int64_t* d, int64_t sd, const int64_t* a,
                            int64_t sa, int64_t n) {
  if (sd == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) d[i] = a[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) d[i * sd] = a[i * sa];
}

/* ── the elementwise map family (7-K) ────────────────────────────────────────
 *
 * DG-RT-K resolved to option (a): one kernel per member, shaped exactly like
 * `copy_into` because that is what these are - a move with a function applied
 * on the way. The gate's own argument against them was that the kernel "would
 * buy one call per vector instead of one per element", and that undersells two
 * of the three things it buys.
 *
 * WHAT IT ACTUALLY BUYS. Each body calls a `bucle_rt_*` door, not the
 * `bucle_math_*` symbol - the "share the door" half of the mechanism
 * bucle_math_rt.c's header states, and the same choice pascal_sqrt already
 * makes. A door is `always_inline`, so:
 *
 *   - sqrt and abs become instructions inside the loop, and at this fragment's
 *     x86-64-v3 target (7-H) the loop then vectorizes: the emitted bitcode is
 *     llvm.sqrt.v4f64 and llvm.fabs.v4f64 over `<4 x double>`. The language's
 *     own `for i: d[i] = sqrt(v[i]);` cannot reach that, because since
 *     RUNTIME-1 the scalar builtin's `bucle_math_sqrt` lives in
 *     program_runtime.obj and is a call across an object boundary that no later
 *     pass can inline back.
 *   - the other thirteen stay one CRT call per element, exactly as the language
 *     loop is, and save only the loop's own overhead. This is the honest half
 *     of the gate's objection and it stands: there is no vector math library
 *     here, and 7-J's `-ffp-contract=off` is not fast-math.
 *
 * WHY floor AND ceil ARE IN THE SECOND GROUP, which is the one result here that
 * is a choice rather than a fact. `__builtin_floor` would lower to llvm.floor
 * and vectorize to vroundpd exactly as sqrt does - but 7-I added
 * `-fno-builtin-floor` and `-fno-builtin-ceil` to the fragment build precisely
 * so the emitted bitcode NAMES its CRT dependency rather than hiding it behind
 * an intrinsic, which is what makes the CRT-surface audit readable and what
 * jit.cpp resolves by hand. Reversing that here would trade an ownership
 * property the campaign spent a slice establishing for two vectorized loops
 * nothing in the corpus calls. It is recorded as a finding instead.
 *
 * WHY NO `restrict`, and it is the same reason as every other elementwise
 * kernel above: `sqrt_into(v, ref v)` is a legal and expected call.
 *
 * WHY A MACRO. Sixteen bodies that differ in one token. The prototypes are
 * still generated from buchar_abi.json into buchar_rt_abi.h and still checked
 * against these definitions by the compiler, so the macro shortens the file
 * without weakening what DG-RT-C made the description responsible for. */

#define BUCHAR_LINALG_MAP_F64(NAME, DOOR)                                     \
  void buchar_linalg_##NAME##_f64(double* d, int64_t sd, const double* a,     \
                                  int64_t sa, int64_t n) {                    \
    if (sd == 1 && sa == 1) {                                                 \
      for (bu_i64 i = 0; i < n; ++i) d[i] = DOOR(a[i]);                       \
      return;                                                                 \
    }                                                                         \
    for (bu_i64 i = 0; i < n; ++i) d[i * sd] = DOOR(a[i * sa]);               \
  }

/* Algebraic members. sqrt and abs vectorize; floor and ceil are CRT calls,
 * deliberately - see the note above. */
BUCHAR_LINALG_MAP_F64(sqrt,  bucle_rt_sqrt)
BUCHAR_LINALG_MAP_F64(abs,   bucle_rt_abs_f64)
BUCHAR_LINALG_MAP_F64(floor, bucle_rt_floor)
BUCHAR_LINALG_MAP_F64(ceil,  bucle_rt_ceil)

/* Transcendental members: one CRT call per element, and the loop is the gain. */
BUCHAR_LINALG_MAP_F64(sin,   bucle_rt_sin)
BUCHAR_LINALG_MAP_F64(cos,   bucle_rt_cos)
BUCHAR_LINALG_MAP_F64(tan,   bucle_rt_tan)
BUCHAR_LINALG_MAP_F64(asin,  bucle_rt_asin)
BUCHAR_LINALG_MAP_F64(acos,  bucle_rt_acos)
BUCHAR_LINALG_MAP_F64(atan,  bucle_rt_atan)
BUCHAR_LINALG_MAP_F64(exp,   bucle_rt_exp)
BUCHAR_LINALG_MAP_F64(ln,    bucle_rt_log)
BUCHAR_LINALG_MAP_F64(log10, bucle_rt_log10)
BUCHAR_LINALG_MAP_F64(expm1, bucle_rt_expm1)
BUCHAR_LINALG_MAP_F64(log1p, bucle_rt_log1p)

#undef BUCHAR_LINALG_MAP_F64

/* The family's one integer twin, and the one place 7-K departs from DG-RT-K's
 * "f64 only". That restriction is argued from transcendentals - `sin` over an
 * `int` vector has no meaning and no destination to land in - and magnitude is
 * not one of them: the scalar `abs` returns `arg0`, so `abs(x)` over an int is
 * an int today, and an `abs_into` that declined an int vector would be the one
 * member whose whole-vector form is narrower than its per-element form.
 *
 * The negation is written through unsigned exactly as buchar_abs_i64 writes it,
 * so INT64_MIN maps to itself rather than trapping. 7-J's `-fwrapv` would make
 * the plain `-x` defined too; the unsigned spelling says so without depending
 * on a build flag. */
void buchar_linalg_abs_i64(int64_t* d, int64_t sd, const int64_t* a, int64_t sa,
                           int64_t n) {
  if (sd == 1 && sa == 1) {
    for (bu_i64 i = 0; i < n; ++i)
      d[i] = a[i] < 0 ? (int64_t)(0u - (uint64_t)a[i]) : a[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) {
    const int64_t x = a[i * sa];
    d[i * sd] = x < 0 ? (int64_t)(0u - (uint64_t)x) : x;
  }
}

/* Integer twin. Returns double, not an integer: a 2-norm is a square root, and
 * rounding it to an integer would be a silently wrong answer rather than a
 * cheaper one. Semantics types `norm(vector[int])` as `float` to match. */
double buchar_linalg_norm_i64(const int64_t* a, int64_t sa, int64_t n) {
  double ssq = 0.0;
  for (bu_i64 i = 0; i < n; ++i) {
    const double x = (double)a[i * sa];
    ssq += x * x;
  }
  return bucle_rt_sqrt(ssq);
}

/* BUCHAR/1-76: unsigned twin. A `uint64` element at or above 2^63 converts to
 * double by magnitude, where the signed conversion read it as negative. */
double buchar_linalg_norm_u64(const uint64_t* a, int64_t sa, int64_t n) {
  double ssq = 0.0;
  for (bu_i64 i = 0; i < n; ++i) {
    const double x = (double)a[i * sa];
    ssq += x * x;
  }
  return bucle_rt_sqrt(ssq);
}

/* -- whole-vector reductions (BUCLE/RUNTIME-7, 7-G) ---------------------- */

/* Three reductions beside `dot` and `norm`, each collapsing a rank-1 operand to
 * one scalar. They exist for the reason the elementwise kernels do: written out
 * in BUCHAR, `for i in range(n): if v[i] < best: best = v[i];` costs a
 * bounds-checked runtime call per element and never vectorizes, while the same
 * loop here is one call and, for the integer twins, a vector reduction.
 *
 * Each carries the unit-stride guard, so a matrix row or column reduces where it
 * lies. The f64 loops do not vectorize at either stride - reassociating a
 * floating-point reduction is not permitted at these flags, and must not be,
 * since it would change the answer - but the guard still removes an index
 * multiply per element, which is what it removes for `dot`.
 *
 * An empty operand is the caller's error rather than an answer: `sum` has an
 * identity and returns it, while `minimum` and `maximum` have none, so lowering
 * traps before the call rather than letting a kernel invent an extremum. */

/* Naive left-to-right accumulation, which is what it must be: a BUCHAR loop
 * spelling `total = total + v[i]` sums in exactly this order, and a kernel
 * replacing that loop reports the same digits. Pairwise or compensated
 * summation is a different (better) answer and would belong to a differently
 * named builtin. */
double buchar_linalg_sum_f64(const double* a, int64_t sa, int64_t n) {
  double acc = 0.0;
  if (sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) acc += a[i];
    return acc;
  }
  for (bu_i64 i = 0; i < n; ++i) acc += a[i * sa];
  return acc;
}

/* The integer twin wraps on overflow exactly as `+` does, which is the same
 * choice `dot` already made: a kernel is not the place a language acquires a
 * new arithmetic. */
bu_i64 buchar_linalg_sum_i64(const int64_t* a, int64_t sa, int64_t n) {
  bu_i64 acc = 0;
  if (sa == 1) {
    for (bu_i64 i = 0; i < n; ++i) acc += a[i];
    return acc;
  }
  for (bu_i64 i = 0; i < n; ++i) acc += a[i * sa];
  return acc;
}

/* Smallest and largest element.
 *
 * The non-finite rule (7-D, rule 2) applies, and applies differently to a
 * SELECTION than it does to a combining reduction. A NaN anywhere gives NaN,
 * because a NaN is unordered against everything and no selection over it means
 * anything - and because a workspace holding one is exactly the poison 7-D
 * exists to stop a solver reading as a number. An infinity is not special: it
 * wins when it is the extremum and loses when it is not, so `maximum` of
 * [1.0, -inf] is 1.0 rather than an infinity. Both return the value observed in
 * the buffer, so a NaN keeps its payload.
 *
 * Recorded because it is a real divergence and not an oversight: the SCALAR
 * builtins `min(a, b)` and `max(a, b)` lower to libm `fmin`/`fmax`, which
 * return the non-NaN operand and therefore hide a NaN rather than reporting
 * it. Whether the two-argument form should keep IEEE minNum semantics while the
 * whole-vector form propagates is a floating-point contract question, which is
 * 7-J's; this kernel takes the reading that does not lose a NaN, matching every
 * other reduction in this file. */
double buchar_linalg_min_f64(const double* a, int64_t sa, int64_t n) {
  double best = a[0];
  if (best != best) return best;
  if (sa == 1) {
    for (bu_i64 i = 1; i < n; ++i) {
      const double v = a[i];
      if (v != v) return v;
      if (v < best) best = v;
    }
    return best;
  }
  for (bu_i64 i = 1; i < n; ++i) {
    const double v = a[i * sa];
    if (v != v) return v;
    if (v < best) best = v;
  }
  return best;
}

double buchar_linalg_max_f64(const double* a, int64_t sa, int64_t n) {
  double best = a[0];
  if (best != best) return best;
  if (sa == 1) {
    for (bu_i64 i = 1; i < n; ++i) {
      const double v = a[i];
      if (v != v) return v;
      if (best < v) best = v;
    }
    return best;
  }
  for (bu_i64 i = 1; i < n; ++i) {
    const double v = a[i * sa];
    if (v != v) return v;
    if (best < v) best = v;
  }
  return best;
}

bu_i64 buchar_linalg_min_i64(const int64_t* a, int64_t sa, int64_t n) {
  bu_i64 best = a[0];
  if (sa == 1) {
    for (bu_i64 i = 1; i < n; ++i) if (a[i] < best) best = a[i];
    return best;
  }
  for (bu_i64 i = 1; i < n; ++i) if (a[i * sa] < best) best = a[i * sa];
  return best;
}

bu_i64 buchar_linalg_max_i64(const int64_t* a, int64_t sa, int64_t n) {
  bu_i64 best = a[0];
  if (sa == 1) {
    for (bu_i64 i = 1; i < n; ++i) if (best < a[i]) best = a[i];
    return best;
  }
  for (bu_i64 i = 1; i < n; ++i) if (best < a[i * sa]) best = a[i * sa];
  return best;
}

/* BUCHAR/1-76: the unsigned twins, for a `uint64` element. The element type is
 * the answer's type, so a `uint64` vector's extremum is read by magnitude: the
 * signed compare above put 2^63 below 2^62. The 64-bit element is the same
 * width either way, so only the comparison and the conversion to double differ;
 * `sum` and `dot` wrap identically and keep their one integer kernel. */
uint64_t buchar_linalg_min_u64(const uint64_t* a, int64_t sa, int64_t n) {
  uint64_t best = a[0];
  if (sa == 1) {
    for (bu_i64 i = 1; i < n; ++i) if (a[i] < best) best = a[i];
    return best;
  }
  for (bu_i64 i = 1; i < n; ++i) if (a[i * sa] < best) best = a[i * sa];
  return best;
}

uint64_t buchar_linalg_max_u64(const uint64_t* a, int64_t sa, int64_t n) {
  uint64_t best = a[0];
  if (sa == 1) {
    for (bu_i64 i = 1; i < n; ++i) if (best < a[i]) best = a[i];
    return best;
  }
  for (bu_i64 i = 1; i < n; ++i) if (best < a[i * sa]) best = a[i * sa];
  return best;
}

/* c[m*n] = a[m] (x) b[n] — the outer product, rank 1 + rank 1 -> rank 2. */
/* 7-F: `c` carries no stride because it is never a view - the outer product
 * always returns a value, so lowering allocates the destination and it is
 * contiguous by construction. `a` is read once per row, so its stride is
 * applied unconditionally; `b` is read in the inner loop, so that one gets the
 * guard. */
void buchar_linalg_outer_f64(double* restrict c, const double* restrict a,
                             int64_t sa, const double* restrict b, int64_t sb,
                             int64_t m, int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    const double ai = a[i * sa];
    double* row = c + i * n;
    if (sb == 1) {
      for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j];
    } else {
      for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j * sb];
    }
  }
}

void buchar_linalg_outer_i64(int64_t* restrict c, const int64_t* restrict a,
                             int64_t sa, const int64_t* restrict b, int64_t sb,
                             int64_t m, int64_t n) {
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 ai = a[i * sa];
    bu_i64* row = c + i * n;
    if (sb == 1) {
      for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j];
    } else {
      for (bu_i64 j = 0; j < n; ++j) row[j] = ai * b[j * sb];
    }
  }
}

/* c[n*m] = transpose of a[m*n]. Writes contiguously and reads with a stride:
 * the opposite choice reads contiguously and scatters, and scattered stores are
 * the more expensive half on every machine this targets. */
void buchar_linalg_transpose_f64(double* restrict c, const double* restrict a,
                                 int64_t m, int64_t n) {
  for (bu_i64 j = 0; j < n; ++j) {
    double* row = c + j * m;
    for (bu_i64 i = 0; i < m; ++i) row[i] = a[i * n + j];
  }
}

void buchar_linalg_transpose_i64(int64_t* restrict c,
                                 const int64_t* restrict a, int64_t m,
                                 int64_t n) {
  for (bu_i64 j = 0; j < n; ++j) {
    bu_i64* row = c + j * m;
    for (bu_i64 i = 0; i < m; ++i) row[i] = a[i * n + j];
  }
}

/* Elementwise (Hadamard) product — what `*` deliberately does not mean. */
void buchar_linalg_hadamard_f64(double* c, int64_t sc, const double* a,
                                int64_t sa, const double* b, int64_t sb,
                                int64_t n) {
  if (sc == 1 && sa == 1 && sb == 1) {
    for (bu_i64 i = 0; i < n; ++i) c[i] = a[i] * b[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) c[i * sc] = a[i * sa] * b[i * sb];
}

void buchar_linalg_hadamard_i64(int64_t* c, int64_t sc, const int64_t* a,
                                int64_t sa, const int64_t* b, int64_t sb,
                                int64_t n) {
  if (sc == 1 && sa == 1 && sb == 1) {
    for (bu_i64 i = 0; i < n; ++i) c[i] = a[i] * b[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) c[i * sc] = a[i * sa] * b[i * sb];
}

/* y += s*x, in place. The one builtin that mutates rather than returning, which
 * is why it exists at all: the innermost update of every Krylov solver, where a
 * fresh vector per iteration is the allocation that dominates. */
void buchar_linalg_axpy_f64(double* y, int64_t sy, const double* x, int64_t sx,
                            double s, int64_t n) {
  if (sy == 1 && sx == 1) {
    for (bu_i64 i = 0; i < n; ++i) y[i] += s * x[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) y[i * sy] += s * x[i * sx];
}

void buchar_linalg_axpy_i64(int64_t* y, int64_t sy, const int64_t* x,
                            int64_t sx, int64_t s, int64_t n) {
  if (sy == 1 && sx == 1) {
    for (bu_i64 i = 0; i < n; ++i) y[i] += s * x[i];
    return;
  }
  for (bu_i64 i = 0; i < n; ++i) y[i * sy] += s * x[i * sx];
}

/* ── sparse kernels (CSR) ───────────────────────────────────────────────── */

/* y[m] = A * x[n], A in CSR with m rows. The result is dense: a sparse matrix
 * times a dense vector has no exploitable zero pattern. */
/* 7-F: rowptr, colidx and vals are CSR buffers owned by the sparse payload and
 * can never be a view, so only the two dense operands carry a stride. `x` is
 * indexed through colidx inside the hot loop, which is the one place a runtime
 * multiply per nonzero would show, so the guard covers it. */
void buchar_linalg_spmv_f64(double* restrict y, int64_t sy,
                            const int64_t* restrict rowptr,
                            const int64_t* restrict colidx,
                            const double* restrict vals,
                            const double* restrict x, int64_t sx, int64_t m) {
  if (sy == 1 && sx == 1) {
    for (bu_i64 i = 0; i < m; ++i) {
      double acc = 0.0;
      const bu_i64 end = rowptr[i + 1];
      for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p]];
      y[i] = acc;
    }
    return;
  }
  for (bu_i64 i = 0; i < m; ++i) {
    double acc = 0.0;
    const bu_i64 end = rowptr[i + 1];
    for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p] * sx];
    y[i * sy] = acc;
  }
}

void buchar_linalg_spmv_i64(int64_t* restrict y, int64_t sy,
                            const int64_t* restrict rowptr,
                            const int64_t* restrict colidx,
                            const int64_t* restrict vals,
                            const int64_t* restrict x, int64_t sx, int64_t m) {
  if (sy == 1 && sx == 1) {
    for (bu_i64 i = 0; i < m; ++i) {
      bu_i64 acc = 0;
      const bu_i64 end = rowptr[i + 1];
      for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p]];
      y[i] = acc;
    }
    return;
  }
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 acc = 0;
    const bu_i64 end = rowptr[i + 1];
    for (bu_i64 p = rowptr[i]; p < end; ++p) acc += vals[p] * x[colidx[p] * sx];
    y[i * sy] = acc;
  }
}

void buchar_linalg_spmv_c128(void* y, int64_t sy,
                             const int64_t* restrict rowptr,
                             const int64_t* restrict colidx,
                             void* vals, int64_t valsDomain,
                             void* x, int64_t sx, int64_t xDomain,
                             int64_t m) {
  BucharLinalgComplex* out = (BucharLinalgComplex*)y;
  for (bu_i64 i = 0; i < m; ++i) {
    BucharLinalgComplex acc = {0.0, 0.0};
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
      const BucharLinalgComplex av =
          buchar_linalg_load_number(vals, 1, valsDomain, p);
      const BucharLinalgComplex xv =
          buchar_linalg_load_number(x, sx, xDomain, colidx[p]);
      acc = buchar_linalg_cadd(acc, buchar_linalg_cmul(av, xv));
    }
    out[i * sy] = acc;
  }
}

/* y[n] = transpose(A) * x[m], A in CSR. This traverses CSR directly: each
 * stored A[i,j] contributes A[i,j] * x[i] to y[j], so no CSC or materialised
 * transpose is needed. Structural kernels do not admit overlap (DG-RT-F).
 * The destination is cleared because every output entry is an accumulation
 * target rather than one complete CSR row. */
void buchar_linalg_spmvt_f64(double* restrict y, int64_t sy,
                             const int64_t* restrict rowptr,
                             const int64_t* restrict colidx,
                             const double* restrict vals,
                             const double* restrict x, int64_t sx,
                             int64_t m, int64_t n) {
  for (bu_i64 j = 0; j < n; ++j) y[j * sy] = 0.0;
  for (bu_i64 i = 0; i < m; ++i) {
    const double xi = x[i * sx];
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p)
      y[colidx[p] * sy] += vals[p] * xi;
  }
}

void buchar_linalg_spmvt_i64(int64_t* restrict y, int64_t sy,
                             const int64_t* restrict rowptr,
                             const int64_t* restrict colidx,
                             const int64_t* restrict vals,
                             const int64_t* restrict x, int64_t sx,
                             int64_t m, int64_t n) {
  for (bu_i64 j = 0; j < n; ++j) y[j * sy] = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 xi = x[i * sx];
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p)
      y[colidx[p] * sy] += vals[p] * xi;
  }
}

void buchar_linalg_spmvt_c128(void* y, int64_t sy,
                              const int64_t* restrict rowptr,
                              const int64_t* restrict colidx,
                              void* vals, int64_t valsDomain,
                              void* x, int64_t sx, int64_t xDomain,
                              int64_t m, int64_t n) {
  BucharLinalgComplex* out = (BucharLinalgComplex*)y;
  for (bu_i64 j = 0; j < n; ++j) {
    out[j * sy].re = 0.0;
    out[j * sy].im = 0.0;
  }
  for (bu_i64 i = 0; i < m; ++i) {
    const BucharLinalgComplex xv =
        buchar_linalg_load_number(x, sx, xDomain, i);
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
      const BucharLinalgComplex av =
          buchar_linalg_load_number(vals, 1, valsDomain, p);
      const bu_i64 j = colidx[p] * sy;
      out[j] = buchar_linalg_cadd(out[j], buchar_linalg_cmul(av, xv));
    }
  }
}

/* Materialise transpose(A) as canonical CSR. Counting source columns gives the
 * result row offsets; visiting source rows in ascending order then emits each
 * result row's column indices in ascending order, so no sort or public CSC form
 * is needed. Values are copied at their declared byte width. */
static bucle_rt_status sparse_transpose_impl(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const void* restrict vals, int64_t m, int64_t n, int64_t elemSize) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  const bu_i64 nnz = rowptr[m];
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, n + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, nnz, sizeof(bu_i64));
  void* vv = bucle_rt_ws_result(&ws, nnz, (size_t)elemSize);
  bu_i64* cursor = (bu_i64*)bucle_rt_ws_scratch(&ws, n, sizeof(bu_i64));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));

  for (bu_i64 j = 0; j <= n; ++j) rp[j] = 0;
  for (bu_i64 p = 0; p < nnz; ++p) ++rp[colidx[p] + 1];
  for (bu_i64 j = 0; j < n; ++j) rp[j + 1] += rp[j];
  for (bu_i64 j = 0; j < n; ++j) cursor[j] = rp[j];

  for (bu_i64 i = 0; i < m; ++i) {
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
      const bu_i64 at = cursor[colidx[p]]++;
      ci[at] = i;
      for (bu_i64 b = 0; b < elemSize; ++b)
        ((char*)vv)[at * elemSize + b] =
            ((const char*)vals)[p * elemSize + b];
    }
  }

  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = nnz;
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_sptranspose_f64(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    double** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const double* restrict vals, int64_t m, int64_t n) {
  void* values = NULL;
  bucle_rt_status status = sparse_transpose_impl(
      outRowptr, outColidx, &values, outNnz, rowptr, colidx, vals, m, n,
      (int64_t)sizeof(double));
  *outVals = status.category == BUCLE_RT_STATUS_OK ? (double*)values : NULL;
  return status;
}

bucle_rt_status buchar_linalg_sptranspose_i64(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    int64_t** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const int64_t* restrict vals, int64_t m, int64_t n) {
  void* values = NULL;
  bucle_rt_status status = sparse_transpose_impl(
      outRowptr, outColidx, &values, outNnz, rowptr, colidx, vals, m, n,
      (int64_t)sizeof(int64_t));
  *outVals = status.category == BUCLE_RT_STATUS_OK ? (int64_t*)values : NULL;
  return status;
}

bucle_rt_status buchar_linalg_sptranspose_c128(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    void* vals, int64_t m, int64_t n, int64_t conjugate) {
  bucle_rt_status status = sparse_transpose_impl(
      outRowptr, outColidx, outVals, outNnz, rowptr, colidx, vals, m, n,
      (int64_t)sizeof(BucharLinalgComplex));
  if (status.category != BUCLE_RT_STATUS_OK || !conjugate) return status;
  BucharLinalgComplex* values = (BucharLinalgComplex*)*outVals;
  for (bu_i64 p = 0; p < *outNnz; ++p) values[p].im = -values[p].im;
  return status;
}

/* Checked triangular application over a square CSR matrix. The validation pass
 * completes before the destination is touched, so an invalid structure or
 * pivot never leaves a misleading partial solution. Unit-lower accepts an
 * omitted diagonal; when one is stored it must be exactly one. */
enum {
  BUCHAR_TRI_LOWER = 0,
  BUCHAR_TRI_UNIT_LOWER = 1,
  BUCHAR_TRI_DIAGONAL = 2,
  BUCHAR_TRI_UPPER = 3
};

static bucle_rt_status sparse_tri_validate_f64(
    const int64_t* rowptr, const int64_t* colidx, const double* vals,
    int64_t n, int mode) {
  if (!rowptr || !colidx || !vals || n < 0 || rowptr[0] != 0)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  for (bu_i64 i = 0; i < n; ++i) {
    if (rowptr[i] > rowptr[i + 1])
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
    int have_diag = 0;
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
      const bu_i64 j = colidx[p];
      if (j < 0 || j >= n
          || (mode == BUCHAR_TRI_LOWER && j > i)
          || (mode == BUCHAR_TRI_UNIT_LOWER && j > i)
          || (mode == BUCHAR_TRI_DIAGONAL && j != i)
          || (mode == BUCHAR_TRI_UPPER && j < i))
        return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
      if (j == i) {
        have_diag = 1;
        if (mode == BUCHAR_TRI_UNIT_LOWER && vals[p] != 1.0)
          return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
        if (mode != BUCHAR_TRI_UNIT_LOWER && vals[p] == 0.0)
          return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, i);
      }
    }
    if (mode != BUCHAR_TRI_UNIT_LOWER && !have_diag)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, i);
  }
  return bucle_rt_status_ok();
}

static bucle_rt_status sparse_tri_solve_f64(
    double* restrict x, int64_t sx,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const double* restrict vals, const double* restrict b, int64_t sb,
    int64_t n, int mode, int transpose) {
  bucle_rt_status status = sparse_tri_validate_f64(rowptr, colidx, vals, n, mode);
  if (status.category != BUCLE_RT_STATUS_OK) return status;
  for (bu_i64 i = 0; i < n; ++i) x[i * sx] = b[i * sb];

  if (mode == BUCHAR_TRI_DIAGONAL) {
    for (bu_i64 i = 0; i < n; ++i)
      x[i * sx] /= vals[rowptr[i]];
    return bucle_rt_status_ok();
  }

  if (!transpose && (mode == BUCHAR_TRI_LOWER
                     || mode == BUCHAR_TRI_UNIT_LOWER)) {
    for (bu_i64 i = 0; i < n; ++i) {
      double sum = x[i * sx];
      double diag = 1.0;
      for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
        const bu_i64 j = colidx[p];
        if (j < i) sum -= vals[p] * x[j * sx];
        else if (j == i && mode != BUCHAR_TRI_UNIT_LOWER) diag = vals[p];
      }
      x[i * sx] = sum / diag;
    }
    return bucle_rt_status_ok();
  }

  if (!transpose && mode == BUCHAR_TRI_UPPER) {
    for (bu_i64 i = n; i-- > 0;) {
      double sum = x[i * sx];
      double diag = 1.0;
      for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
        const bu_i64 j = colidx[p];
        if (j > i) sum -= vals[p] * x[j * sx];
        else if (j == i) diag = vals[p];
      }
      x[i * sx] = sum / diag;
    }
    return bucle_rt_status_ok();
  }

  if (transpose && (mode == BUCHAR_TRI_LOWER
                    || mode == BUCHAR_TRI_UNIT_LOWER)) {
    for (bu_i64 i = n; i-- > 0;) {
      double diag = 1.0;
      if (mode != BUCHAR_TRI_UNIT_LOWER) {
        for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p)
          if (colidx[p] == i) { diag = vals[p]; break; }
      }
      x[i * sx] /= diag;
      const double xi = x[i * sx];
      for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p)
        if (colidx[p] < i) x[colidx[p] * sx] -= vals[p] * xi;
    }
    return bucle_rt_status_ok();
  }

  for (bu_i64 i = 0; i < n; ++i) {
    double diag = 1.0;
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p)
      if (colidx[p] == i) { diag = vals[p]; break; }
    x[i * sx] /= diag;
    const double xi = x[i * sx];
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p)
      if (colidx[p] > i) x[colidx[p] * sx] -= vals[p] * xi;
  }
  return bucle_rt_status_ok();
}

#define BUCHAR_SPTRSV_WRAPPER(name, mode, transposed)                         \
  bucle_rt_status name(double* restrict x, int64_t sx,                        \
                       const int64_t* restrict rowptr,                         \
                       const int64_t* restrict colidx,                         \
                       const double* restrict vals,                            \
                       const double* restrict b, int64_t sb, int64_t n) {      \
    return sparse_tri_solve_f64(x, sx, rowptr, colidx, vals, b, sb, n,        \
                                mode, transposed);                             \
  }

BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_lower_f64, BUCHAR_TRI_LOWER, 0)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_unit_lower_f64,
                      BUCHAR_TRI_UNIT_LOWER, 0)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_diagonal_f64, BUCHAR_TRI_DIAGONAL, 0)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_upper_f64, BUCHAR_TRI_UPPER, 0)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_lower_transpose_f64,
                      BUCHAR_TRI_LOWER, 1)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_unit_lower_transpose_f64,
                      BUCHAR_TRI_UNIT_LOWER, 1)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_diagonal_transpose_f64,
                      BUCHAR_TRI_DIAGONAL, 1)
BUCHAR_SPTRSV_WRAPPER(buchar_linalg_sptrsv_upper_transpose_f64,
                      BUCHAR_TRI_UPPER, 1)

#undef BUCHAR_SPTRSV_WRAPPER

static bu_i64 sparse_csr_find(const bu_i64* rowptr, const bu_i64* colidx,
                              bu_i64 row, bu_i64 col) {
  bu_i64 lo = rowptr[row], hi = rowptr[row + 1];
  while (lo < hi) {
    const bu_i64 mid = lo + (hi - lo) / 2;
    if (colidx[mid] < col) lo = mid + 1;
    else hi = mid;
  }
  return lo < rowptr[row + 1] && colidx[lo] == col ? lo : -1;
}

static bucle_rt_status sparse_factor_clone_f64(
    bucle_rt_workspace* ws, int64_t** outRowptr, int64_t** outColidx,
    double** outVals, int64_t* outNnz, const int64_t* rowptr,
    const int64_t* colidx, const double* vals, int64_t n) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;
  if (!rowptr || !colidx || !vals || n < 0 || rowptr[0] != 0)
    return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, 0);
  const bu_i64 nnz = rowptr[n];
  if (nnz < 0) return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, n);
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(ws, n + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(ws, nnz, sizeof(bu_i64));
  double* vv = (double*)bucle_rt_ws_result(ws, nnz, sizeof(double));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0);
  for (bu_i64 i = 0; i <= n; ++i) rp[i] = rowptr[i];
  for (bu_i64 p = 0; p < nnz; ++p) { ci[p] = colidx[p]; vv[p] = vals[p]; }
  for (bu_i64 i = 0; i < n; ++i) {
    if (rp[i] > rp[i + 1])
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
    bu_i64 previous = -1;
    for (bu_i64 p = rp[i]; p < rp[i + 1]; ++p) {
      if (ci[p] < 0 || ci[p] >= n || ci[p] <= previous)
        return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
      previous = ci[p];
    }
  }
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = nnz;
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_ilu0_f64(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    double** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const double* restrict vals, int64_t n) {
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bucle_rt_status status = sparse_factor_clone_f64(
      &ws, outRowptr, outColidx, outVals, outNnz, rowptr, colidx, vals, n);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);
  bu_i64* rp = *outRowptr;
  bu_i64* ci = *outColidx;
  double* vv = *outVals;
  for (bu_i64 i = 0; i < n; ++i) {
    for (bu_i64 p = rp[i]; p < rp[i + 1] && ci[p] < i; ++p) {
      const bu_i64 j = ci[p];
      const bu_i64 dj = sparse_csr_find(rp, ci, j, j);
      if (dj < 0 || vv[dj] == 0.0)
        return bucle_rt_ws_abort(
            &ws, bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, j));
      vv[p] /= vv[dj];
      const double lij = vv[p];
      for (bu_i64 q = dj + 1; q < rp[j + 1]; ++q) {
        const bu_i64 at = sparse_csr_find(rp, ci, i, ci[q]);
        if (at >= 0) vv[at] -= lij * vv[q];
      }
    }
    const bu_i64 di = sparse_csr_find(rp, ci, i, i);
    if (di < 0 || vv[di] == 0.0)
      return bucle_rt_ws_abort(
          &ws, bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, i));
  }
  bucle_rt_ws_commit(&ws);
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_ic0_f64(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    double** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const double* restrict vals, int64_t n) {
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bucle_rt_status status = sparse_factor_clone_f64(
      &ws, outRowptr, outColidx, outVals, outNnz, rowptr, colidx, vals, n);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);
  bu_i64* rp = *outRowptr;
  bu_i64* ci = *outColidx;
  double* vv = *outVals;

  for (bu_i64 i = 0; i < n; ++i) {
    for (bu_i64 p = rp[i]; p < rp[i + 1]; ++p) {
      const bu_i64 j = ci[p];
      if (j != i) {
        const bu_i64 mirror = sparse_csr_find(rp, ci, j, i);
        if (mirror < 0 || vals[p] != vals[mirror])
          return bucle_rt_ws_abort(
              &ws, bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i));
      }
    }
  }

  for (bu_i64 i = 0; i < n; ++i) {
    for (bu_i64 p = rp[i]; p < rp[i + 1] && ci[p] < i; ++p) {
      const bu_i64 j = ci[p];
      double sum = vals[p];
      for (bu_i64 q = rp[i]; q < rp[i + 1] && ci[q] < j; ++q) {
        const bu_i64 jk = sparse_csr_find(rp, ci, j, ci[q]);
        if (jk >= 0) sum -= vv[q] * vv[jk];
      }
      const bu_i64 dj = sparse_csr_find(rp, ci, j, j);
      if (dj < 0 || vv[dj] == 0.0)
        return bucle_rt_ws_abort(
            &ws, bucle_rt_status_at(BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE, j));
      vv[p] = sum / vv[dj];
    }
    const bu_i64 di = sparse_csr_find(rp, ci, i, i);
    if (di < 0)
      return bucle_rt_ws_abort(
          &ws, bucle_rt_status_at(BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE, i));
    double diagonal = vals[di];
    for (bu_i64 p = rp[i]; p < di; ++p) diagonal -= vv[p] * vv[p];
    if (!(diagonal > 0.0))
      return bucle_rt_ws_abort(
          &ws, bucle_rt_status_at(BUCLE_RT_STATUS_NOT_POSITIVE_DEFINITE, i));
    vv[di] = bucle_rt_sqrt(diagonal);
  }
  for (bu_i64 i = 0; i < n; ++i)
    for (bu_i64 p = rp[i]; p < rp[i + 1]; ++p)
      if (ci[p] > i) vv[p] = vv[sparse_csr_find(rp, ci, ci[p], i)];
  bucle_rt_ws_commit(&ws);
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_ilu0_apply_f64(
    double* restrict x, int64_t sx,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const double* restrict vals, const double* restrict b, int64_t sb,
    int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) {
    const bu_i64 di = sparse_csr_find(rowptr, colidx, i, i);
    if (di < 0 || vals[di] == 0.0)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, i);
  }
  for (bu_i64 i = 0; i < n; ++i) {
    double sum = b[i * sb];
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1] && colidx[p] < i; ++p)
      sum -= vals[p] * x[colidx[p] * sx];
    x[i * sx] = sum;
  }
  for (bu_i64 i = n; i-- > 0;) {
    double sum = x[i * sx];
    double diag = 1.0;
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {
      if (colidx[p] == i) diag = vals[p];
      else if (colidx[p] > i) sum -= vals[p] * x[colidx[p] * sx];
    }
    x[i * sx] = sum / diag;
  }
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_ic0_apply_f64(
    double* restrict x, int64_t sx,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const double* restrict vals, const double* restrict b, int64_t sb,
    int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) {
    const bu_i64 di = sparse_csr_find(rowptr, colidx, i, i);
    if (di < 0 || vals[di] == 0.0)
      return bucle_rt_status_at(BUCLE_RT_STATUS_SINGULAR, i);
  }
  for (bu_i64 i = 0; i < n; ++i) {
    double sum = b[i * sb];
    double diag = 1.0;
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1] && colidx[p] <= i; ++p) {
      if (colidx[p] < i) sum -= vals[p] * x[colidx[p] * sx];
      else diag = vals[p];
    }
    x[i * sx] = sum / diag;
  }
  for (bu_i64 i = n; i-- > 0;) {
    const bu_i64 di = sparse_csr_find(rowptr, colidx, i, i);
    x[i * sx] /= vals[di];
    const double xi = x[i * sx];
    for (bu_i64 p = rowptr[i]; p < di; ++p)
      x[colidx[p] * sx] -= vals[p] * xi;
  }
  return bucle_rt_status_ok();
}

static bucle_rt_status sparse_validate_permutation(
    bucle_rt_workspace* ws, const int64_t* permutation, int64_t stride,
    int64_t n) {
  bu_i64* seen = (bu_i64*)bucle_rt_ws_scratch(ws, n, sizeof(bu_i64));
  if (bucle_rt_ws_failed(ws))
    return bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0);
  for (bu_i64 i = 0; i < n; ++i) seen[i] = 0;
  for (bu_i64 i = 0; i < n; ++i) {
    const bu_i64 target = permutation[i * stride];
    if (target < 0 || target >= n || seen[target])
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
    seen[target] = 1;
  }
  return bucle_rt_status_ok();
}

static bucle_rt_status sparse_permute_rows_impl(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const void* restrict vals, const int64_t* restrict permutation,
    int64_t stride, int64_t m, int64_t elemSize) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bucle_rt_status status =
      sparse_validate_permutation(&ws, permutation, stride, m);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);
  const bu_i64 nnz = rowptr[m];
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, nnz, sizeof(bu_i64));
  void* vv = bucle_rt_ws_result(&ws, nnz, (size_t)elemSize);
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));
  for (bu_i64 i = 0; i <= m; ++i) rp[i] = 0;
  for (bu_i64 i = 0; i < m; ++i)
    rp[permutation[i * stride] + 1] = rowptr[i + 1] - rowptr[i];
  for (bu_i64 i = 0; i < m; ++i) rp[i + 1] += rp[i];
  for (bu_i64 i = 0; i < m; ++i) {
    bu_i64 out = rp[permutation[i * stride]];
    for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p, ++out) {
      ci[out] = colidx[p];
      for (bu_i64 b = 0; b < elemSize; ++b)
        ((char*)vv)[out * elemSize + b] =
            ((const char*)vals)[p * elemSize + b];
    }
  }
  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = nnz;
  return bucle_rt_status_ok();
}

static bucle_rt_status sparse_permute_columns_impl(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    const void* restrict vals, const int64_t* restrict permutation,
    int64_t stride, int64_t m, int64_t n, int64_t elemSize) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bucle_rt_status status =
      sparse_validate_permutation(&ws, permutation, stride, n);
  if (status.category != BUCLE_RT_STATUS_OK)
    return bucle_rt_ws_abort(&ws, status);
  const bu_i64 nnz = rowptr[m];
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, nnz, sizeof(bu_i64));
  void* vv = bucle_rt_ws_result(&ws, nnz, (size_t)elemSize);
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));
  for (bu_i64 i = 0; i <= m; ++i) rp[i] = rowptr[i];
  for (bu_i64 p = 0; p < nnz; ++p) {
    const bu_i64 old = colidx[p];
    if (old < 0 || old >= n)
      return bucle_rt_ws_abort(
          &ws, bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, old));
    ci[p] = permutation[old * stride];
    for (bu_i64 b = 0; b < elemSize; ++b)
      ((char*)vv)[p * elemSize + b] =
          ((const char*)vals)[p * elemSize + b];
  }
  for (bu_i64 i = 0; i < m; ++i) {
    for (bu_i64 p = rp[i] + 1; p < rp[i + 1]; ++p) {
      const bu_i64 key = ci[p];
      bu_i64 q = p;
      while (q > rp[i] && ci[q - 1] > key) {
        ci[q] = ci[q - 1];
        for (bu_i64 b = 0; b < elemSize; ++b)
          ((char*)vv)[q * elemSize + b] =
              ((char*)vv)[(q - 1) * elemSize + b];
        --q;
      }
      if (q != p) {
        ci[q] = key;
        for (bu_i64 b = 0; b < elemSize; ++b)
          ((char*)vv)[q * elemSize + b] =
              ((const char*)vals)[p * elemSize + b];
      }
    }
  }
  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = nnz;
  return bucle_rt_status_ok();
}

#define BUCHAR_SPARSE_PERMUTE_WRAPPERS(suffix, type)                          \
  bucle_rt_status buchar_linalg_sppermute_rows_##suffix(                      \
      int64_t** restrict outRowptr, int64_t** restrict outColidx,             \
      type** restrict outVals, int64_t* restrict outNnz,                      \
      const int64_t* restrict rowptr, const int64_t* restrict colidx,         \
      const type* restrict vals, const int64_t* restrict permutation,         \
      int64_t stride, int64_t m, int64_t n) {                                 \
    void* values = NULL;                                                       \
    bucle_rt_status status = sparse_permute_rows_impl(                         \
        outRowptr, outColidx, &values, outNnz, rowptr, colidx, vals,           \
        permutation, stride, m, (int64_t)sizeof(type));                        \
    *outVals = status.category == BUCLE_RT_STATUS_OK ? (type*)values : NULL;   \
    (void)n;                                                                    \
    return status;                                                              \
  }                                                                             \
  bucle_rt_status buchar_linalg_sppermute_columns_##suffix(                    \
      int64_t** restrict outRowptr, int64_t** restrict outColidx,             \
      type** restrict outVals, int64_t* restrict outNnz,                      \
      const int64_t* restrict rowptr, const int64_t* restrict colidx,         \
      const type* restrict vals, const int64_t* restrict permutation,         \
      int64_t stride, int64_t m, int64_t n) {                                 \
    void* values = NULL;                                                       \
    bucle_rt_status status = sparse_permute_columns_impl(                      \
        outRowptr, outColidx, &values, outNnz, rowptr, colidx, vals,           \
        permutation, stride, m, n, (int64_t)sizeof(type));                    \
    *outVals = status.category == BUCLE_RT_STATUS_OK ? (type*)values : NULL;   \
    return status;                                                              \
  }

BUCHAR_SPARSE_PERMUTE_WRAPPERS(f64, double)
BUCHAR_SPARSE_PERMUTE_WRAPPERS(i64, int64_t)

#undef BUCHAR_SPARSE_PERMUTE_WRAPPERS

bucle_rt_status buchar_linalg_inverse_permutation_i64(
    int64_t* restrict inverse, int64_t si,
    const int64_t* restrict permutation, int64_t sp, int64_t n) {
  for (bu_i64 i = 0; i < n; ++i) inverse[i * si] = -1;
  for (bu_i64 i = 0; i < n; ++i) {
    const bu_i64 target = permutation[i * sp];
    if (target < 0 || target >= n || inverse[target * si] != -1)
      return bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i);
    inverse[target * si] = i;
  }
  return bucle_rt_status_ok();
}

#define BUCHAR_SPARSE_SCALE_AXES(suffix, type)                                \
  static bucle_rt_status sparse_scale_axes_##suffix(                          \
      int64_t** restrict outRowptr, int64_t** restrict outColidx,             \
      type** restrict outVals, int64_t* restrict outNnz,                      \
      const int64_t* restrict rowptr, const int64_t* restrict colidx,         \
      const type* restrict vals, const type* restrict scales, int64_t stride, \
      int64_t m, int64_t n, int rows) {                                       \
    *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;       \
    const bu_i64 nnz = rowptr[m];                                             \
    bucle_rt_workspace ws = bucle_rt_ws_open();                               \
    bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));     \
    bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, nnz, sizeof(bu_i64));       \
    type* vv = (type*)bucle_rt_ws_result(&ws, nnz, sizeof(type));             \
    if (bucle_rt_ws_failed(&ws))                                              \
      return bucle_rt_ws_abort(                                               \
          &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));     \
    for (bu_i64 i = 0; i <= m; ++i) rp[i] = rowptr[i];                        \
    for (bu_i64 i = 0; i < m; ++i) {                                         \
      for (bu_i64 p = rowptr[i]; p < rowptr[i + 1]; ++p) {                    \
        ci[p] = colidx[p];                                                     \
        if (ci[p] < 0 || ci[p] >= n)                                          \
          return bucle_rt_ws_abort(                                           \
              &ws, bucle_rt_status_at(BUCLE_RT_STATUS_INVALID_INPUT, i));     \
        vv[p] = vals[p] * scales[(rows ? i : ci[p]) * stride];                \
      }                                                                        \
    }                                                                          \
    bucle_rt_ws_commit(&ws);                                                  \
    *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = nnz;          \
    return bucle_rt_status_ok();                                              \
  }                                                                            \
  bucle_rt_status buchar_linalg_spscale_rows_##suffix(                        \
      int64_t** restrict outRowptr, int64_t** restrict outColidx,             \
      type** restrict outVals, int64_t* restrict outNnz,                      \
      const int64_t* restrict rowptr, const int64_t* restrict colidx,         \
      const type* restrict vals, const type* restrict scales, int64_t stride, \
      int64_t m, int64_t n) {                                                 \
    return sparse_scale_axes_##suffix(outRowptr, outColidx, outVals, outNnz,  \
        rowptr, colidx, vals, scales, stride, m, n, 1);                       \
  }                                                                            \
  bucle_rt_status buchar_linalg_spscale_columns_##suffix(                     \
      int64_t** restrict outRowptr, int64_t** restrict outColidx,             \
      type** restrict outVals, int64_t* restrict outNnz,                      \
      const int64_t* restrict rowptr, const int64_t* restrict colidx,         \
      const type* restrict vals, const type* restrict scales, int64_t stride, \
      int64_t m, int64_t n) {                                                 \
    return sparse_scale_axes_##suffix(outRowptr, outColidx, outVals, outNnz,  \
        rowptr, colidx, vals, scales, stride, m, n, 0);                       \
  }

BUCHAR_SPARSE_SCALE_AXES(f64, double)
BUCHAR_SPARSE_SCALE_AXES(i64, int64_t)

#undef BUCHAR_SPARSE_SCALE_AXES

/* C = A + s*B, all CSR, A and B both m-by-n. Row-parallel merge of two ascending
 * column runs; s is -1.0 for subtraction. Allocates the result buffers through
 * a workspace and returns them through the out parameters — the caller wraps
 * them in the ARC object, whose destructor frees exactly these three. On
 * allocation failure the abort gives every block back, every out parameter is
 * left null, and the status carries BUCLE_RT_STATUS_ALLOCATION_FAILED.
 *
 * `upper` is a sum of two indices and each buffer's byte count is a product, so
 * both are now checked: the workspace rejects a negative extent, which is how an
 * overflowed sum arrives, and a byte count that would wrap size_t. It also
 * carries the `upper > 0 ? upper : 1` this used to spell at each call, so an
 * empty result still yields three distinct freeable buffers.
 *
 * An entry that cancels exactly is dropped, which keeps the invariant the
 * 5-8a finalisation established: a stored zero never exists, so nnz always
 * means what it says. */
bucle_rt_status buchar_linalg_spadd_f64(int64_t** restrict outRowptr,
                                        int64_t** restrict outColidx,
                                        double** restrict outVals,
                                        int64_t* restrict outNnz,
                                        const int64_t* restrict arp,
                                        const int64_t* restrict aci,
                                        const double* restrict av,
                                        const int64_t* restrict brp,
                                        const int64_t* restrict bci,
                                        const double* restrict bv, double s, int64_t m) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  const bu_i64 upper = arp[m] + brp[m];   /* worst case: no column coincides */
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, upper, sizeof(bu_i64));
  double* vv = (double*)bucle_rt_ws_result(&ws, upper, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, m));

  bu_i64 w = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    rp[i] = w;
    bu_i64 pa = arp[i], pb = brp[i];
    const bu_i64 ea = arp[i + 1], eb = brp[i + 1];
    while (pa < ea && pb < eb) {
      if (aci[pa] < bci[pb]) {
        ci[w] = aci[pa]; vv[w] = av[pa]; ++w; ++pa;
      } else if (bci[pb] < aci[pa]) {
        ci[w] = bci[pb]; vv[w] = s * bv[pb]; ++w; ++pb;
      } else {
        const double sum = av[pa] + s * bv[pb];
        if (sum != 0.0) { ci[w] = aci[pa]; vv[w] = sum; ++w; }
        ++pa; ++pb;
      }
    }
    while (pa < ea) { ci[w] = aci[pa]; vv[w] = av[pa]; ++w; ++pa; }
    while (pb < eb) { ci[w] = bci[pb]; vv[w] = s * bv[pb]; ++w; ++pb; }
  }
  rp[m] = w;

  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = w;
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_spadd_c128(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict arp, const int64_t* restrict aci,
    void* av, int64_t avDomain,
    const int64_t* restrict brp, const int64_t* restrict bci,
    void* bv, int64_t bvDomain, double s, int64_t m) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  const bu_i64 upper = arp[m] + brp[m];
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, upper, sizeof(bu_i64));
  BucharLinalgComplex* vv = (BucharLinalgComplex*)bucle_rt_ws_result(
      &ws, upper, sizeof(BucharLinalgComplex));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, m));

  bu_i64 w = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    rp[i] = w;
    bu_i64 pa = arp[i], pb = brp[i];
    const bu_i64 ea = arp[i + 1], eb = brp[i + 1];
    while (pa < ea && pb < eb) {
      if (aci[pa] < bci[pb]) {
        ci[w] = aci[pa];
        vv[w++] = buchar_linalg_load_number(av, 1, avDomain, pa++);
      } else if (bci[pb] < aci[pa]) {
        BucharLinalgComplex value =
            buchar_linalg_load_number(bv, 1, bvDomain, pb++);
        value.re *= s;
        value.im *= s;
        ci[w] = bci[pb - 1];
        vv[w++] = value;
      } else {
        BucharLinalgComplex value =
            buchar_linalg_load_number(bv, 1, bvDomain, pb);
        value.re *= s;
        value.im *= s;
        value = buchar_linalg_cadd(
            buchar_linalg_load_number(av, 1, avDomain, pa), value);
        if (value.re != 0.0 || value.im != 0.0) {
          ci[w] = aci[pa];
          vv[w++] = value;
        }
        ++pa;
        ++pb;
      }
    }
    while (pa < ea) {
      ci[w] = aci[pa];
      vv[w++] = buchar_linalg_load_number(av, 1, avDomain, pa++);
    }
    while (pb < eb) {
      BucharLinalgComplex value =
          buchar_linalg_load_number(bv, 1, bvDomain, pb);
      value.re *= s;
      value.im *= s;
      ci[w] = bci[pb++];
      vv[w++] = value;
    }
  }
  rp[m] = w;

  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = w;
  return bucle_rt_status_ok();
}

/* C = A * B, all CSR; A is m-by-k, B is k-by-n. Gustavson's algorithm: one pass
 * per row of A, accumulating into a dense scratch row indexed by column, with a
 * marker array recording which columns this row has touched so the scratch never
 * has to be cleared in full.
 *
 * Two passes rather than one: the first counts each row's nonzeros so the exact
 * result size is known before anything is written, the second fills. The
 * alternative — growing the output geometrically — reallocates while holding
 * pointers the caller will own, and the counting pass is cheap next to the
 * multiply itself.
 *
 * On allocation failure every out parameter is left null and the status
 * carries BUCLE_RT_STATUS_ALLOCATION_FAILED, whose position is the row the
 * failing pass had reached - the counting pass reports the row count itself,
 * since it had already sized the whole result.
 *
 * This is the kernel the workspace was designed against, because it is the one
 * that already had the shape a factorization has: it mixes scratch (mark, acc)
 * with result buffers (rowptr, colidx, vals), and it requests two of the results
 * *after* the counting pass has already filled a third. The second failure path
 * therefore had to free a five-pointer set naming both kinds, written out by
 * hand and correct only as long as nobody added a sixth. Abort now frees exactly
 * that set because it is the table, and commit frees exactly the scratch because
 * that is what the flags say. */
bucle_rt_status buchar_linalg_spmm_f64(int64_t** restrict outRowptr,
                                       int64_t** restrict outColidx,
                                       double** restrict outVals, int64_t* restrict outNnz,
                                       const int64_t* restrict arp,
                                       const int64_t* restrict aci,
                                       const double* restrict av,
                                       const int64_t* restrict brp,
                                       const int64_t* restrict bci,
                                       const double* restrict bv, int64_t m, int64_t n) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  bu_i64* rp   = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* mark = (bu_i64*)bucle_rt_ws_scratch(&ws, n, sizeof(bu_i64));
  double* acc  = (double*)bucle_rt_ws_scratch(&ws, n, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));
  for (bu_i64 j = 0; j < n; ++j) mark[j] = -1;

  /* Pass 1 — count. */
  bu_i64 total = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    rp[i] = total;
    for (bu_i64 pa = arp[i]; pa < arp[i + 1]; ++pa) {
      const bu_i64 p = aci[pa];
      for (bu_i64 pb = brp[p]; pb < brp[p + 1]; ++pb) {
        const bu_i64 j = bci[pb];
        if (mark[j] != i) { mark[j] = i; ++total; }
      }
    }
  }
  rp[m] = total;

  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, total, sizeof(bu_i64));
  double* vv = (double*)bucle_rt_ws_result(&ws, total, sizeof(double));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, m));
  for (bu_i64 j = 0; j < n; ++j) mark[j] = -1;

  /* Pass 2 — accumulate, then emit each touched column in ascending order.
   * Columns are gathered unordered by the scratch, so each row is sorted before
   * it is written: CSR requires ascending column indices within a row, and every
   * reader here (spadd's merge, spmv, finalisation) depends on that. */
  bu_i64 w = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 rowStart = w;
    for (bu_i64 pa = arp[i]; pa < arp[i + 1]; ++pa) {
      const bu_i64 p = aci[pa];
      const double aval = av[pa];
      for (bu_i64 pb = brp[p]; pb < brp[p + 1]; ++pb) {
        const bu_i64 j = bci[pb];
        if (mark[j] != i) { mark[j] = i; acc[j] = aval * bv[pb]; ci[w++] = j; }
        else acc[j] += aval * bv[pb];
      }
    }
    /* Insertion sort of this row's column indices: rows are short in the
     * assembled-FEM case this serves, which is the same trade 5-8a's
     * finalisation made for its within-row ordering. */
    for (bu_i64 x = rowStart + 1; x < w; ++x) {
      const bu_i64 key = ci[x];
      bu_i64 y = x - 1;
      while (y >= rowStart && ci[y] > key) { ci[y + 1] = ci[y]; --y; }
      ci[y + 1] = key;
    }
    for (bu_i64 x = rowStart; x < w; ++x) vv[x] = acc[ci[x]];
  }

  bucle_rt_ws_commit(&ws);   /* frees mark and acc; releases rp, ci, vv */
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = total;
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_spmm_c128(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict arp, const int64_t* restrict aci,
    void* av, int64_t avDomain,
    const int64_t* restrict brp, const int64_t* restrict bci,
    void* bv, int64_t bvDomain, int64_t m, int64_t n) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;

  bucle_rt_workspace ws = bucle_rt_ws_open();
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, m + 1, sizeof(bu_i64));
  bu_i64* mark = (bu_i64*)bucle_rt_ws_scratch(&ws, n, sizeof(bu_i64));
  BucharLinalgComplex* acc = (BucharLinalgComplex*)bucle_rt_ws_scratch(
      &ws, n, sizeof(BucharLinalgComplex));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, 0));
  for (bu_i64 j = 0; j < n; ++j) mark[j] = -1;

  bu_i64 total = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    rp[i] = total;
    for (bu_i64 pa = arp[i]; pa < arp[i + 1]; ++pa) {
      const bu_i64 p = aci[pa];
      for (bu_i64 pb = brp[p]; pb < brp[p + 1]; ++pb) {
        const bu_i64 j = bci[pb];
        if (mark[j] != i) {
          mark[j] = i;
          ++total;
        }
      }
    }
  }
  rp[m] = total;

  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, total, sizeof(bu_i64));
  BucharLinalgComplex* vv = (BucharLinalgComplex*)bucle_rt_ws_result(
      &ws, total, sizeof(BucharLinalgComplex));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, m));
  for (bu_i64 j = 0; j < n; ++j) mark[j] = -1;

  bu_i64 w = 0;
  for (bu_i64 i = 0; i < m; ++i) {
    const bu_i64 rowStart = w;
    for (bu_i64 pa = arp[i]; pa < arp[i + 1]; ++pa) {
      const bu_i64 p = aci[pa];
      const BucharLinalgComplex aval =
          buchar_linalg_load_number(av, 1, avDomain, pa);
      for (bu_i64 pb = brp[p]; pb < brp[p + 1]; ++pb) {
        const bu_i64 j = bci[pb];
        const BucharLinalgComplex product = buchar_linalg_cmul(
            aval, buchar_linalg_load_number(bv, 1, bvDomain, pb));
        if (mark[j] != i) {
          mark[j] = i;
          acc[j] = product;
          ci[w++] = j;
        } else {
          acc[j] = buchar_linalg_cadd(acc[j], product);
        }
      }
    }
    for (bu_i64 x = rowStart + 1; x < w; ++x) {
      const bu_i64 key = ci[x];
      bu_i64 y = x - 1;
      while (y >= rowStart && ci[y] > key) {
        ci[y + 1] = ci[y];
        --y;
      }
      ci[y + 1] = key;
    }
    for (bu_i64 x = rowStart; x < w; ++x) vv[x] = acc[ci[x]];
  }

  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = total;
  return bucle_rt_status_ok();
}

/* Scale every stored value; the pattern is unchanged, so the caller reuses the
 * source's rowptr/colidx and only needs fresh values. */
void buchar_linalg_spscale_f64(double* out, const double* vals, double s,
                               int64_t nnz) {
  for (bu_i64 i = 0; i < nnz; ++i) out[i] = vals[i] * s;
}

/* BUCLE/RUNTIME-7 (7-J): the same, dividing.
 *
 * `A / s` on a sparse matrix used to reach spscale with a reciprocal, which is
 * the substitution 7-F rejected for the dense case and which this slice removes
 * from the operator everywhere rather than in the half that had a kernel.
 * Scaling by 1/s and dividing by s differ in the last bits for most divisors,
 * and a matrix a solver divides is one whose residual is later compared against
 * a tolerance.
 *
 * A zero divisor is IEEE here, as it is in every real division this runtime
 * performs: the stored values become infinities or NaNs and the non-finite
 * contract's reporting rules apply downstream. Only the integers trap, and the
 * sparse surface is f64-only, so there is no integer twin to write. */
void buchar_linalg_spdivide_f64(double* out, const double* vals, double s,
                                int64_t nnz) {
  for (bu_i64 i = 0; i < nnz; ++i) out[i] = vals[i] / s;
}

BUCLE_RT_INLINE bucle_rt_status buchar_linalg_sparse_scalar_c128(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    void* vals, int64_t valsDomain, void* scalar, int64_t scalarDomain,
    int64_t rows, int divide) {
  *outRowptr = NULL; *outColidx = NULL; *outVals = NULL; *outNnz = 0;
  const bu_i64 nnz = rowptr[rows];
  bucle_rt_workspace ws = bucle_rt_ws_open();
  bu_i64* rp = (bu_i64*)bucle_rt_ws_result(&ws, rows + 1, sizeof(bu_i64));
  bu_i64* ci = (bu_i64*)bucle_rt_ws_result(&ws, nnz, sizeof(bu_i64));
  BucharLinalgComplex* vv = (BucharLinalgComplex*)bucle_rt_ws_result(
      &ws, nnz, sizeof(BucharLinalgComplex));
  if (bucle_rt_ws_failed(&ws))
    return bucle_rt_ws_abort(
        &ws, bucle_rt_status_at(BUCLE_RT_STATUS_ALLOCATION_FAILED, rows));

  const BucharLinalgComplex s =
      buchar_linalg_load_number(scalar, 1, scalarDomain, 0);
  for (bu_i64 i = 0; i <= rows; ++i) rp[i] = rowptr[i];
  for (bu_i64 p = 0; p < nnz; ++p) {
    ci[p] = colidx[p];
    const BucharLinalgComplex value =
        buchar_linalg_load_number(vals, 1, valsDomain, p);
    vv[p] = divide ? buchar_linalg_cdiv(value, s)
                   : buchar_linalg_cmul(value, s);
  }

  bucle_rt_ws_commit(&ws);
  *outRowptr = rp; *outColidx = ci; *outVals = vv; *outNnz = nnz;
  return bucle_rt_status_ok();
}

bucle_rt_status buchar_linalg_spscale_c128(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    void* vals, int64_t valsDomain, void* scalar, int64_t scalarDomain,
    int64_t rows) {
  return buchar_linalg_sparse_scalar_c128(
      outRowptr, outColidx, outVals, outNnz, rowptr, colidx, vals, valsDomain,
      scalar, scalarDomain, rows, 0);
}

bucle_rt_status buchar_linalg_spdivide_c128(
    int64_t** restrict outRowptr, int64_t** restrict outColidx,
    void** restrict outVals, int64_t* restrict outNnz,
    const int64_t* restrict rowptr, const int64_t* restrict colidx,
    void* vals, int64_t valsDomain, void* scalar, int64_t scalarDomain,
    int64_t rows) {
  return buchar_linalg_sparse_scalar_c128(
      outRowptr, outColidx, outVals, outNnz, rowptr, colidx, vals, valsDomain,
      scalar, scalarDomain, rows, 1);
}
