/* =============================================
 * File: tests\providers\buchar_direct_fixture.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * BUCHAR/7-2D - the fixture providers, which is how the registry's failure
 * paths become executable rather than argued.
 *
 * ONE SOURCE, SEVERAL LIBRARIES, selected by -DFIXTURE_KIND at build time. The
 * alternative was seven near-identical files differing in one constant each,
 * which would have made "the good provider and the broken one differ only in
 * the way named" a claim rather than a build fact.
 *
 * This file is NOT a runtime fragment. It is an ordinary test artifact standing
 * in for a third-party adapter, and it deliberately behaves like one: it
 * includes `buchar_direct_provider_v1.h` and NOTHING ELSE from this repository,
 * reaches the C runtime directly the way a vendor's adapter would, and owns
 * every byte it allocates. If this file ever needs a BUCLE header, the ABI has
 * stopped being self-contained and that is the bug.
 *
 * -- the numerical fixture ----------------------------------------------------
 *
 * Dense Gaussian elimination with partial pivoting, over a matrix densified
 * from the caller's CSR. That is a deliberately unambitious implementation and
 * a deliberately DIFFERENT one from anything in the tree: what these tests
 * check is the boundary, and a fixture that shared an algorithm with the native
 * solver could agree with it for the wrong reason. Test systems are a few rows.
 *
 * -- the trace log ------------------------------------------------------------
 *
 * Every fixture appends one line per event to the file named by
 * BUCHAR_DIRECT_FIXTURE_LOG. This is what makes module lifetime observable at
 * all: `--heaptrc` sees the program's own runtime allocations and can say
 * nothing about a separate module's heap or about when that module was
 * unmapped, so the sequence in this log - and in particular where `detach`
 * falls relative to `release_factor` - is the evidence that a factor's own
 * module reference kept its code mapped after its analysis was released.
 */

#include "buchar_direct_provider_v1.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Build-time selector. Each is one deliberate defect except FIXTURE_GOOD and
 * FIXTURE_LEAKY, the second of which is defective in a way only its own log can
 * show. */
#define FIXTURE_GOOD         0
#define FIXTURE_BAD_VERSION  1
#define FIXTURE_BAD_SIZE     2
#define FIXTURE_NULL_SLOT    3
#define FIXTURE_OVERCLAIM    4
#define FIXTURE_FAILPHASE    5
#define FIXTURE_LEAKY        6
#define FIXTURE_NO_QUERY     7
/* BUCHAR/7-2E. Not a defect: a WELL-FORMED provider that, like a real pack,
 * carries its numerical core in a separate library beside it. It is what makes
 * dependent-library resolution executable - see
 * tests/providers/buchar_direct_fixture_kernel.c for why that needed a fixture
 * of its own rather than waiting for a vendor. */
#define FIXTURE_DEPENDENT    8

#ifndef FIXTURE_KIND
#define FIXTURE_KIND FIXTURE_GOOD
#endif

#ifndef FIXTURE_NAME
#define FIXTURE_NAME "unnamed"
#endif

/* ── the trace log ───────────────────────────────────────────────────────── */

static void trace(const char* event) {
  const char* path = getenv("BUCHAR_DIRECT_FIXTURE_LOG");
  if (!path || path[0] == '\0') return;
  FILE* file = fopen(path, "ab");
  if (!file) return;
  fprintf(file, "%s %s\n", FIXTURE_NAME, event);
  fclose(file);
}

/* Module attach and detach, which is the half of the lifetime no call can
 * report. Reason 1 is DLL_PROCESS_ATTACH and reason 0 is DLL_PROCESS_DETACH;
 * they are spelled as numbers so this file needs no <windows.h> either. */
#if !defined(FIXTURE_NO_DLLMAIN)
int __stdcall DllMain(void* instance, unsigned long reason, void* reserved) {
  (void)instance;
  (void)reserved;
  if (reason == 1) trace("attach");
  if (reason == 0) trace("detach");
  return 1;
}
#endif

#if FIXTURE_KIND != FIXTURE_NO_QUERY

