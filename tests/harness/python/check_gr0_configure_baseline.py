#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""Stable, Dev, and mixed-source CMake configure regression."""

import argparse
import json
import os
import pathlib
import re
import subprocess
import sys

HERE = pathlib.Path(__file__).resolve()
sys.path.insert(0, str(HERE.parent))

from harness_common import ROOT


TMP_ROOT = ROOT / "local" / "tmp" / "gr0_configure_baseline"
LANGUAGES = ("buchar", "pascalli", "bubas")

# This check configures by hand rather than through `cmake --preset`, because a
# preset fixes one binary directory and one source-selector set while the check
# needs several of each. It must still configure the same toolchain the presets
# do, so it reads that toolchain out of CMakePresets.json instead of restating
# it. A toolchain move - the clang-cl MSVC-ABI SDK to LLVM-MinGW - then reaches
# this regression by editing the presets alone.
PRESETS_FILE = ROOT / "CMakePresets.json"
TOOLCHAIN_PRESET = "llvm-mingw-release-dev"

# Cache entries that describe the toolchain and its target sysroot. The
# BUCLE_LANG_*_SOURCE selectors are excluded on purpose: choosing them per
# configure is what this check exists to exercise.
TOOLCHAIN_KEYS = (
    "CMAKE_MAKE_PROGRAM",
    "CMAKE_C_COMPILER",
    "CMAKE_CXX_COMPILER",
    "CMAKE_RC_COMPILER",
    "CMAKE_AR",
    "CMAKE_RANLIB",
    "Python3_EXECUTABLE",
    "LLVM_USE_DIA_SDK",
    "LLVM_DIR",
    "LLD_DIR",
    "BUCLE_TARGET_SYSROOT_SOURCE",
)
# The subset naming a file or directory, which require_toolchain can verify.
PATH_KEYS = tuple(key for key in TOOLCHAIN_KEYS if key != "LLVM_USE_DIA_SDK")


def load_preset() -> dict:
    document = json.loads(PRESETS_FILE.read_text(encoding="utf-8"))
    for preset in document.get("configurePresets", []):
        if preset.get("name") == TOOLCHAIN_PRESET:
            return preset
    sys.exit(f"configure preset {TOOLCHAIN_PRESET} not found in {PRESETS_FILE}")


PRESET_MACRO = re.compile(r"\$p?env\{([^}]*)\}")


def expand(value: str) -> str:
    """CMake's `$env{NAME}` and `$penv{NAME}` macros, from this environment.

    The presets name the toolchain through BUCLE_LLVM_MINGW_ROOT and
    BUCLE_MSYS2_ROOT; an unset one expands to nothing, as in CMake, and the
    path it leaves is reported by require_toolchain.
    """
    return PRESET_MACRO.sub(lambda match: os.environ.get(match.group(1), ""),
                            value)


def toolchain_cache(preset: dict) -> dict[str, str]:
    """The preset's toolchain cache entries, with CMake's two value spellings."""
    cache = {}
    for key, value in preset.get("cacheVariables", {}).items():
        if key not in TOOLCHAIN_KEYS:
            continue
        cache[key] = expand(value["value"] if isinstance(value, dict)
                            else str(value))
    return cache


def preset_env(preset: dict) -> dict[str, str]:
    """This process's environment with the preset's PATH prefix applied.

    The compilers are named absolutely, but a build launched from here still
    loads the toolchain's own runtime DLLs, and those are found through PATH.
    """
    environment = os.environ.copy()
    path = preset.get("environment", {}).get("PATH")
    if path:
        environment["PATH"] = expand(path)
    return environment


PRESET = load_preset()
TOOLCHAIN = toolchain_cache(PRESET)
ENV = preset_env(PRESET)


def run(args: list[str]) -> tuple[int, str]:
    completed = subprocess.run(
        args,
        cwd=ROOT,
        env=ENV,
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
        PRESET.get("generator", "Ninja"),
        "-DCMAKE_BUILD_TYPE=Release",
        "-DBUCLE_ENABLED_LANGS=buchar;pascalli;bubas",
    ]
    args.extend(f"-D{key}={value}" for key, value in TOOLCHAIN.items())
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
        f"{key}={TOOLCHAIN.get(key, '<unset>')}"
        for key in PATH_KEYS
        if key not in TOOLCHAIN or not pathlib.Path(TOOLCHAIN[key]).exists()
    ]
    if not missing:
        return True
    print(f"Missing toolchain paths named by preset {TOOLCHAIN_PRESET}:")
    for entry in missing:
        print(f"  {entry}")
    print("The preset builds them from BUCLE_LLVM_MINGW_ROOT and "
          "BUCLE_MSYS2_ROOT; see docs/howto/build_buchar.md.")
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
