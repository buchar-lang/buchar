#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Audit the BUCHAR/7-2F oneMKL PARDISO adapter against a real Intel runtime.

WHY THIS IS SEPARATE FROM check_direct_providers.py. That checker audits the
REGISTRY - discovery policy, %PATH% and working-directory negatives, capability
negotiation, module lifetime - against repository-owned fixture DLLs, and it is
complete and meaningful on a machine with no vendor SDK at all. This lane audits
one ADAPTER against a proprietary runtime that most machines do not have. Those
are different questions with different preconditions, and folding the second
into the first would make a suite that currently answers for every machine start
skipping on most of them.

SKIPPING IS VISIBLE AND IS NOT FAILURE. An oracle behind a manual download stops
being run, so a missing SDK prints what is skipped and the exact command that
would enable it, and exits 0. A lane that failed would be disabled within a
week; one that passed silently would be worse.

What is audited:

  build       the adapter compiles clean against the named SDK with the private
              toolchain, and exports exactly one symbol -- the MinGW default is
              to auto-export every global, so "one export" is a property to
              check rather than assume.
  pack        stage_pack.py produces a complete pack, and the manifest's
              dependency list matches the files actually staged.
  conformance the 67-check driver runs the frozen ABI against the adapter.
  isolation   all of it with Intel absent from %PATH%, loaded from the pack.
  relocation  the same pack, moved, gives identical results.

Usage:
    python tests/providers/check_onemkl_provider.py --onemkl-root <dir>
    python tests/providers/check_onemkl_provider.py     # BUCHAR_ONEMKL_ROOT

