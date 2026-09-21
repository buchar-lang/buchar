/* =============================================
 * File: tests\providers\buchar_onemkl_conformance.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * BUCHAR/7-2F - the oneMKL PARDISO adapter's own conformance driver.
 *
 * WHAT THIS IS AND IS NOT. It is a host, standing where the BUCHAR provider
 * registry stands: it opens the adapter as a module, resolves the one exported
 * symbol, and drives the frozen ABI directly. It therefore checks the ADAPTER -
 * capability honesty, the phase mapping, the factor-class translation, the
 * status vocabulary, and the handle-independence rule. It is deliberately NOT a
 * check of discovery, policy, or pack layout: those are properties of the
 * registry and of the environment a program runs in, they are already audited
 * by tests/providers/check_direct_providers.py, and duplicating them here would
 * produce a second answer to a question that already has an owner.
 *
 * It includes the provider ABI header and nothing else from this repository,
 * exactly as the adapter does, so what it exercises is the contract rather than
 * an implementation detail the two happen to share.
 *
 * Every case names an EXPECTED status and fails loudly on any other, including
 * on success where a failure was required. A conformance driver that accepted
 * "no crash" would pass against an adapter that answered nothing correctly.
 */

#include "buchar_direct_provider_v1.h"

#include <windows.h>

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int g_failures = 0;
static int g_checks = 0;

static const char *status_name(int32_t code) {
  switch (code) {
    case BUCHAR_DIRECT_PROVIDER_OK:                    return "OK";
    case BUCHAR_DIRECT_PROVIDER_INVALID_INPUT:         return "INVALID_INPUT";
    case BUCHAR_DIRECT_PROVIDER_ALLOCATION_FAILED:     return "ALLOCATION_FAILED";
    case BUCHAR_DIRECT_PROVIDER_SINGULAR:              return "SINGULAR";
    case BUCHAR_DIRECT_PROVIDER_NOT_POSITIVE_DEFINITE: return "NOT_POSITIVE_DEFINITE";
    case BUCHAR_DIRECT_PROVIDER_UNSUPPORTED:           return "UNSUPPORTED";
    case BUCHAR_DIRECT_PROVIDER_INTERNAL:              return "INTERNAL";
    default:                                           return "<unknown>";
  }
}

static void check(const char *what, int ok, const char *detail) {
  ++g_checks;
  if (ok) {
    printf("  ok    %s\n", what);
  } else {
    ++g_failures;
    printf("  FAIL  %s -- %s\n", what, detail);
  }
}

static void check_status(const char *what, buchar_direct_provider_status got,
                         int32_t want) {
  char detail[160];
  sprintf(detail, "expected %s, got %s (position %lld)", status_name(want),
          status_name(got.code), (long long)got.position);
  check(what, got.code == want, detail);
}

static buchar_direct_provider_options make_options(int32_t factor_class) {
  buchar_direct_provider_options o;
  memset(&o, 0, sizeof o);
  o.factor_class = factor_class;
  o.index_width = 64;
  o.thread_count = 1;      /* F3: explicit, never the ambient environment */
  o.transpose = 0;
  o.flags = 0u;
  o.reserved = 0u;
  return o;
}

static buchar_direct_provider_matrix make_matrix(int64_t n, int64_t nnz,
                                                 const int64_t *rowptr,
                                                 const int64_t *colidx,
                                                 const double *values) {
  buchar_direct_provider_matrix m;
  m.rows = n;
  m.cols = n;
  m.nnz = nnz;
  m.rowptr = rowptr;
  m.colidx = colidx;
  m.values = values;
  return m;
}

static int close_enough(const double *x, const double *expect, int64_t n) {
  int64_t i;
  for (i = 0; i < n; ++i) {
    if (fabs(x[i] - expect[i]) > 1e-9) {
      return 0;
    }
  }
  return 1;
}

/* ---------------------------------------------------------------- fixtures */

