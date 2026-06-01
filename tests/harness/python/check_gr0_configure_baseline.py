#!/usr/bin/env python3
"""GR-0 manual CMake baseline while CMakePresets.json remains unusable.

Stable configure must pass. Dev configure currently must fail because BUCHAR
and BUBAS generated lowering registries are emitted outside the path expected
by generated CMake fragments. Flip the Dev expectation when GR-4 fixes the
registry location.
"""

import argparse
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT


TMP_ROOT = ROOT / "local" / "tmp" / "gr0_configure_baseline"
CLANG_CL = pathlib.Path("E:/Code/llvm-install/release/bin/clang-cl.exe")
LLD_LINK = pathlib.Path("E:/Code/llvm-install/release/bin/lld-link.exe")
LLVM_RC = pathlib.Path("E:/Code/llvm-install/release/bin/llvm-rc.exe")
LLVM_DIR = pathlib.Path("E:/Code/llvm-install/release/lib/cmake/llvm")
LLD_DIR = pathlib.Path("E:/Code/llvm-install/release/lib/cmake/lld")
LANGUAGES = ("buchar", "pascalli", "bubas")


def run(args: list[str]) -> tuple[int, str]:
    completed = subprocess.run(
        args,
        cwd=ROOT,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    return completed.returncode, completed.stdout


def configure_args(mode: str) -> list[str]:
    build_dir = TMP_ROOT / mode.lower()
    args = [
        "cmake",
        "-S",
        str(ROOT),
        "-B",
        str(build_dir),
        "-G",
        "Ninja",
        f"-DCMAKE_C_COMPILER={CLANG_CL.as_posix()}",
        f"-DCMAKE_CXX_COMPILER={CLANG_CL.as_posix()}",
        f"-DCMAKE_LINKER={LLD_LINK.as_posix()}",
        f"-DCMAKE_RC_COMPILER={LLVM_RC.as_posix()}",
        "-DCMAKE_BUILD_TYPE=Release",
        "-DLLVM_USE_DIA_SDK=OFF",
        f"-DLLVM_DIR={LLVM_DIR.as_posix()}",
        f"-DLLD_DIR={LLD_DIR.as_posix()}",
        "-DBUCLE_ENABLED_LANGS=buchar;pascalli;bubas",
    ]
    for lang in LANGUAGES:
        upper = lang.upper()
        args.extend(
            [
                f"-DBUCLE_LANG_{upper}_SOURCE={mode}",
                f"-DBUCLE_LANG_{upper}_AST_SOURCE={mode}",
                f"-DBUCLE_LANG_{upper}_SEM_SOURCE={mode}",
                f"-DBUCLE_LANG_{upper}_LOWER_SOURCE={mode}",
            ]
        )
    return args


def require_toolchain() -> bool:
    missing = [
        path
        for path in (CLANG_CL, LLD_LINK, LLVM_RC, LLVM_DIR, LLD_DIR)
        if not path.exists()
    ]
    if not missing:
        return True
    print("Missing required release toolchain paths:")
    for path in missing:
        print(f"  {path}")
    return False


def check_stable(build_stable: bool) -> bool:
    print("--- Stable manual configure ---", flush=True)
    rc, output = run(configure_args("Stable"))
    if rc != 0:
        print(output.rstrip())
        print("[FAIL] Stable configure failed")
        return False
    print("[OK]   Stable configure passed")

    if not build_stable:
        return True

    print("\n--- Stable manual build ---", flush=True)
    rc, output = run(
        [
            "cmake",
            "--build",
            str(TMP_ROOT / "stable"),
            "--target",
            "bucle",
            "pascalli",
            "bubas",
            "buchar",
        ]
    )
    if rc != 0:
        print(output.rstrip())
        print("[FAIL] Stable build failed")
        return False
    print("[OK]   Stable build passed")
    return True


def check_dev_known_defect() -> bool:
    print("\n--- Dev manual configure baseline ---", flush=True)
    rc, output = run(configure_args("Dev"))
    expected_paths = (
        "languages/buchar/lowering/src/lowering_registry.generated.cpp",
        "languages/bubas/lowering/src/lowering_registry.generated.cpp",
    )
    reproduced = rc != 0 and all(path in output.replace("\\", "/") for path in expected_paths)
    if reproduced:
        print("[XFAIL] Dev configure failed at missing BUCHAR/BUBAS lowering registries")
        return True
    print(output.rstrip())
    print("[FAIL] Expected Dev registry-location defect was not reproduced")
    return False


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--build-stable",
        action="store_true",
        help="build bucle and all three cut CLIs after Stable configure",
    )
    args = parser.parse_args()

    if not require_toolchain():
        return 2

    ok = check_stable(args.build_stable)
    ok = check_dev_known_defect() and ok
    print()
    if ok:
        print("OK (GR-0 configure baseline captured; Dev XFAIL remains for GR-4)")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