Exit code 0 when every lane passes OR when the SDK is absent.
"""

import argparse
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / "local" / "tmp" / "onemkl_provider"

ADAPTER_SRC = ROOT / "providers" / "onemkl" / "buchar_direct_onemkl.c"
DRIVER_SRC = ROOT / "tests" / "providers" / "buchar_onemkl_conformance.c"
ABI_DIR = ROOT / "languages" / "buchar" / "providers"
STAGE = ROOT / "providers" / "onemkl" / "stage_pack.py"

ENV_ROOT = "BUCHAR_ONEMKL_ROOT"
TIMEOUT = 300

# The private toolchain, which is the only compiler permitted to produce an
# artifact that enters a build tree. Read from the preset so this lane cannot
# drift from what CMake uses.
PRESETS = ROOT / "CMakePresets.json"


def toolchain_clang():
    text = json.loads(PRESETS.read_text(encoding="utf-8"))
    for preset in text.get("configurePresets", []):
        compiler = preset.get("cacheVariables", {}).get("CMAKE_C_COMPILER")
        if compiler:
            # The preset names the SDK through CMake's $env{NAME} macro.
            return pathlib.Path(re.sub(
                r"\$p?env\{([^}]*)\}",
                lambda match: os.environ.get(match.group(1), ""), compiler))
    return None


def run(argv, env=None, cwd=None):
    return subprocess.run([str(a) for a in argv], capture_output=True,
                          text=True, timeout=TIMEOUT, env=env, cwd=cwd)


def clean_path_env():
    """An environment with Intel nowhere on %PATH%.

    This is the point of the isolation lane: a pack must work because it ships
    the runtime beside the adapter, never because a developer installation
    happened to be reachable.
    """
    env = dict(os.environ)
    system_root = env.get("SystemRoot", r"C:\Windows")
    env["PATH"] = os.pathsep.join(
        [str(pathlib.Path(system_root) / "System32"), system_root])
    env.pop(ENV_ROOT, None)
    env.pop("MKLROOT", None)
    env.pop("MKL_NUM_THREADS", None)   # F3: threading comes from the ABI
    return env


def skip(reason, how):
    print("SKIPPED: oneMKL PARDISO provider lane")
    print(f"  {reason}")
    print(f"  enable with: {how}")
    return 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--onemkl-root", type=pathlib.Path, default=None)
    ap.add_argument("--keep", action="store_true",
                    help="leave the staged pack in place for inspection")
    args = ap.parse_args()

    root = args.onemkl_root
    if root is None and os.environ.get(ENV_ROOT):
        root = pathlib.Path(os.environ[ENV_ROOT])
    if root is None:
        return skip(
            f"no oneMKL SDK named ({ENV_ROOT} unset and --onemkl-root absent)",
            "python tests/providers/check_onemkl_provider.py "
            "--onemkl-root <oneAPI>/mkl/<version>")
    root = root.resolve()
    if not (root / "include" / "mkl_pardiso.h").is_file():
        return skip(f"{root} has no include/mkl_pardiso.h",
                    "point --onemkl-root at the oneMKL VERSION directory")

    clang = toolchain_clang()
    if clang is None or not clang.is_file():
        return skip(f"the private toolchain compiler is not present ({clang})",
                    "set BUCLE_LLVM_MINGW_ROOT to the LLVM-MinGW SDK the "
                    "presets use")

    implib = root / "lib" / "mkl_rt.lib"
    if not implib.is_file():
        return skip(f"{implib} is missing",
                    "install oneMKL with its import libraries")

    if OUT.exists():
        shutil.rmtree(OUT)
    OUT.mkdir(parents=True)

    failures = []

    def lane(name, ok, detail=""):
        if ok:
            print(f"  ok    {name}")
        else:
            failures.append(name)
            print(f"  FAIL  {name}")
            if detail:
                for line in detail.strip().splitlines():
                    print(f"        {line}")

    print(f"oneMKL PARDISO adapter, against {root}")

    # -- build --------------------------------------------------------------
    adapter = OUT / "buchar_direct_onemkl_v1.dll"
    built = run([clang, "-std=c17", "-O2", "-shared", "-Wall", "-Wextra",
                 "-I", ABI_DIR, "-I", root / "include",
                 ADAPTER_SRC, implib, "-o", adapter])
    lane("adapter compiles clean", built.returncode == 0 and not built.stderr,
         built.stderr or built.stdout)
    if built.returncode != 0:
        print(f"\n{len(failures)} failure(s)")
        return 1

    # MinGW auto-exports every global symbol unless something is explicitly
    # exported, so this is a real check rather than a formality.
    objdump = clang.parent / "llvm-objdump.exe"
    exports = run([objdump, "-p", adapter])
    names = [line.split()[-1] for line in exports.stdout.splitlines()
             if line.strip().startswith(("1 ", "2 ", "3 "))
             and "0x" in line]
    lane("exports exactly buchar_direct_provider_v1_query",
         names == ["buchar_direct_provider_v1_query"],
         f"exported: {names}")

    imports = [line.split()[-1].lower() for line in exports.stdout.splitlines()
               if "DLL Name:" in line]
    third_party = [n for n in imports
                   if not n.startswith(("api-ms-win", "kernel32", "ucrtbase",
                                        "msvcrt"))]
    lane("imports exactly the declared Intel library",
         third_party == ["mkl_rt.3.dll"],
         f"third-party imports: {third_party}")

    # -- pack ---------------------------------------------------------------
    app = OUT / "app"
    staged = run([sys.executable, STAGE, "--onemkl-root", root,
                  "--adapter", adapter, "--out", app])
    lane("stage_pack.py stages a pack", staged.returncode == 0,
         staged.stderr or staged.stdout)
    if staged.returncode != 0:
        print(f"\n{len(failures)} failure(s)")
        return 1

    pack = app / "providers" / "onemkl"
    manifest = json.loads((pack / "provider.json").read_text(encoding="utf-8"))
    declared = {d["file"] for d in manifest["dependencies"]}
    present = {p.name for p in pack.iterdir()
               if p.suffix.lower() == ".dll" and p.name != adapter.name}
    # The manifest's dependency list is load-bearing: a pack missing a CPU
    # kernel crashes on the first factorization instead of diagnosing, so a
    # manifest that disagrees with the directory is a defect, not cosmetic.
    lane("manifest declares exactly the staged Intel files", declared == present,
         f"declared not present: {sorted(declared - present)}\n"
         f"present not declared: {sorted(present - declared)}")
    lane("manifest declares no QR capability",
         "qr" not in manifest["capabilities"],
         f"capabilities: {manifest['capabilities']}")
    lane("pack index lists the adapter",
         "onemkl/buchar_direct_onemkl_v1.dll" in
         (app / "providers" / "direct_v1.index").read_text(encoding="utf-8"))
    lane("licenses are staged", (pack / "licenses" / "NOTICE.txt").is_file())

    # -- conformance, with Intel nowhere on %PATH% --------------------------
    driver = OUT / "conformance.exe"
    dbuild = run([clang, "-std=c17", "-O2", "-Wall", "-Wextra",
                  "-I", ABI_DIR, DRIVER_SRC, "-o", driver])
    lane("conformance driver compiles clean",
         dbuild.returncode == 0 and not dbuild.stderr,
         dbuild.stderr or dbuild.stdout)
    if dbuild.returncode != 0:
        print(f"\n{len(failures)} failure(s)")
        return 1

    env = clean_path_env()
    packed_adapter = pack / adapter.name
    result = run([driver, packed_adapter], env=env)
    lane("conformance passes from the pack, with Intel off %PATH%",
         result.returncode == 0, result.stdout + result.stderr)
    if result.returncode == 0:
        tail = [l for l in result.stdout.splitlines() if "checks," in l]
        if tail:
            print(f"        {tail[-1].strip()}")

    # -- relocation ---------------------------------------------------------
    moved = OUT / "relocated"
    moved.mkdir()
    shutil.move(str(app / "providers"), str(moved / "providers"))
    relocated = run([driver, moved / "providers" / "onemkl" / adapter.name],
                    env=env)
    lane("the same pack relocates with identical results",
         relocated.returncode == 0 and
         relocated.stdout.splitlines()[-1] == result.stdout.splitlines()[-1],
         relocated.stdout + relocated.stderr)

    if not args.keep:
        shutil.rmtree(OUT, ignore_errors=True)

    if failures:
        print(f"\n{len(failures)} failure(s): {', '.join(failures)}")
        return 1
    print("\nevery lane passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
