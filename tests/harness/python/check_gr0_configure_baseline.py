#!/usr/bin/env python3
"""Stable, Dev, and mixed-source CMake configure regression."""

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


def configure_args(mode: str,
                   build_name: str | None = None,
                   sem_mode: str | None = None,
                   lower_mode: str | None = None) -> list[str]:
    build_dir = TMP_ROOT / (build_name or mode.lower())
    sem_mode = sem_mode or mode
    lower_mode = lower_mode or mode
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
                f"-DBUCLE_LANG_{upper}_SEM_SOURCE={sem_mode}",
                f"-DBUCLE_LANG_{upper}_LOWER_SOURCE={lower_mode}",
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


def check_dev(build_dev: bool) -> bool:
    print("\n--- Dev manual configure ---", flush=True)
    rc, output = run(configure_args("Dev"))
    if rc != 0:
        print(output.rstrip())
        print("[FAIL] Dev configure failed")
        return False
    print("[OK]   Dev configure passed")

    if not build_dev:
        return True

    print("\n--- Dev manual build ---", flush=True)
    rc, output = run(
        [
            "cmake",
            "--build",
            str(TMP_ROOT / "dev"),
            "--target",
            "bucle",
            "pascalli",
            "bubas",
            "buchar",
        ]
    )
    if rc != 0:
        print(output.rstrip())
        print("[FAIL] Dev build failed")
        return False
    print("[OK]   Dev build passed")
    return True


def check_mixed(sem_mode: str, lower_mode: str) -> bool:
    build_name = f"mixed-sem-{sem_mode.lower()}-lower-{lower_mode.lower()}"
    print(f"\n--- Mixed configure: SEM {sem_mode}, LOWER {lower_mode} ---", flush=True)
    rc, output = run(
        configure_args(
            "Stable",
            build_name=build_name,
            sem_mode=sem_mode,
            lower_mode=lower_mode,
        )
    )
    if rc != 0:
        print(output.rstrip())
        print("[FAIL] Mixed configure failed")
        return False

    ninja = (TMP_ROOT / build_name / "build.ninja").read_text(
        encoding="utf-8",
        errors="replace",
    ).replace("\\", "/")
    sem_root = "out/generated/languages" if sem_mode == "Dev" else "languages"
    lower_root = "out/generated/languages" if lower_mode == "Dev" else "languages"
    expected = [
        f"{sem_root}/pascalli/sem/src/package.cpp",
        f"{sem_root}/bubas/sem/src/semantic_registry.generated.cpp",
        f"{sem_root}/buchar/sem/src/package.cpp",
        f"{lower_root}/pascalli/lowering/src/lowering_engine.cpp",
        f"{lower_root}/bubas/lowering/src/lowering_engine.cpp",
        f"{lower_root}/buchar/lowering/src/lowering_engine.cpp",
    ]
    missing = [path for path in expected if path not in ninja]
    if missing:
        print("[FAIL] Mixed configure selected unexpected generated roots:")
        for path in missing:
            print(f"  missing: {path}")
        return False
    print("[OK]   Mixed semantic and lowering roots are independent")
    return True


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--build-stable",
        action="store_true",
        help="build bucle and all three cut CLIs after Stable configure",
    )
    parser.add_argument(
        "--build-dev",
        action="store_true",
        help="build bucle and all three cut CLIs after Dev configure",
    )
    args = parser.parse_args()

    if not require_toolchain():
        return 2

    ok = check_stable(args.build_stable)
    ok = check_dev(args.build_dev) and ok
    ok = check_mixed("Dev", "Stable") and ok
    ok = check_mixed("Stable", "Dev") and ok
    print()
    if ok:
        print("OK (Stable, Dev, and mixed-source configure baselines passed)")
        return 0
    print("FAIL")
    return 1


if __name__ == "__main__":
    sys.exit(main())