/* 5x5 real nonsymmetric, zero-based CSR, ascending columns within a row. */
static const int64_t g_lu_rowptr[6]  = {0, 3, 5, 8, 11, 13};
static const int64_t g_lu_colidx[13] = {0, 1, 3,  0, 1,  2, 3, 4,  0, 2, 3,  1, 4};
static const double  g_lu_values[13] = {1, -1, -3,  -2, 5,  4, 6, 4,
                                        -4, 2, 7,  8, -5};
static const double  g_lu_rhs[5]     = {-13, 8, 56, 30, -9};   /* A*{1..5} */
static const double  g_lu_expect[5]  = {1, 2, 3, 4, 5};

/* 4x4 SPD, supplied as the FULL symmetric matrix -- which is what BUCHAR has.
 * PARDISO reads only the upper triangle for its symmetric types, so this is
 * the case that exercises the adapter's structural extraction. */
static const int64_t g_spd_rowptr[5]  = {0, 3, 6, 9, 12};
static const int64_t g_spd_colidx[12] = {0, 1, 3,  0, 1, 2,  1, 2, 3,  0, 2, 3};
static const double  g_spd_values[12] = {4, 1, 1,  1, 3, 1,  1, 3, 1,  1, 1, 5};
static const double  g_spd_rhs[4]     = {10, 10, 15, 24};
static const double  g_spd_expect[4]  = {1, 2, 3, 4};

/* ------------------------------------------------------------------- cases */

/* One full lifecycle, asserting the result of each phase and the solution. */
static void case_solve(const buchar_direct_provider_v1 *p, const char *what,
                       int32_t factor_class, int64_t n, int64_t nnz,
                       const int64_t *rowptr, const int64_t *colidx,
                       const double *values, const double *rhs,
                       const double *expect, int32_t want_factor_status) {
  buchar_direct_provider_options options = make_options(factor_class);
  buchar_direct_provider_matrix pattern =
      make_matrix(n, nnz, rowptr, colidx, NULL);
  buchar_direct_provider_matrix matrix =
      make_matrix(n, nnz, rowptr, colidx, values);
  buchar_direct_provider_status s;
  void *analysis = NULL;
  void *factor = NULL;
  double *x;
  char label[160];

  printf("%s\n", what);

  s = p->analyze(&pattern, &options, &analysis);
  check_status("analyze", s, BUCHAR_DIRECT_PROVIDER_OK);
  if (s.code != BUCHAR_DIRECT_PROVIDER_OK) {
    return;
  }
  check("analyze published a handle", analysis != NULL, "handle is null");

  s = p->factor(analysis, &matrix, &options, &factor);
  check_status("factor", s, want_factor_status);

  if (want_factor_status != BUCHAR_DIRECT_PROVIDER_OK) {
    /* A failed factor must publish nothing: the ABI says *out_factor is null
     * on any non-OK result, which is what keeps a failure atomic. */
    check("failed factor published no handle", factor == NULL,
          "a handle was published alongside a failure");
    p->release_analysis(analysis);
    return;
  }
  if (s.code != BUCHAR_DIRECT_PROVIDER_OK) {
    p->release_analysis(analysis);
    return;
  }

  x = (double *)calloc((size_t)n, sizeof(double));
  s = p->solve(factor, &options, rhs, n, 1, x, n);
  check_status("solve", s, BUCHAR_DIRECT_PROVIDER_OK);
  sprintf(label, "solution matches (first residual component %.3g)",
          fabs(x[0] - expect[0]));
  check(label, close_enough(x, expect, n), "solution is wrong");

  free(x);
  p->release_factor(factor);
  p->release_analysis(analysis);
}

/* The ABI's independence rule, which PARDISO's fused `pt` state does not give
 * for free: two factors from one analysis, both alive, and the survivor still
 * usable after its analysis AND its sibling are gone. */
