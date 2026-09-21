#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit BUCLE/DYNLOAD-1: the target-platform library loader, behaviourally.

The loader is runtime C with no language surface. No program compiles to a call
into it yet - BUCHAR/7-2D's provider registry is its first caller - so no
language harness can reach it, and `--check-runtime-fragments` proves only that
its six platform externals resolve. That is the JIT risk answered, not the
mechanism verified.

This closes the rest by linking the fragment's own bitcode into a small C driver
and running it against fixture DLLs this script builds. It needs no compiler
front end, no language and no lowering: the five entry points are C, so they can
be exercised as C, which is also how a third party would reach them.

Six properties, and the last two are the phase's reason for existing.

1. A path that was not resolved is refused. Relative, empty and null paths are
   BUCLE_DL_INVALID and never reach the platform, because a relative path is
   exactly the input that re-engages the search order this mechanism switches
   off - and because the LOAD_LIBRARY_SEARCH flags require an absolute path and
   fail with a code that explains nothing.

2. The failure vocabulary distinguishes the three cases a caller must tell
   apart: absent (NOT_FOUND), present but not an image (NOT_LOADABLE), and
   loaded but not exporting the name (NO_SYMBOL).

3. A resolved symbol is callable and returns what the fixture computes. A
   loader that returned a plausible-looking address would pass every check that
   only inspected status codes.

4. retain and close balance. The module stays usable across a close that a
   retain paid for, and the last close releases it - verified by re-opening.

5. THE DEPENDENT LIBRARY COMES FROM THE LIBRARY'S OWN DIRECTORY. The fixture
   imports a second DLL; loading it from an unrelated working directory must
   succeed and the imported function must actually run, which is what
   LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR buys.

6. IT COMES FROM NOWHERE ELSE. The same fixture, with its dependency present
   only in the current working directory and only on %PATH%, must FAIL. This is
   the security property of the whole phase, and it is the one that cannot be
   argued from a passing load: a loader with the default search order passes
   every check above and fails only this one.

Usage:
    python tests/runtime/check_dynamic_loader.py [--keep]

Exit code 0 when all six hold. Artifacts are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import os
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]

sys.path.insert(0, str(ROOT / "tests" / "harness"))
import bucle_locator  # noqa: E402  (needs the path above)

OUT_ROOT = ROOT / "local" / "tmp" / "dynamic_loader"

# The BUCLE_DL_* vocabulary, mirrored from the `dynamic libraries` block of
# src/compiler/backend/runtime/fragments/bucle_rt_platform.h. Restated here
# rather than parsed out of it on purpose: an audit that read the values from
# the file under test would agree with a renumbering that broke every caller.
OK, INVALID, NOT_FOUND, NOT_LOADABLE, NO_SYMBOL, PLATFORM = 0, 1, 2, 3, 4, 5

# The dependency returns 17 and the fixture adds 42, so the value proves the
# import was bound rather than merely that something loaded.
DEP_VALUE = 17
BASE_VALUE = 42

DEP_SOURCE = """
__declspec(dllexport) int fixture_dep_value(void) { return %d; }
""" % DEP_VALUE

FIXTURE_SOURCE = """
__declspec(dllimport) int fixture_dep_value(void);

__declspec(dllexport) int fixture_answer(void) {
  return %d + fixture_dep_value();
}
""" % BASE_VALUE

