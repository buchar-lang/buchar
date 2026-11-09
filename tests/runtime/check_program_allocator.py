#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCLE/RUNTIME-16: the program allocator refuses a foreign block.

The program allocator in bucle_pool_rt.c puts a sixteen-byte header before
every block it hands out, and `free` and `realloc` read the page address from
it. A block the C runtime allocated has no such header, so before this phase
handing one to the allocator read the C heap's own bookkeeping as a page and
wrote through it. The allocator now stamps a magic word into every header and
tests it before trusting the page word.

No program the compiler builds can produce a foreign block: every module is
bound to the allocator, and the bind refuses a module it leaves holding a C
allocator name. So no language harness can reach the refusal, and this audit
reaches it below the compiler, by linking the fragment's own bitcode into a
small C driver that calls the four entry points as C.

Three properties.

1. EVERY BLOCK THE ALLOCATOR HANDS OUT IS ACCEPTED BACK. Small and large, from
   `malloc`, `calloc` and `realloc`, grown in place, moved across the class
   limit and within the C runtime, and reused from a free list and from a
   reset page. A stamp written on one path and not another would end a correct
   program in the diagnostic, which is the cost of getting this wrong.

2. A FOREIGN BLOCK ENDS THE PROGRAM IN THE DIAGNOSTIC. A C runtime block, small
   and large, given to `free`, to `realloc`, and to `realloc` with a zero size,
   and a pointer into a zeroed static buffer, whose header reads as the null
   page a large block carries. Each runs in its own process, which must print
   the diagnostic naming the entry point it called, exit 1, and print nothing
   the driver writes after the call.

3. The report is the allocator's: its text is asserted whole, so a crash that
   happened to exit 1 does not pass.

Usage:
    python tests/runtime/check_program_allocator.py --build <dev|stable> [--keep]

Exit code 0 when all three hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "program_allocator"

# The allocator's report, restated rather than read from the source, so an
# audit cannot agree with a change to the text it guards.
REPORT = "runtime error: '{entry}' of a block the program allocator did not allocate"

# What the driver prints after a foreign call; reaching it means the program
# went on with a corrupted heap.
SURVIVED = "survived"

DRIVER_SOURCE = r"""
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void* bucle_pool_malloc(uint64_t size);
void* bucle_pool_calloc(uint64_t count, uint64_t size);
void* bucle_pool_realloc(void* block, uint64_t size);
void  bucle_pool_free(void* block);

/* Zeroed, so the sixteen bytes before `zeroed + 16` read as a null page: a
   large block's header but for its stamp. */
static _Alignas(16) unsigned char zeroed[64];

static int fill_and_check(unsigned char* p, size_t n, unsigned char seed) {
  for (size_t i = 0; i < n; ++i) p[i] = (unsigned char)(seed + i);
  for (size_t i = 0; i < n; ++i)
    if (p[i] != (unsigned char)(seed + i)) return 0;
  return 1;
}

static int accepted(void) {
  int ok = 1;
  /* Every class, the first size above the largest, and a large block. */
  for (uint64_t size = 0; size <= 300; size += 7) {
    unsigned char* p = (unsigned char*)bucle_pool_malloc(size);
    if (!p) return 0;
    ok &= fill_and_check(p, (size_t)size, (unsigned char)size);
    bucle_pool_free(p);
  }
  unsigned char* big = (unsigned char*)bucle_pool_malloc(1u << 20);
  ok &= big != 0 && fill_and_check(big, 1u << 20, 3);
  bucle_pool_free(big);

  /* calloc: small, large, and zeroed both ways. */
  unsigned char* zs = (unsigned char*)bucle_pool_calloc(10, 12);
  unsigned char* zl = (unsigned char*)bucle_pool_calloc(1000, 100);
  ok &= zs != 0 && zl != 0;
  for (int i = 0; i < 120; ++i) ok &= zs[i] == 0;
  for (int i = 0; i < 100000; ++i) ok &= zl[i] == 0;
  bucle_pool_free(zs);
  bucle_pool_free(zl);

  /* realloc: null, in place, across the class limit, within the C runtime,
     back down, and to zero. */
  unsigned char* r = (unsigned char*)bucle_pool_realloc(0, 5);
  ok &= r != 0 && fill_and_check(r, 5, 9);
  unsigned char* same = (unsigned char*)bucle_pool_realloc(r, 16);
  ok &= same == r;
  r = (unsigned char*)bucle_pool_realloc(same, 200);
  ok &= r != 0 && fill_and_check(r, 200, 11);
  r = (unsigned char*)bucle_pool_realloc(r, 4000);
  ok &= r != 0;
  for (int i = 0; i < 200; ++i) ok &= r[i] == (unsigned char)(11 + i);
  r = (unsigned char*)bucle_pool_realloc(r, 400000);
  ok &= r != 0;
  for (int i = 0; i < 200; ++i) ok &= r[i] == (unsigned char)(11 + i);
  r = (unsigned char*)bucle_pool_realloc(r, 40);
  ok &= r != 0;
  ok &= bucle_pool_realloc(r, 0) == 0;

  /* A free list and a reset page: the same class, freed and taken again, many
     pages' worth, in two orders. */
  enum { N = 20000 };
  static void* blocks[N];
  for (int round = 0; round < 3; ++round) {
    for (int i = 0; i < N; ++i) {
      blocks[i] = bucle_pool_malloc(48);
      if (!blocks[i]) return 0;
    }
    for (int i = 0; i < N; i += 2) bucle_pool_free(blocks[i]);
    for (int i = 0; i < N; i += 2) blocks[i] = bucle_pool_malloc(40);
    for (int i = N - 1; i >= 0; --i) bucle_pool_free(blocks[i]);
  }
  return ok;
}

int main(int argc, char** argv) {
  const char* mode = argc > 1 ? argv[1] : "";
  if (strcmp(mode, "accepted") == 0) {
    printf("accepted=%d\n", accepted());
    fflush(stdout);
    return 0;
  }

  void* foreign = 0;
  if (strcmp(mode, "crt_small_free") == 0
      || strcmp(mode, "crt_small_realloc") == 0
      || strcmp(mode, "crt_small_realloc_zero") == 0)
    foreign = malloc(32);
  else if (strcmp(mode, "crt_large_free") == 0
           || strcmp(mode, "crt_large_realloc") == 0)
    foreign = malloc(1u << 20);
  else if (strcmp(mode, "static_free") == 0
           || strcmp(mode, "static_realloc") == 0)
    foreign = zeroed + 16;
  if (!foreign) {
    printf("unknown mode %s\n", mode);
    return 2;
  }

  if (strstr(mode, "_realloc_zero"))
    bucle_pool_realloc(foreign, 0);
  else if (strstr(mode, "_realloc"))
    bucle_pool_realloc(foreign, 64);
  else
    bucle_pool_free(foreign);
  printf("survived\n");
  fflush(stdout);
  return 0;
}
"""