static void case_independence(const buchar_direct_provider_v1 *p) {
  buchar_direct_provider_options options =
      make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LU);
  buchar_direct_provider_matrix pattern =
      make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, NULL);
  buchar_direct_provider_matrix matrix =
      make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, g_lu_values);
  buchar_direct_provider_status s;
  void *analysis = NULL;
  void *first = NULL;
  void *second = NULL;
  double x[5];

  printf("two factors from one analysis, and a factor outliving both\n");

  s = p->analyze(&pattern, &options, &analysis);
  check_status("analyze", s, BUCHAR_DIRECT_PROVIDER_OK);
  if (s.code != BUCHAR_DIRECT_PROVIDER_OK) {
    return;
  }

  s = p->factor(analysis, &matrix, &options, &first);
  check_status("first factor", s, BUCHAR_DIRECT_PROVIDER_OK);
  s = p->factor(analysis, &matrix, &options, &second);
  check_status("second factor from the same analysis", s,
               BUCHAR_DIRECT_PROVIDER_OK);
  check("the two factors are distinct handles", first != second,
        "one handle was returned twice");

  memset(x, 0, sizeof x);
  s = p->solve(first, &options, g_lu_rhs, 5, 1, x, 5);
  check_status("solve through the first factor", s, BUCHAR_DIRECT_PROVIDER_OK);
  check("first factor solved correctly", close_enough(x, g_lu_expect, 5),
        "solution is wrong");

  /* Release the analysis FIRST. The ABI says a factor derived from it stays
   * usable, which is the whole reason a factor carries its own copies here. */
  p->release_analysis(analysis);
  p->release_factor(first);

  memset(x, 0, sizeof x);
  s = p->solve(second, &options, g_lu_rhs, 5, 1, x, 5);
  check_status("solve after releasing the analysis and the sibling", s,
               BUCHAR_DIRECT_PROVIDER_OK);
  check("surviving factor solved correctly", close_enough(x, g_lu_expect, 5),
        "solution is wrong");

  p->release_factor(second);
}

static void case_multiple_rhs_and_transpose(
    const buchar_direct_provider_v1 *p) {
  buchar_direct_provider_options options =
      make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LU);
  buchar_direct_provider_matrix pattern =
      make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, NULL);
  buchar_direct_provider_matrix matrix =
      make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, g_lu_values);
  buchar_direct_provider_status s;
  void *analysis = NULL;
  void *factor = NULL;
  /* Column-major: two right-hand sides, each contiguous. */
  const double rhs2[10] = {-13, 8, 56, 30, -9,     /* A*{1,2,3,4,5} */
                            -3, 3, 14,  5,  3};    /* A*{1,1,1,1,1} */
  const double expect2[10] = {1, 2, 3, 4, 5,  1, 1, 1, 1, 1};
  /* A^T * {1,2,3,4,5} */
  const double rhs_t[5] = {-19, 49, 20, 43, -13};
  double x[10];

  printf("multiple right-hand sides, and the transposed solve\n");

  s = p->analyze(&pattern, &options, &analysis);
  check_status("analyze", s, BUCHAR_DIRECT_PROVIDER_OK);
  if (s.code != BUCHAR_DIRECT_PROVIDER_OK) {
    return;
  }
  s = p->factor(analysis, &matrix, &options, &factor);
  check_status("factor", s, BUCHAR_DIRECT_PROVIDER_OK);
  if (s.code != BUCHAR_DIRECT_PROVIDER_OK) {
    p->release_analysis(analysis);
    return;
  }

  memset(x, 0, sizeof x);
  s = p->solve(factor, &options, rhs2, 5, 2, x, 5);
  check_status("solve with two right-hand sides", s,
               BUCHAR_DIRECT_PROVIDER_OK);
  check("both columns solved correctly", close_enough(x, expect2, 10),
        "one of the two solutions is wrong");

  /* The same factor, used the other way round: transpose is a solve-time
   * input in this ABI, so no refactorization may be required. */
  options.transpose = 1;
  memset(x, 0, sizeof x);
  s = p->solve(factor, &options, rhs_t, 5, 1, x, 5);
  check_status("transposed solve on the same factor", s,
               BUCHAR_DIRECT_PROVIDER_OK);
  check("transposed solve correct", close_enough(x, g_lu_expect, 5),
        "A^T x = b gave the wrong answer");

  /* And back again, to prove the flag did not stick to the factor. */
  options.transpose = 0;
  memset(x, 0, sizeof x);
  s = p->solve(factor, &options, g_lu_rhs, 5, 1, x, 5);
  check_status("ordinary solve after a transposed one", s,
               BUCHAR_DIRECT_PROVIDER_OK);
  check("ordinary solve still correct", close_enough(x, g_lu_expect, 5),
        "the transpose flag persisted across calls");

  p->release_factor(factor);
  p->release_analysis(analysis);
}

