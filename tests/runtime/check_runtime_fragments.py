#!/usr/bin/env python3
"""Audit the BUCLE/RUNTIME-2 fragment mechanism.

Two checks, both about the boundary between a runtime fragment and its host.

1. Every fragment's undefined externals resolve under the JIT.

   This is the sharp risk in the slice. Before RUNTIME-2 the JIT defined three
   symbols by hand (printf, scanf, snprintf) and installed no process-symbol
   generator, which held only because the IRBuilder materializers reached almost
   nothing else; a C fragment reaches malloc, free, memset, memcpy and pow. An
   external a program never calls is never materialized by ORC, so running
   programs proves nothing about it - the enumeration has to be explicit.

   The enumeration and the lookup both happen inside the compiler, via
   `bucle run --check-runtime-fragments`, because they have to: the fragment
   registry is populated by the language composition adapters, and on Windows
   `printf` is not an exported symbol of anything (the UCRT declares it as an
   inline over __stdio_common_vfprintf), so no out-of-process approximation of
   JIT symbol resolution gives the right answer.

2. The program runtime object asks the host for nothing unexpected.

   `program_runtime.obj` carries the whole of a program's runtime, fragments
   included, so its undefined symbols are exactly what the runtime requires of
   the C runtime and of the program's own modules. A fragment that quietly
   widens the CRT surface shows up here as a new name rather than being
   discovered by BUCLE/TOOLCHAIN. The allowlist below is that surface, stated.

Usage:
    python tests/runtime/check_runtime_fragments.py [--keep]

Exit code 0 when both checks pass. Objects are emitted under local/tmp/ per
repository artifact policy.
"""

import argparse
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT_ROOT = ROOT / "local" / "tmp" / "runtime_fragments"
RUNTIME_OBJ = "program_runtime.obj"

# One program per language whose runtime module actually contains fragment code:
# BUCHAR reaches the linear-algebra kernels, BUBAS reaches each of its two
# RUNTIME-3B fragments - t10 the scalar surface alone, t09 the string cluster
# with it - and PASCALLI reaches all three of its RUNTIME-3A fragments. The
# PASCALLI entries
# are chosen for the CRT names they pull rather than for coverage: a string
# program reaches strstr through Pos, a scalar program reaches round, and a
# cross-unit program is the one that proves the cluster survives the unit
# boundary. What the whole cluster *contains* is irrelevant here - the runtime
# module is optimized, so only what a program calls reaches this audit.
PROGRAMS = [
    ("buchar", "tests/buchar/cases/compile/t642_linalg_matmul/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t641_linalg_spmv/main.bu"),
    # RUNTIME-5's three fragments, chosen for the CRT names they pull:
    # t24 reaches strtoll and atof through int()/float() and snprintf through
    # str(), t15 reaches scanf through input(), t764 is the complex closure, and
    # t308 is the only path that reaches the string hash.
    ("buchar", "tests/buchar/cases/compile/t24_cast_builtins/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t15_input_noprompt/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t764_complex_mul_div/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t308_set_string_key/main.bu"),
    # RUNTIME-6's two fragments. t253 exercises the list's shift-and-compare
    # surface, which is where memmove and memcmp enter; t622 finalises a COO
    # assembly into CSR, which is the sparse fragment's only path through
    # calloc and through the coordinate reporter in buchar_rt.c.
    ("buchar", "tests/buchar/cases/compile/t253_list_insert_remove/main.bu"),
    ("buchar", "tests/buchar/cases/compile/t622_sparsematrix_finalize/main.bu"),
    ("bubas", "tests/bubas/cases/compile/t10_expressions/main.bas"),
    ("bubas", "tests/bubas/cases/compile/t09_string_ops/main.bas"),
    ("pascalli", "tests/pascalli/cases/compile/uses_shared_string/main.pas"),
    ("pascalli", "tests/pascalli/cases/compile/string_functions/main.pas"),
    ("pascalli", "tests/pascalli/cases/compile/std_functions/main.pas"),
]