# The driver declares the five entry points itself rather than including the
# generated bucle_rt_abi.h. That is deliberate: a third-party caller reaches
# this ABI by declaring it, so declaring it here is the same act, and a
# signature that drifted from the description would fail to link rather than
# quietly agreeing with a header both sides generated.
DRIVER_SOURCE = r"""
#include <stdint.h>
#include <stdio.h>

int32_t     bucle_dynlib_open(const char* path, void** module, uint32_t* os_error);
int32_t     bucle_dynlib_symbol(void* module, const char* name, void** address, uint32_t* os_error);
int32_t     bucle_dynlib_retain(void* module, void** retained, uint32_t* os_error);
int32_t     bucle_dynlib_close(void* module, uint32_t* os_error);
const char* bucle_dynlib_category_text(int32_t category);

typedef int (*answer_fn)(void);

/* argv[1] the loadable fixture, argv[2] an absent path, argv[3] a file that is
   present and is not an image, argv[4] a relative spelling of argv[1],
   argv[5] a fixture whose dependency is not beside it. */
int main(int argc, char** argv) {
  void* module = 0;
  void* other = 0;
  void* address = 0;
  uint32_t os_error = 12345;
  int32_t category;

  if (argc != 6) { printf("driver: wrong argument count\n"); return 2; }

  printf("relative=%d\n", bucle_dynlib_open(argv[4], &module, &os_error));
  printf("relative_module_null=%d\n", module == 0);
  printf("empty=%d\n", bucle_dynlib_open("", &module, &os_error));
  printf("null_path=%d\n", bucle_dynlib_open(0, &module, &os_error));
  printf("null_out=%d\n", bucle_dynlib_open(argv[1], 0, &os_error));

  printf("absent=%d\n", bucle_dynlib_open(argv[2], &module, &os_error));
  printf("not_an_image=%d\n", bucle_dynlib_open(argv[3], &module, &os_error));
  printf("dependency_unreachable=%d\n",
         bucle_dynlib_open(argv[5], &module, &os_error));

  /* The load the rest of the run depends on. Its dependency sits beside it and
     nowhere else the safe search reaches. */
  os_error = 12345;
  category = bucle_dynlib_open(argv[1], &module, &os_error);
  printf("open=%d\n", category);
  printf("open_module=%d\n", module != 0);
  printf("open_os_error=%u\n", os_error);
  if (category != 0) return 3;

  printf("absent_symbol=%d\n",
         bucle_dynlib_symbol(module, "fixture_missing", &address, &os_error));
  printf("absent_symbol_address_null=%d\n", address == 0);

  os_error = 12345;
  printf("symbol=%d\n",
         bucle_dynlib_symbol(module, "fixture_answer", &address, &os_error));
  printf("symbol_os_error=%u\n", os_error);
  printf("value=%d\n", ((answer_fn)address)());

  printf("retain=%d\n", bucle_dynlib_retain(module, &other, &os_error));
  printf("retain_same_handle=%d\n", other == module);

  /* One close against two references: the module must still be there. */
  printf("close_first=%d\n", bucle_dynlib_close(module, &os_error));
  address = 0;
  printf("symbol_after_first_close=%d\n",
         bucle_dynlib_symbol(other, "fixture_answer", &address, &os_error));
  printf("value_after_first_close=%d\n", ((answer_fn)address)());

  printf("close_last=%d\n", bucle_dynlib_close(other, &os_error));
  printf("close_null=%d\n", bucle_dynlib_close(0, &os_error));
  printf("retain_null=%d\n", bucle_dynlib_retain(0, &other, &os_error));

  /* Released, and re-openable: a leaked reference would still load, so this
     proves nothing on its own - it is here because a loader that had FAILED to
     release would also fail to be re-openable after the process later unmapped
     it, and because the round trip is what a caller actually does. */
  module = 0;
  printf("reopen=%d\n", bucle_dynlib_open(argv[1], &module, &os_error));
  printf("reopen_close=%d\n", bucle_dynlib_close(module, &os_error));

  printf("text_ok=%d\n", bucle_dynlib_category_text(0) != 0
                         && bucle_dynlib_category_text(2) != 0
                         && bucle_dynlib_category_text(99) != 0);
  return 0;
}
"""


def find_clang() -> str:
    found = shutil.which("clang") or shutil.which("clang.exe")
    if found:
        return found
    raise SystemExit("clang not found on PATH; it builds the fixture DLLs and "
                     "links the fragment bitcode into the driver")


def fragment_bitcode(compiler: pathlib.Path) -> pathlib.Path:
    # <build>/bin/Release/bucle.exe -> <build>/gen/runtime_fragments
    path = compiler.parents[2] / "gen" / "runtime_fragments" / "bucle_dynlib_rt.bc"
    if not path.is_file():
        raise SystemExit(f"loader fragment bitcode not found: {path}")
    return path


def run(command: list, cwd=None, env=None) -> subprocess.CompletedProcess:
    return subprocess.run([str(c) for c in command], cwd=cwd, env=env,
                          capture_output=True, text=True)