/* Requests the adapter must refuse, each with the specific refusal the ABI
 * names. A provider that answered INTERNAL to all of these would be useless to
 * a policy that distinguishes them. */
static void case_refusals(const buchar_direct_provider_v1 *p) {
  buchar_direct_provider_matrix pattern =
      make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, NULL);
  buchar_direct_provider_status s;
  void *analysis = NULL;

  printf("requests that must be refused, and refused specifically\n");

  {
    /* QR: PARDISO has none, CAP_QR reads false, and the call must say so. */
    buchar_direct_provider_options o =
        make_options(BUCHAR_DIRECT_PROVIDER_CLASS_QR);
    analysis = NULL;
    s = p->analyze(&pattern, &o, &analysis);
    check_status("QR is refused as UNSUPPORTED", s,
                 BUCHAR_DIRECT_PROVIDER_UNSUPPORTED);
    check("refused analyze published no handle", analysis == NULL,
          "a handle was published alongside a refusal");
  }
  {
    /* A width that was never advertised. */
    buchar_direct_provider_options o =
        make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LU);
    o.index_width = 32;
    analysis = NULL;
    s = p->analyze(&pattern, &o, &analysis);
    check_status("index_width 32 is refused as UNSUPPORTED", s,
                 BUCHAR_DIRECT_PROVIDER_UNSUPPORTED);
  }
  {
    /* Version 1 defines no flag, and an unknown one must be rejected rather
     * than ignored -- that is what lets version 2 add one safely. */
    buchar_direct_provider_options o =
        make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LU);
    o.flags = 1u;
    analysis = NULL;
    s = p->analyze(&pattern, &o, &analysis);
    check_status("a non-zero flags word is refused as INVALID_INPUT", s,
                 BUCHAR_DIRECT_PROVIDER_INVALID_INPUT);
  }
  {
    /* A rectangular matrix, for factor classes that are all square. */
    buchar_direct_provider_options o =
        make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LU);
    buchar_direct_provider_matrix oblong =
        make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, NULL);
    oblong.cols = 4;
    analysis = NULL;
    s = p->analyze(&oblong, &o, &analysis);
    check_status("a non-square matrix is refused as INVALID_INPUT", s,
                 BUCHAR_DIRECT_PROVIDER_INVALID_INPUT);
  }
  {
    /* Factoring an analysis under a different class than it was built for.
     * The pattern was retained in that class's orientation, so this is a
     * structural mismatch rather than a change of algorithm. */
    buchar_direct_provider_options built =
        make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LU);
    buchar_direct_provider_options other =
        make_options(BUCHAR_DIRECT_PROVIDER_CLASS_LLT);
    buchar_direct_provider_matrix matrix =
        make_matrix(5, 13, g_lu_rowptr, g_lu_colidx, g_lu_values);
    void *factor = NULL;
    analysis = NULL;
    s = p->analyze(&pattern, &built, &analysis);
    check_status("analyze for LU", s, BUCHAR_DIRECT_PROVIDER_OK);
    if (s.code == BUCHAR_DIRECT_PROVIDER_OK) {
      s = p->factor(analysis, &matrix, &other, &factor);
      check_status("factoring an LU analysis as LLT is refused", s,
                   BUCHAR_DIRECT_PROVIDER_INVALID_INPUT);
      check("refused factor published no handle", factor == NULL,
            "a handle was published alongside a refusal");
      p->release_analysis(analysis);
    }
  }
}

/* The capability table must describe this adapter honestly. The ABI is explicit
 * that advertising a bit and then refusing it is a defect, so the bits are
 * checked against what the other cases here prove. */