# What a program's runtime module is allowed to require of the C runtime.
# Everything here is either declared by bucle_rt_platform.h, emitted by an
# IRBuilder materializer, or synthesized by the backend from an LLVM memory
# intrinsic. A name arriving here that is not on this list is a widened CRT
# surface and has to be a deliberate, reviewed addition.
ALLOWED_CRT = {
    # bucle_rt_platform.h, the fragments' only door to the CRT
    "malloc", "calloc", "free", "memset", "memcpy", "memmove", "memcmp",
    "realloc",
    "strstr", "strcmp", "strlen", "pow", "round", "atof", "rand", "srand",
    "printf", "snprintf", "scanf", "exit",
    # emitted by the IRBuilder materializers or by the lowering's own libm
    # builtin table. `strtod` left with RUNTIME-5: its only emitter was
    # buchar_cast_to_f64, which reaches the platform door's `atof` now - the
    # same call with the end pointer discarded. `calloc` moved up with
    # RUNTIME-6, which gave it a door of its own: the collection runtimes
    # allocate a zero-filled bucket table or flat store, and an alloc-then-zero
    # pair would leave the CRT to touch pages it never has to.
    "abort",
    "sprintf", "fgets", "fflush", "puts", "putchar",
    "atoi", "strncmp", "strtoll",
    "sqrt", "fmod", "llabs",
    # UCRT stdio plumbing reachable from the above
    "__acrt_iob_func", "__stdio_common_vfprintf", "__stdio_common_vfscanf",
    # Not a call: the MSVC marker every object touching floating point carries,
    # which the linker uses to pull in the FP support it needs.
    "_fltused",
}


def find_compiler() -> pathlib.Path:
    for candidate in (
        ROOT / "out/build/clang-release-dev-win/bin/Release/bucle.exe",
        ROOT / "out/build/clang-release-win/bin/Release/bucle.exe",
    ):
        if candidate.exists():
            return candidate
    raise SystemExit("bucle executable not found; build a release preset first")


def find_llvm_nm() -> str:
    found = shutil.which("llvm-nm") or shutil.which("llvm-nm.exe")
    if found:
        return found
    raise SystemExit("llvm-nm not found on PATH; it reads the object symbol tables")


def check_jit_resolution(compiler: pathlib.Path) -> list:
    result = subprocess.run([str(compiler), "run", "--check-runtime-fragments"],
                            capture_output=True, text=True)
    sys.stdout.write(result.stdout)
    if result.returncode != 0:
        sys.stderr.write(result.stderr)
        return ["fragment externals do not all resolve under the JIT"]
    if "fragment externals resolve under JIT" not in result.stdout:
        return ["--check-runtime-fragments reported nothing; "
                "is any fragment registered?"]
    return []


_NM_LINE = re.compile(r"^\s*(?:[0-9a-fA-F]+)?\s*([A-Za-z?])\s+(\S+)\s*$")


def undefined_symbols(nm: str, obj: pathlib.Path) -> set:
    result = subprocess.run([nm, "--undefined-only", str(obj)],
                            capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"llvm-nm failed on {obj}: {result.stderr.strip()}")
    names = set()
    for line in result.stdout.splitlines():
        match = _NM_LINE.match(line)
        if match:
            names.add(match.group(2))
    return names


def build(compiler: pathlib.Path, language: str, source: pathlib.Path,
          out_dir: pathlib.Path) -> None:
    if out_dir.exists():
        shutil.rmtree(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    result = subprocess.run(
        [str(compiler), "compile", "--language", language, "--mode", "hardcoded",
         "--emit", "exe", "--output-dir", str(out_dir), str(source)],
        capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(
            f"failed to build {source}:\n{result.stdout}{result.stderr}")


def check_runtime_surface(nm: str, language: str, source: pathlib.Path,
                          out_dir: pathlib.Path) -> list:
    label = f"{language}/{source.parent.name}"
    runtime_obj = out_dir / RUNTIME_OBJ
    if not runtime_obj.exists():
        return [f"{label}: no {RUNTIME_OBJ} was emitted"]

    # A runtime symbol left undefined here is answered by another of the
    # program's own objects, which is ordinary; only CRT-shaped names matter,
    # and those are the ones no owner prefix claims.
    owned = ("bucle_", "buchar_", "pascal_", "bubas_", "write_", "read_", "k")
    unexpected = sorted(
        name for name in undefined_symbols(nm, runtime_obj)
        if not name.startswith(owned) and name not in ALLOWED_CRT)
    if unexpected:
        return [f"{label}: {RUNTIME_OBJ} requires CRT symbols outside the "
                f"stated surface: {', '.join(unexpected)}"]
    print(f"[ok] {label} runtime CRT surface")
    return []


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--keep", action="store_true",
                        help="keep the emitted objects for inspection")
    args = parser.parse_args()

    compiler = find_compiler()
    nm = find_llvm_nm()
    print(f"compiler: {compiler.relative_to(ROOT).as_posix()}")

    failures = check_jit_resolution(compiler)

    for language, relative in PROGRAMS:
        source = ROOT / relative
        out_dir = OUT_ROOT / language / source.parent.name
        build(compiler, language, source, out_dir)
        failures += check_runtime_surface(nm, language, source, out_dir)

    if not args.keep and OUT_ROOT.exists():
        shutil.rmtree(OUT_ROOT, ignore_errors=True)

    if failures:
        print()
        for failure in failures:
            print("FAIL: " + failure)
        return 1
    print("\nruntime fragment mechanism holds")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