/* ── the fixture's own handles ───────────────────────────────────────────── */

typedef struct {
  int64_t  rows;
  int64_t  cols;
  int64_t  nnz;
  int64_t* rowptr;
  int64_t* colidx;
  int32_t  factor_class;
} FixtureAnalysis;

typedef struct {
  int64_t  rows;
  double*  lu;      /* rows x rows, row-major, factored in place */
  int64_t* pivot;   /* the row chosen for each step */
  int32_t  factor_class;
} FixtureFactor;

#if FIXTURE_KIND == FIXTURE_DEPENDENT
/* The dependent library's one entry point, declared here rather than reached
 * through a header. That is deliberate and it is the point of this fixture:
 * what makes this an inter-module dependency is the IMPORT the linker records,
 * not where the prototype came from. A real adapter declares its vendor
 * surface by including the vendor's header; there is exactly one function
 * here, so the prototype is it. */
extern int64_t buchar_fixture_kernel_lu_solve(int64_t n, double* matrix,
                                              double* rhs);
#endif

static buchar_direct_provider_status result(int32_t code, int64_t position) {
  buchar_direct_provider_status status;
  status.code = code;
  status.reserved = 0;
  status.position = position;
  return status;
}

/* ── analyze ─────────────────────────────────────────────────────────────── */

static buchar_direct_provider_status fixture_analyze(
    const buchar_direct_provider_matrix* pattern,
    const buchar_direct_provider_options* options,
    void** out_analysis) {
  trace("analyze");
  if (!out_analysis) return result(BUCHAR_DIRECT_PROVIDER_INVALID_INPUT, -1);
  *out_analysis = 0;
  if (!pattern || !options || options->flags != 0)
    return result(BUCHAR_DIRECT_PROVIDER_INVALID_INPUT, -1);
  if (options->index_width != 64)
    return result(BUCHAR_DIRECT_PROVIDER_UNSUPPORTED, -1);

#if FIXTURE_KIND == FIXTURE_OVERCLAIM
  /* Advertises LU and declines it. The registry must report a missing
   * capability and must NOT quietly route the system anywhere else. */
  trace("overclaim");
  return result(BUCHAR_DIRECT_PROVIDER_UNSUPPORTED, -1);
#endif

#if FIXTURE_KIND == FIXTURE_FAILPHASE
  /* Which phase fails is selected by the factor class, so one library covers
   * all three without needing a channel of its own. LLT fails here. */
  if (options->factor_class == BUCHAR_DIRECT_PROVIDER_CLASS_LLT) {
    trace("analyze-fail");
    return result(BUCHAR_DIRECT_PROVIDER_SINGULAR, 2);
  }
#endif

  FixtureAnalysis* analysis =
      (FixtureAnalysis*)calloc(1, sizeof(FixtureAnalysis));
  if (!analysis) return result(BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED, -1);
  analysis->rows = pattern->rows;
  analysis->cols = pattern->cols;
  analysis->nnz = pattern->nnz;
  analysis->factor_class = options->factor_class;

  /* The pattern is the caller's for the duration of THIS CALL, so a provider
   * that wants it later copies it. Doing so is not incidental to the fixture -
   * it is the ABI clause under test. */
  const size_t ptr_bytes = (size_t)(pattern->rows + 1) * sizeof(int64_t);
  const size_t idx_bytes =
      (size_t)(pattern->nnz > 0 ? pattern->nnz : 1) * sizeof(int64_t);
  analysis->rowptr = (int64_t*)malloc(ptr_bytes);
  analysis->colidx = (int64_t*)malloc(idx_bytes);
  if (!analysis->rowptr || !analysis->colidx) {
    free(analysis->rowptr);
    free(analysis->colidx);
    free(analysis);
    return result(BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED, -1);
  }
  memcpy(analysis->rowptr, pattern->rowptr, ptr_bytes);
  if (pattern->nnz > 0)
    memcpy(analysis->colidx, pattern->colidx,
           (size_t)pattern->nnz * sizeof(int64_t));

  *out_analysis = analysis;
  return result(BUCHAR_DIRECT_PROVIDER_OK, -1);
}