static void case_capabilities(const buchar_direct_provider_v1 *p) {
  uint64_t caps = p->capabilities;

  printf("the capability table\n");
  check("ABI version is 1",
        p->abi_version == BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION, "wrong");
  check("struct_size matches this header",
        p->struct_size == (uint32_t)sizeof(buchar_direct_provider_v1),
        "the adapter was built against a different header revision");
  check("target architecture is x86-64",
        p->target_arch == BUCHAR_DIRECT_PROVIDER_ARCH_X86_64, "wrong");
  check("no function slot is null",
        p->analyze && p->factor && p->solve && p->release_analysis &&
            p->release_factor,
        "a required entry point is missing");
  check("identifies itself", p->name != NULL && p->name[0] != '\0',
        "name is empty");
  check("reports a version string",
        p->version != NULL && p->version[0] != '\0', "version is empty");

  check("claims LU", (caps & BUCHAR_DIRECT_PROVIDER_CAP_LU) != 0, "missing");
  check("claims LLT", (caps & BUCHAR_DIRECT_PROVIDER_CAP_LLT) != 0, "missing");
  check("claims LDLT", (caps & BUCHAR_DIRECT_PROVIDER_CAP_LDLT) != 0,
        "missing");
  check("claims real64", (caps & BUCHAR_DIRECT_PROVIDER_CAP_REAL64) != 0,
        "missing");
  check("claims 64-bit indices",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_INDEX64) != 0, "missing");
  check("claims multiple right-hand sides",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_MULTIPLE_RHS) != 0, "missing");
  check("claims the transposed solve",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_TRANSPOSE_SOLVE) != 0, "missing");
  check("claims pattern reuse",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_PATTERN_REUSE) != 0, "missing");
  check("claims thread control",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_THREAD_CONTROL) != 0, "missing");

  /* The two that must read FALSE, and the reason each does. */
  check("does NOT claim QR, which PARDISO has no implementation of",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_QR) == 0,
        "CAP_QR is set but every QR request is refused");
  check("does NOT claim complex128, which this adapter does not implement",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_COMPLEX128) == 0,
        "CAP_COMPLEX128 is set but only the real path exists");
  check("does NOT claim 32-bit indices, because it never narrows",
        (caps & BUCHAR_DIRECT_PROVIDER_CAP_INDEX32) == 0,
        "CAP_INDEX32 is set but index_width 32 is refused");
}

