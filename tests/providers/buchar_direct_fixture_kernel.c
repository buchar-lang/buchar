/* =============================================
 * File: tests\providers\buchar_direct_fixture_kernel.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR language implementation
 *
 * BUCHAR/7-2E - the fixture provider's own dependent library.
 *
 * WHY THIS EXISTS. A real provider pack ships the adapter plus the vendor
 * runtime it links against, and the property that makes such a pack work is
 * that `bucle_dynlib_open` opens the adapter with
 * LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR - so the adapter's OWN directory is searched
 * for its dependencies, and the working directory and %PATH% are not.
 *
 * Nothing had tested that. 7-2E's SuperLU adapter statically links its vendor
 * (SuperLU's internal CBLAS cannot be built as a Windows DLL - it needs symbols
 * from SuperLU's own SRC, which links against it in turn, and a DLL must
 * resolve fully at link time), so it has no dependent library to resolve. The
 * first pack with one would be 7-2F's, where the dependency problem and Intel's
 * import boundary would arrive together.
 *
 * So this is 7-2D's own move, one level down: a dependency that THIS repository
 * owns. The test is then authoritative by construction rather than a guess
 * about somebody else's library, and it is executable with no vendor SDK
 * anywhere - which is the property that made 7-2D mergeable at all.
 *
 * WHAT IT PROVES, and it is a set of four things:
 *
 *   - a dependent DLL beside the adapter resolves, and is actually CALLED;
 *   - a pack missing it fails cleanly rather than half-loading;
 *   - a dependent DLL reachable only through %PATH% does NOT resolve;
 *   - nor does one reachable only through the working directory.
 *
 * The last two are the whole point of the safe-search flags, and they had been
 * verified for the adapter itself and never for what the adapter pulls in.
 *
 * This is not a runtime fragment and not a BUCHAR component. It is an ordinary
 * test artifact standing in for a vendor runtime, and it reaches the C runtime
 * directly the way one would.
 */

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

/* Exported deliberately, because the fixture provider imports it by name. This
 * is the vendor-runtime side of a pack: it exports what its consumer needs and
 * the consumer carries an import for it, so a missing file is a LOAD failure
 * rather than a silent fallback. */
#if defined(_WIN32)
#define FIXTURE_KERNEL_EXPORT __declspec(dllexport)
#else
#define FIXTURE_KERNEL_EXPORT __attribute__((visibility("default")))
#endif

static void kernel_trace(const char* event) {
  const char* path = getenv("BUCHAR_DIRECT_FIXTURE_LOG");
  if (!path || path[0] == '\0') return;
  FILE* file = fopen(path, "ab");
  if (!file) return;
  fprintf(file, "kernel %s\n", event);
  fclose(file);
}

#if !defined(FIXTURE_KERNEL_NO_DLLMAIN)
/* Reason 1 is DLL_PROCESS_ATTACH and 0 is DLL_PROCESS_DETACH, spelled as
 * numbers so this file needs no <windows.h> either. `kernel attach` in the
 * trace log is the evidence that the dependent library was mapped - which is
 * the half of dependency resolution no return value can report. */
int __stdcall DllMain(void* instance, unsigned long reason, void* reserved) {
  (void)instance;
  (void)reserved;
  if (reason == 1) kernel_trace("attach");
  if (reason == 0) kernel_trace("detach");
  return 1;
}
#endif

/* Dense LU with partial pivoting, in place, over a row-major `n` by `n`.
 * Returns the zero-pivot column or -1.
 *
 * The elimination lives HERE rather than in the fixture provider precisely so
 * that a solve which produces the right answer is proof the dependent library
 * was loaded and entered. A dependency that is merely present, and whose code
 * never runs, would let the lane pass for the wrong reason. */
FIXTURE_KERNEL_EXPORT int64_t buchar_fixture_kernel_lu_solve(
    int64_t n, double* matrix, double* rhs) {
  kernel_trace("lu_solve");
  if (n <= 0 || !matrix || !rhs) return 0;

  for (int64_t step = 0; step < n; ++step) {
    int64_t pivot = step;
    double best = matrix[step * n + step];
    if (best < 0.) best = -best;
    for (int64_t row = step + 1; row < n; ++row) {
      double candidate = matrix[row * n + step];
      if (candidate < 0.) candidate = -candidate;
      if (candidate > best) {
        best = candidate;
        pivot = row;
      }
    }
    if (best == 0.) return step;
    if (pivot != step) {
      for (int64_t column = 0; column < n; ++column) {
        const double swap = matrix[step * n + column];
        matrix[step * n + column] = matrix[pivot * n + column];
        matrix[pivot * n + column] = swap;
      }
      const double swap = rhs[step];
      rhs[step] = rhs[pivot];
      rhs[pivot] = swap;
    }
    for (int64_t row = step + 1; row < n; ++row) {
      const double factor = matrix[row * n + step] / matrix[step * n + step];
      if (factor == 0.) continue;
      for (int64_t column = step; column < n; ++column)
        matrix[row * n + column] -= factor * matrix[step * n + column];
      rhs[row] -= factor * rhs[step];
    }
  }

  for (int64_t row = n - 1; row >= 0; --row) {
    double sum = rhs[row];
    for (int64_t column = row + 1; column < n; ++column)
      sum -= matrix[row * n + column] * rhs[column];
    rhs[row] = sum / matrix[row * n + row];
  }
  return -1;
}