# (mode, entry point the report must name)
FOREIGN = [
    ("crt_small_free", "free"),
    ("crt_small_realloc", "realloc"),
    ("crt_small_realloc_zero", "realloc"),
    ("crt_large_free", "free"),
    ("crt_large_realloc", "realloc"),
    ("static_free", "free"),
    ("static_realloc", "realloc"),
]


def find_clang() -> str:
    found = shutil.which("clang") or shutil.which("clang.exe")
    if found:
        return found
    raise SystemExit("clang not found on PATH; it links the fragment bitcode "
                     "into the driver")


def fragment_bitcode(compiler: pathlib.Path) -> pathlib.Path:
    # <build>/bin/Release/bucle.exe -> <build>/gen/runtime_fragments
    path = compiler.parents[2] / "gen" / "runtime_fragments" / "bucle_pool_rt.bc"
    if not path.is_file():
        raise SystemExit(f"allocator fragment bitcode not found: {path}")
    return path


def build_driver(clang: str, bitcode: pathlib.Path) -> pathlib.Path:
    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    OUT_ROOT.mkdir(parents=True, exist_ok=True)
    source = OUT_ROOT / "driver.c"
    source.write_text(DRIVER_SOURCE, encoding="utf-8")
    driver = OUT_ROOT / "driver.exe"
    step = [clang, "-O1", "-o", str(driver), str(source), str(bitcode)]
    result = subprocess.run(step, capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit("driver build failed:\n  " + " ".join(step) + "\n"
                         + result.stdout + result.stderr)
    return driver


def run(driver: pathlib.Path, mode: str) -> subprocess.CompletedProcess:
    return subprocess.run([str(driver), mode], capture_output=True, text=True)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--build", choices=("dev", "stable"),
                        help="the build tree whose fragment bitcode is audited")
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted driver")
    args = parser.parse_args()

    compiler = pathlib.Path(
        bucle_locator.resolve_or_exit(root=ROOT, build=args.build))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    clang = find_clang()
    bitcode = fragment_bitcode(compiler)
    print(f"fragment: {bitcode.name}")
    driver = build_driver(clang, bitcode)

    failures = []

    # 1. every block the allocator hands out is accepted back
    result = run(driver, "accepted")
    lines = result.stdout.splitlines()
    if result.returncode != 0 or lines != ["accepted=1"]:
        failures.append(f"accepted: exit {result.returncode}, printed "
                        f"{result.stdout!r}{result.stderr!r}")
    else:
        print("[ok] accepted: every block the allocator handed out")

    # 2 and 3. each foreign block ends its process in the allocator's report
    for mode, entry in FOREIGN:
        result = run(driver, mode)
        lines = result.stdout.splitlines()
        wanted = REPORT.format(entry=entry)
        problems = []
        if result.returncode != 1:
            problems.append(f"exit {result.returncode}, expected 1")
        if lines != [wanted]:
            problems.append(f"printed {result.stdout!r}, expected {wanted!r}")
        if SURVIVED in result.stdout:
            problems.append("the program went on after the call")
        if problems:
            failures.append(f"{mode}: " + "; ".join(problems))
        else:
            print(f"[ok] {mode}: refused in '{entry}'")

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nthe program allocator refuses a foreign block")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