int main(int argc, char **argv) {
  HMODULE module;
  buchar_direct_provider_v1_query_fn query;
  const buchar_direct_provider_v1 *provider;
  wchar_t wide[1024];

  setvbuf(stdout, NULL, _IONBF, 0);

  if (argc < 2) {
    fprintf(stderr, "usage: %s <path to buchar_direct_onemkl_v1.dll>\n",
            argv[0]);
    return 2;
  }

  MultiByteToWideChar(CP_UTF8, 0, argv[1], -1, wide, 1024);

  /* The LOAD_LIBRARY_SEARCH_* flags require a fully qualified path, and a path
   * spelled with forward slashes is not recognized as one - the load then fails
   * with ERROR_MOD_NOT_FOUND even though the file is exactly where it says.
   * Normalizing here means the driver behaves the same whichever way a caller
   * spells the path. */
  {
    size_t i;
    for (i = 0; wide[i] != L'\0'; ++i) {
      if (wide[i] == L'/') {
        wide[i] = L'\\';
      }
    }
  }

  /* The same load flags the BUCHAR registry uses: dependent libraries resolve
   * from the adapter's OWN directory, which is what lets a pack carry Intel's
   * runtime beside the adapter without touching %PATH%. */
  module = LoadLibraryExW(wide, NULL,
                          LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR |
                              LOAD_LIBRARY_SEARCH_DEFAULT_DIRS);
  if (module == NULL) {
    fprintf(stderr, "could not load %s (error %lu)\n", argv[1],
            (unsigned long)GetLastError());
    return 2;
  }

  query = (buchar_direct_provider_v1_query_fn)(void *)GetProcAddress(
      module, BUCHAR_DIRECT_PROVIDER_V1_QUERY_SYMBOL);
  if (query == NULL) {
    fprintf(stderr, "module exports no %s\n",
            BUCHAR_DIRECT_PROVIDER_V1_QUERY_SYMBOL);
    FreeLibrary(module);
    return 2;
  }

  check("a version this provider does not implement returns null",
        query(99u) == NULL, "a table was returned for ABI version 99");

  provider = query(BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION);
  if (provider == NULL) {
    fprintf(stderr, "query returned no table for ABI version 1\n");
    FreeLibrary(module);
    return 2;
  }
  printf("provider: %s %s\n\n", provider->name, provider->version);

  check("a second query answers identically",
        query(BUCHAR_DIRECT_PROVIDER_V1_ABI_VERSION) == provider,
        "the table moved between queries");

  case_capabilities(provider);
  printf("\n");

  case_solve(provider, "LU on a 5x5 nonsymmetric system",
             BUCHAR_DIRECT_PROVIDER_CLASS_LU, 5, 13, g_lu_rowptr, g_lu_colidx,
             g_lu_values, g_lu_rhs, g_lu_expect, BUCHAR_DIRECT_PROVIDER_OK);
  printf("\n");

  /* The SPD matrix arrives FULL, as BUCHAR's CSR always will. Getting the
   * right answer is what proves the upper-triangle extraction. */
  case_solve(provider, "LLT on a 4x4 SPD system supplied as a full matrix",
             BUCHAR_DIRECT_PROVIDER_CLASS_LLT, 4, 12, g_spd_rowptr,
             g_spd_colidx, g_spd_values, g_spd_rhs, g_spd_expect,
             BUCHAR_DIRECT_PROVIDER_OK);
  printf("\n");

  case_solve(provider, "LDLT on the same system",
             BUCHAR_DIRECT_PROVIDER_CLASS_LDLT, 4, 12, g_spd_rowptr,
             g_spd_colidx, g_spd_values, g_spd_rhs, g_spd_expect,
             BUCHAR_DIRECT_PROVIDER_OK);
  printf("\n");

  {
    /* Rank-deficient: row 1 is twice row 0. THIS IS THE CASE THAT MATTERS
     * MOST. PARDISO returns success here and hands back a plausible vector;
     * only the perturbed-pivot counter reveals it repaired a pivot to do so.
     * If this case ever reports OK, BUCHAR is silently solving singular
     * systems and reporting ns_ok. */
    static const int64_t rowptr[4] = {0, 3, 6, 9};
    static const int64_t colidx[9] = {0, 1, 2, 0, 1, 2, 0, 1, 2};
    static const double  values[9] = {1, 2, 3,  2, 4, 6,  1, 1, 1};
    static const double  rhs[3] = {6, 12, 3};
    static const double  none[3] = {0, 0, 0};
    case_solve(provider, "a singular system must be reported, not repaired",
               BUCHAR_DIRECT_PROVIDER_CLASS_LU, 3, 9, rowptr, colidx, values,
               rhs, none, BUCHAR_DIRECT_PROVIDER_SINGULAR);
    printf("\n");
  }
  {
    /* [1 2; 2 1] has eigenvalues 3 and -1, so the SPD class must refuse it
     * with the specific status rather than with generic singularity. */
    static const int64_t rowptr[3] = {0, 2, 4};
    static const int64_t colidx[4] = {0, 1,  0, 1};
    static const double  values[4] = {1, 2,  2, 1};
    static const double  rhs[2] = {1, 1};
    static const double  none[2] = {0, 0};
    case_solve(provider, "an indefinite system refused by the SPD class",
               BUCHAR_DIRECT_PROVIDER_CLASS_LLT, 2, 4, rowptr, colidx, values,
               rhs, none, BUCHAR_DIRECT_PROVIDER_NOT_POSITIVE_DEFINITE);
    printf("\n");
  }

  case_independence(provider);
  printf("\n");
  case_multiple_rhs_and_transpose(provider);
  printf("\n");
  case_refusals(provider);
  printf("\n");

  FreeLibrary(module);

  printf("%d checks, %d failure(s)\n", g_checks, g_failures);
  return g_failures == 0 ? 0 : 1;
}