/* ── factor ──────────────────────────────────────────────────────────────── */

static buchar_direct_provider_status fixture_factor(
    void* analysis_handle,
    const buchar_direct_provider_matrix* matrix,
    const buchar_direct_provider_options* options,
    void** out_factor) {
  trace("factor");
  if (!out_factor) return result(BUCHAR_DIRECT_PROVIDER_INVALID_INPUT, -1);
  *out_factor = 0;
  FixtureAnalysis* analysis = (FixtureAnalysis*)analysis_handle;
  if (!analysis || !matrix || !matrix->values || !options)
    return result(BUCHAR_DIRECT_PROVIDER_INVALID_INPUT, -1);

#if FIXTURE_KIND == FIXTURE_FAILPHASE
  if (options->factor_class == BUCHAR_DIRECT_PROVIDER_CLASS_LDLT) {
    trace("factor-fail");
    return result(BUCHAR_DIRECT_PROVIDER_NOT_POSITIVE_DEFINITE, 1);
  }
#endif

  const int64_t n = analysis->rows;
  FixtureFactor* factor = (FixtureFactor*)calloc(1, sizeof(FixtureFactor));
  if (!factor) return result(BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED, -1);
  factor->rows = n;
  factor->factor_class = options->factor_class;
  factor->lu = (double*)calloc((size_t)(n > 0 ? n * n : 1), sizeof(double));
  factor->pivot = (int64_t*)calloc((size_t)(n > 0 ? n : 1), sizeof(int64_t));
  if (!factor->lu || !factor->pivot) {
    free(factor->lu);
    free(factor->pivot);
    free(factor);
    return result(BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED, -1);
  }

  const int64_t* rowptr = (const int64_t*)matrix->rowptr;
  const int64_t* colidx = (const int64_t*)matrix->colidx;
  const double* values = (const double*)matrix->values;
  for (int64_t row = 0; row < n; ++row)
    for (int64_t at = rowptr[row]; at < rowptr[row + 1]; ++at)
      factor->lu[row * n + colidx[at]] = values[at];

#if FIXTURE_KIND == FIXTURE_DEPENDENT
  /* This kind eliminates NOTHING here. It keeps the densified matrix and hands
   * the whole factor-and-substitute to the dependent library at solve time,
   * which is what makes a correct answer proof that the library was mapped AND
   * ENTERED. A dependency that is merely present, and whose code never runs,
   * would let the lane pass for the wrong reason.
   *
   * One consequence, stated because it differs from every other kind: a
   * singular matrix is reported from `solve` rather than from `factor`, since
   * that is where the elimination now happens. The ABI permits either. */
  *out_factor = factor;
  return result(BUCHAR_DIRECT_PROVIDER_OK, -1);
#else
  /* Right-looking dense elimination with partial pivoting. */
  for (int64_t step = 0; step < n; ++step) {
    int64_t best = step;
    double magnitude = factor->lu[step * n + step];
    if (magnitude < 0) magnitude = -magnitude;
    for (int64_t row = step + 1; row < n; ++row) {
      double candidate = factor->lu[row * n + step];
      if (candidate < 0) candidate = -candidate;
      if (candidate > magnitude) {
        magnitude = candidate;
        best = row;
      }
    }
    if (magnitude == 0.0) {
      free(factor->lu);
      free(factor->pivot);
      free(factor);
      return result(BUCHAR_DIRECT_PROVIDER_SINGULAR, step);
    }
    factor->pivot[step] = best;
    if (best != step)
      for (int64_t col = 0; col < n; ++col) {
        const double swap = factor->lu[step * n + col];
        factor->lu[step * n + col] = factor->lu[best * n + col];
        factor->lu[best * n + col] = swap;
      }
    for (int64_t row = step + 1; row < n; ++row) {
      const double multiplier =
          factor->lu[row * n + step] / factor->lu[step * n + step];
      factor->lu[row * n + step] = multiplier;
      for (int64_t col = step + 1; col < n; ++col)
        factor->lu[row * n + col] -= multiplier * factor->lu[step * n + col];
    }
  }

  *out_factor = factor;
  return result(BUCHAR_DIRECT_PROVIDER_OK, -1);
#endif
}

