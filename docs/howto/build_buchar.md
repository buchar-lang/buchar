<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Building BUCHAR on Windows

This repository supports one native Windows toolchain: the LLVM-MinGW UCRT x64
toolchain selected by the checked-in CMake presets. Use the presets rather than
constructing a build directory or compiler command line by hand.

## Prerequisites

- CMake 3.20 or newer.
- The self-built LLVM-MinGW SDK, and MSYS2 for its Ninja and Python. Building
  the SDK is a one-time step per machine:
  [Building the LLVM-MinGW SDK the presets use](build_the_llvm_mingw_sdk.md).
- Two user environment variables naming them, which `CMakePresets.json` and
  `.vscode/launch.json` read:

  | Variable | Names | The presets take from it |
  | --- | --- | --- |
  | `BUCLE_LLVM_MINGW_ROOT` | the SDK root | the compilers, `LLVM_DIR`, `LLD_DIR`, the program sysroot |
  | `BUCLE_MSYS2_ROOT` | the MSYS2 root | `mingw64/bin/ninja.exe`, `mingw64/bin/python3.exe` |

  ```powershell
  setx BUCLE_LLVM_MINGW_ROOT C:/path/to/llvm-mingw-built-full
  setx BUCLE_MSYS2_ROOT C:/path/to/msys64
  ```

  Spell the paths with forward slashes. `setx` reaches only processes started
  afterwards, so restart the terminal and VS Code before configuring.
  Configuring with a variable unset stops with a message that names it; set it
  and configure again.
- Optional: Visual Studio Code with the CMake Tools extension.

The build targets the MinGW ABI. Do not place artifacts produced by MSVC,
clang-cl, or another ABI in either build tree.

## The two supported builds

| Purpose | Configure preset | Build preset | Binary directory |
| --- | --- | --- | --- |
| Generated development sources | `llvm-mingw-release-dev` | `build-llvm-mingw-release-dev` | `out/build/llvm-mingw-release-dev-win` |
| Submitted stable sources | `llvm-mingw-release-stable` | `build-llvm-mingw-release-stable` | `out/build/llvm-mingw-release-stable-win` |

Both are Release builds. The repository defines no Debug preset.

The source selectors are independent for frontend, AST, semantics, and
lowering:

```text
BUCLE_LANG_<LANG>_SOURCE
BUCLE_LANG_<LANG>_AST_SOURCE
BUCLE_LANG_<LANG>_SEM_SOURCE
BUCLE_LANG_<LANG>_LOWER_SOURCE
```

The Dev preset selects generated products under `out/generated/`; the Stable
preset selects submitted products under `languages/<lang>/`.

## Build from PowerShell or CMD

Configure and build the Stable tree when no compiler exists yet:

```powershell
cmake --preset llvm-mingw-release-stable
cmake --build --preset build-llvm-mingw-release-stable
```

Before the first Dev build in a worktree, regenerate all language products.
Use the Dev compiler if it exists; otherwise use the Stable compiler built
above:

```powershell
$bucle = "out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe"
if (-not (Test-Path $bucle)) {
  $bucle = "out/build/llvm-mingw-release-stable-win/bin/Release/bucle.exe"
}
foreach ($lang in "buchar", "pascalli", "bubas") {
  & $bucle gen --language $lang
}
cmake --preset llvm-mingw-release-dev
cmake --build --preset build-llvm-mingw-release-dev
```

The principal executables are then available at:

```text
out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe
out/build/llvm-mingw-release-dev-win/bin/Release/buchar.exe
```

To build selected targets, keep using the build preset:

```powershell
cmake --build --preset build-llvm-mingw-release-dev --target bucle buchar
```

## Build in Visual Studio Code

1. Open the repository root.
2. Run `CMake: Select Configure Preset` and choose
   `llvm-mingw-release-dev` or `llvm-mingw-release-stable`.
3. Run `CMake: Configure`.
4. Run `CMake: Build` or select a specific target with
   `CMake: Set Build Target`.

The preset already selects the compiler, generator, ABI, build type, enabled
languages, and source modes. A compiler kit or Debug configuration is not part
of this repository's supported workflow.

## Validate the result

Name the build tree explicitly when running the harness:

```powershell
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

Use `--build stable` after building the Stable preset. A `BUCLE=<path>`
environment variable may select a particular executable for standalone
checkers that support it.

## Troubleshooting

- If a first Dev build behaves as though a language change is missing,
  regenerate before diagnosing it; `out/generated/` is per-worktree and may be
  stale.
- If configuration cannot find the toolchain, check that
  `BUCLE_LLVM_MINGW_ROOT` and `BUCLE_MSYS2_ROOT` are set in the shell that
  configures and name the directories `CMakePresets.json` expects beneath
  them.
- If a generated change works in Dev but not Stable, submit the indexed
  generated products and rebuild the Stable preset.