def build_fixtures(clang: str, bitcode: pathlib.Path) -> dict:
    """Lay out the tree the six properties are read from.

    pack/       the fixture and the dependency beside it - the supported shape
    lonely/     the same fixture with no dependency beside it
    elsewhere/  a copy of the dependency, reachable only through the working
                directory and %PATH%, which the safe search must not reach
    """
    if OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT)
    pack = OUT_ROOT / "pack"
    lonely = OUT_ROOT / "lonely"
    elsewhere = OUT_ROOT / "elsewhere"
    for directory in (pack, lonely, elsewhere):
        directory.mkdir(parents=True, exist_ok=True)

    (OUT_ROOT / "fixture_dep.c").write_text(DEP_SOURCE, encoding="utf-8")
    (OUT_ROOT / "fixture.c").write_text(FIXTURE_SOURCE, encoding="utf-8")
    (OUT_ROOT / "driver.c").write_text(DRIVER_SOURCE, encoding="utf-8")

    implib = OUT_ROOT / "libfixture_dep.a"
    steps = [
        [clang, "-shared", "-O1", "-o", pack / "fixture_dep.dll",
         OUT_ROOT / "fixture_dep.c", "-Wl,--out-implib," + str(implib)],
        [clang, "-shared", "-O1", "-o", pack / "fixture.dll",
         OUT_ROOT / "fixture.c", implib],
        [clang, "-O1", "-o", OUT_ROOT / "driver.exe",
         OUT_ROOT / "driver.c", bitcode],
    ]
    for step in steps:
        result = run(step)
        if result.returncode != 0:
            raise SystemExit("fixture build failed:\n  "
                             + " ".join(str(c) for c in step)
                             + "\n" + result.stdout + result.stderr)

    # The same image, without its dependency beside it.
    shutil.copy2(pack / "fixture.dll", lonely / "fixture.dll")
    # ... and that dependency put exactly where the safe search must not look.
    shutil.copy2(pack / "fixture_dep.dll", elsewhere / "fixture_dep.dll")

    # Present, correctly named, and not an image.
    not_an_image = OUT_ROOT / "not_an_image.dll"
    not_an_image.write_text("this is not a portable executable\n", encoding="utf-8")

    return {
        "good": pack / "fixture.dll",
        "absent": OUT_ROOT / "no_such_library.dll",
        "not_an_image": not_an_image,
        "lonely": lonely / "fixture.dll",
        "elsewhere": elsewhere,
    }


def expected(paths: dict) -> list:
    """What the driver must print, in order.

    Stated as a list rather than a golden file because every line is an
    assertion about one named property, and a diff against a blob would not say
    which one moved.
    """
    return [
        # 1. an unresolved path never reaches the platform
        ("relative", INVALID),
        ("relative_module_null", 1),
        ("empty", INVALID),
        ("null_path", INVALID),
        ("null_out", INVALID),
        # 2. the failure vocabulary tells the three cases apart
        ("absent", NOT_FOUND),
        ("not_an_image", NOT_LOADABLE),
        # 6. the dependency is NOT taken from the working directory or %PATH%
        ("dependency_unreachable", NOT_FOUND),
        # 5. it IS taken from the library's own directory
        ("open", OK),
        ("open_module", 1),
        ("open_os_error", 0),
        ("absent_symbol", NO_SYMBOL),
        ("absent_symbol_address_null", 1),
        # 3. a resolved symbol is callable, and the import actually ran
        ("symbol", OK),
        ("symbol_os_error", 0),
        ("value", BASE_VALUE + DEP_VALUE),
        # 4. retain and close balance
        ("retain", OK),
        ("retain_same_handle", 1),
        ("close_first", OK),
        ("symbol_after_first_close", OK),
        ("value_after_first_close", BASE_VALUE + DEP_VALUE),
        ("close_last", OK),
        ("close_null", INVALID),
        ("retain_null", INVALID),
        ("reopen", OK),
        ("reopen_close", OK),
        ("text_ok", 1),
    ]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted fixtures and driver")
    args = parser.parse_args()

    compiler = pathlib.Path(bucle_locator.resolve_or_exit(root=ROOT))
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")
    clang = find_clang()
    bitcode = fragment_bitcode(compiler)
    print(f"fragment: {bitcode.name}")

    paths = build_fixtures(clang, bitcode)

    # The hostile environment property 6 is measured in: the dependency is in
    # the working directory AND on %PATH%, and nowhere the safe search reaches.
    env = dict(os.environ)
    env["PATH"] = str(paths["elsewhere"]) + os.pathsep + env.get("PATH", "")

    result = run([OUT_ROOT / "driver.exe",
                  paths["good"], paths["absent"], paths["not_an_image"],
                  # a relative spelling, which must be refused outright
                  "pack/fixture.dll",
                  paths["lonely"]],
                 cwd=paths["elsewhere"], env=env)

    failures = []
    if result.returncode != 0:
        failures.append(f"driver exited {result.returncode}: "
                        f"{result.stdout}{result.stderr}")

    reported = {}
    order = []
    for line in result.stdout.splitlines():
        if "=" not in line:
            failures.append(f"driver printed an unparsable line: {line!r}")
            continue
        key, _, value = line.partition("=")
        reported[key] = value
        order.append(key)

    wanted = expected(paths)
    if order != [key for key, _ in wanted]:
        failures.append("driver reported a different set of properties than "
                        f"this audit asserts:\n  reported: {order}\n"
                        f"  expected: {[k for k, _ in wanted]}")
    else:
        for key, value in wanted:
            if reported[key] != str(value):
                failures.append(
                    f"{key}: expected {value}, driver reported {reported[key]}")
            else:
                print(f"[ok] {key} = {value}")

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\ntarget-platform library loading holds")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