/* ── solve ───────────────────────────────────────────────────────────────── */

static buchar_direct_provider_status fixture_solve(
    void* factor_handle,
    const buchar_direct_provider_options* options,
    const double* rhs, int64_t rhs_rows, int64_t rhs_count,
    double* solution, int64_t solution_rows) {
  trace("solve");
  FixtureFactor* factor = (FixtureFactor*)factor_handle;
  if (!factor || !rhs || !solution || !options)
    return result(BUCHAR_DIRECT_PROVIDER_INVALID_INPUT, -1);
  if (rhs_rows != factor->rows || solution_rows != factor->rows
      || rhs_count < 1)
    return result(BUCHAR_DIRECT_PROVIDER_INVALID_INPUT, -1);

#if FIXTURE_KIND == FIXTURE_FAILPHASE
  if (options->factor_class == BUCHAR_DIRECT_PROVIDER_CLASS_LU) {
    trace("solve-fail");
    return result(BUCHAR_DIRECT_PROVIDER_INTERNAL, -1);
  }
#endif

  const int64_t n = factor->rows;

#if FIXTURE_KIND == FIXTURE_DEPENDENT
  /* Delegate to the library beside us, once per right-hand side. The kernel
   * destroys the matrix it is given, so each call gets a fresh copy - which is
   * also why the densified matrix was kept rather than factored in place. */
  {
    double* scratch = (double*)malloc((size_t)(n > 0 ? n * n : 1)
                                      * sizeof(double));
    if (!scratch) return result(BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED, -1);
    for (int64_t column = 0; column < rhs_count; ++column) {
      double* x = solution + column * n;
      const double* b = rhs + column * n;
      for (int64_t at = 0; at < n * n; ++at) scratch[at] = factor->lu[at];
      for (int64_t row = 0; row < n; ++row) x[row] = b[row];
      const int64_t zero_pivot =
          buchar_fixture_kernel_lu_solve(n, scratch, x);
      if (zero_pivot >= 0) {
        free(scratch);
        return result(BUCHAR_DIRECT_PROVIDER_SINGULAR, zero_pivot);
      }
    }
    free(scratch);
  }
  return result(BUCHAR_DIRECT_PROVIDER_OK, -1);
#endif

  /* Column-major, each right-hand side contiguous - the layout the ABI states
   * and the one both vendor interfaces take natively. */
  for (int64_t column = 0; column < rhs_count; ++column) {
    double* x = solution + column * n;
    const double* b = rhs + column * n;
    for (int64_t row = 0; row < n; ++row) x[row] = b[row];
    for (int64_t step = 0; step < n; ++step) {
      const int64_t chosen = factor->pivot[step];
      if (chosen != step) {
        const double swap = x[step];
        x[step] = x[chosen];
        x[chosen] = swap;
      }
      for (int64_t row = step + 1; row < n; ++row)
        x[row] -= factor->lu[row * n + step] * x[step];
    }
    for (int64_t step = n; step-- > 0;) {
      for (int64_t col = step + 1; col < n; ++col)
        x[step] -= factor->lu[step * n + col] * x[col];
      x[step] /= factor->lu[step * n + step];
    }
  }
  return result(BUCHAR_DIRECT_PROVIDER_OK, -1);
}

/* ── release ─────────────────────────────────────────────────────────────── */

static void fixture_release_analysis(void* analysis_handle) {
  trace("release_analysis");
#if FIXTURE_KIND == FIXTURE_LEAKY
  /* The leaking provider: it is told to free and does not. What this fixture
   * proves is a negative - a provider's own leak stays the provider's, and the
   * host still releases its resource, drops its module reference and exits
   * clean. A host that leaked alongside it would be indistinguishable here from
   * one that did not, which is why the trace log records the calls. */
  (void)analysis_handle;
  trace("leak_analysis");
  return;
#else
  FixtureAnalysis* analysis = (FixtureAnalysis*)analysis_handle;
  if (!analysis) return;
  free(analysis->rowptr);
  free(analysis->colidx);
  free(analysis);
#endif
}

static void fixture_release_factor(void* factor_handle) {
  trace("release_factor");
#if FIXTURE_KIND == FIXTURE_LEAKY
  (void)factor_handle;
  trace("leak_factor");
  return;
#else
  FixtureFactor* factor = (FixtureFactor*)factor_handle;
  if (!factor) return;
  free(factor->lu);
  free(factor->pivot);
  free(factor);
#endif
}

/* ── the table ───────────────────────────────────────────────────────────── */

#if FIXTURE_KIND == FIXTURE_FAILPHASE || FIXTURE_KIND == FIXTURE_LEAKY
/* The failing and leaking fixtures advertise all three square classes, because
 * which class is asked for is how the failing one selects its phase. */
#define FIXTURE_CLASS_CAPS (BUCHAR_DIRECT_PROVIDER_CAP_LU     \
                            | BUCHAR_DIRECT_PROVIDER_CAP_LLT  \
                            | BUCHAR_DIRECT_PROVIDER_CAP_LDLT)
#else
#define FIXTURE_CLASS_CAPS BUCHAR_DIRECT_PROVIDER_CAP_LU
#endif

static const buchar_direct_provider_v1 kFixtureTable = {
#if FIXTURE_KIND == FIXTURE_BAD_VERSION
  /* A version this host does not implement. The host must see it and refuse
   * before it reads any other field, which is why the version is first. */
  2u,
#else
  BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION,
#endif
#if FIXTURE_KIND == FIXTURE_BAD_SIZE
  /* The same ABI version compiled against a different header. Nothing but the
   * size can catch this, and every field after it would be read at the wrong
   * offset if it did not. */
  (uint32_t)(sizeof(buchar_direct_provider_v1) - 8u),
#else
  (uint32_t)sizeof(buchar_direct_provider_v1),
#endif
  BUCHAR_DIRECT_PROVIDER_ARCH_X86_64,
  0u,
  FIXTURE_CLASS_CAPS
      | BUCHAR_DIRECT_PROVIDER_CAP_REAL64
      | BUCHAR_DIRECT_PROVIDER_CAP_INDEX64
      | BUCHAR_DIRECT_PROVIDER_CAP_MULTIPLE_RHS
      | BUCHAR_DIRECT_PROVIDER_CAP_PATTERN_REUSE
      | BUCHAR_DIRECT_PROVIDER_CAP_THREAD_CONTROL,
  FIXTURE_NAME,
  "7-2D",
  fixture_analyze,
#if FIXTURE_KIND == FIXTURE_NULL_SLOT
  /* A table with a hole. A provider that does not implement a class answers
   * UNSUPPORTED from the call; a null slot is not that, it is a table the host
   * would crash on, so the host refuses it as incompatible. */
  0,
#else
  fixture_factor,
#endif
  fixture_solve,
  fixture_release_analysis,
  fixture_release_factor
};

__declspec(dllexport) const buchar_direct_provider_v1*
buchar_direct_provider_v1_query(uint32_t requested_abi_version) {
  trace("query");
#if FIXTURE_KIND == FIXTURE_BAD_VERSION
  /* Answers whatever it is asked, with a table that says otherwise. A provider
   * refusing the request outright is the well-behaved case and is covered by
   * the absent-file lane; this one is the case the struct's first field is for. */
  (void)requested_abi_version;
  return &kFixtureTable;
#else
  if (requested_abi_version != BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION) return 0;
  return &kFixtureTable;
#endif
}

#else  /* FIXTURE_NO_QUERY */

/* A library that loads and is not a provider. It exports something, so the
 * module maps and the failure is precisely the missing query symbol rather
 * than a load error standing in for one. */
__declspec(dllexport) int buchar_direct_fixture_not_a_provider(void) {
  trace("wrong_symbol");
  return 0;
}

#endif
