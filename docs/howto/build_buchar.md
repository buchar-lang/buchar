# Building **Buchar** with CMake (CMD) and Visual Studio Code

This guide shows two ways to configure and build the project:

1. **Windows CMD** using raw `cmake` commands
2. **Visual Studio Code** using the CMake Tools extension

It also explains how to switch **language frontends** between `Stable`, `Dev`, and `Off`, and how to pick which languages to include (e.g., `buchar`, `qpascal`).

---

## Prerequisites

* **CMake ≥ 3.20**
* A C++ toolchain (any one of):

  * **Clang/LLVM** on Windows (recommended for this project)
  * **MSVC** (Visual Studio Build Tools)
* **Ninja** build system (recommended) or the **Visual Studio** generator
* **Windows SDK** (if using MSVC or clang-cl + lld-link)
* Optional: **VS Code** + **CMake Tools** and **C/C++** extensions

> **Tip (clang on Windows):** make sure `llvm-install\bin` (contains `clang-cl.exe`, `lld-link.exe`) is in your `PATH`.

---

## Folder conventions used in this project

* **Source tree root**: the folder with `CMakeLists.txt`

* **Build dirs** (recommended): `out/build/<preset-name>`
  Examples used below:

  * `out/build/clang-release-win`
  * `out/build/clang-debug-win`

* **Output binaries**: `out/build/<preset>/bin/<Config>/` (e.g., `bin/Release/`)

---

## Language frontend modes (per language)

* **Stable** – use only sources in `languages/<lang>/{lexer,parser}` + `languages/<lang>/{interface,ast}`
* **Dev** – use generated `out/generated/languages/<lang>/{lexer,parser}` but still take `languages/<lang>/{interface,ast}`
* **Off** – don’t build the hardcoded frontend (core + tools still build)

You select modes via cache variables:

``` batch
-DBUCHAR_LANG_<LANG_UPPER>_SOURCE=Stable|Dev|Off
```

and choose which languages to include:

``` batch
-DBUCHAR_ENABLED_LANGS="buchar;qpascal"
```

---

## 1) Build from Windows **CMD** using raw `cmake` commands

Open a **Developer Command Prompt** (for MSVC) or a regular **cmd.exe** with LLVM on your `PATH`.

### A. Clang + Ninja (Release)

```bat
REM (Optional) Point PATH to your LLVM install if not already set:
set "LLVM=E:\Code\llvm-install\release"
set "PATH=%LLVM%\bin;%PATH%"

cmake -S . -B out/build/clang-release-win -G Ninja ^
  -DCMAKE_C_COMPILER=clang-cl ^
  -DCMAKE_CXX_COMPILER=clang-cl ^
  -DCMAKE_LINKER=lld-link ^
  -DCMAKE_BUILD_TYPE=Release ^
  -DBUCHAR_ENABLED_LANGS="buchar" ^
  -DBUCHAR_LANG_BUCHAR_SOURCE=Stable

cmake --build out/build/clang-release-win -j
```

### B. Clang + Ninja (Debug)

```bat
cmake -S . -B out/build/clang-debug-win -G Ninja ^
  -DCMAKE_C_COMPILER=clang-cl ^
  -DCMAKE_CXX_COMPILER=clang-cl ^
  -DCMAKE_LINKER=lld-link ^
  -DCMAKE_BUILD_TYPE=Debug ^
  -DBUCHAR_ENABLED_LANGS="buchar" ^
  -DBUCHAR_LANG_BUCHAR_SOURCE=Dev

cmake --build out/build/clang-debug-win -j
```

### C. Multi-language example

Build **buchar (Stable)** + **qpascal (Dev)** (once you add `languages/qpascal/*`):

```bat
cmake -S . -B out/build/clang-release-win -G Ninja ^
  -DCMAKE_C_COMPILER=clang-cl ^
  -DCMAKE_CXX_COMPILER=clang-cl ^
  -DCMAKE_LINKER=lld-link ^
  -DCMAKE_BUILD_TYPE=Release ^
  -DBUCHAR_ENABLED_LANGS="buchar;qpascal" ^
  -DBUCHAR_LANG_BUCHAR_SOURCE=Stable ^
  -DBUCHAR_LANG_QPASCAL_SOURCE=Dev

cmake --build out/build/clang-release-win -j
```

### D. “Core-only” build (frontends Off)

Build only the **core** and the **`buchardk`** tool with the **`gen`** command (no language frontends, no lex/parse):

```bat
cmake -S . -B out/build/core-only -G Ninja ^
  -DCMAKE_C_COMPILER=clang-cl ^
  -DCMAKE_CXX_COMPILER=clang-cl ^
  -DCMAKE_LINKER=lld-link ^
  -DCMAKE_BUILD_TYPE=Release ^
  -DBUCHAR_ENABLED_LANGS="buchar" ^
  -DBUCHAR_LANG_BUCHAR_SOURCE=Off

cmake --build out/build/core-only -j
```

> In **Off** mode the project automatically disables `lex` and `parse` in `buchardk`.

### E. MSVC generator (alternative to Ninja)

```bat
cmake -S . -B out/build/msvc -G "Visual Studio 17 2022" -A x64 ^
  -DBUCHAR_ENABLED_LANGS="buchar" ^
  -DBUCHAR_LANG_BUCHAR_SOURCE=Stable

cmake --build out/build/msvc --config Release -j
```

### F. Building specific targets

```bat
cmake --build out/build/clang-release-win --target buchardk --config Release -j
cmake --build out/build/clang-release-win --target buchar   --config Release -j
```

### G. Run the tools

```bat
out\build\clang-release-win\bin\Release\buchardk.exe --help
out\build\clang-release-win\bin\Release\buchar.exe   --help
```

### H. Useful cache options

* `-DBUCHAR_BUILD_TOOLS=ON|OFF` (build `buchardk`)
* `-DBUCHAR_BUILD_CUT_TOOLS=ON|OFF` (build per-language CLIs like `buchar.exe`)
* `-DBUCHAR_BUILD_EXAMPLES=ON|OFF`
* `-DBUCHAR_CLI_LEX=ON|OFF`
* `-DBUCHAR_CLI_GEN=ON|OFF`
* `-DBUCHAR_CLI_PARSE=ON|OFF`

> **Note:** When all frontends are **Off**, `buchardk` will still build but only with `gen` enabled.

### I. Clean/reconfigure

* **Clean target**: `cmake --build <builddir> --target clean`
* **Hard reset**: delete the whole build directory and configure again.

---

## 2) Build in **Visual Studio Code**

### A. Install extensions

* **CMake Tools** (Microsoft)
* **C/C++** (Microsoft)

### B. Open the project

Open the folder that contains `CMakeLists.txt`.

### C. Select a compiler “Kit”

From the Command Palette:

* `CMake: Select a Kit`

  * Choose **Clang (clang-cl + lld-link)** or **MSVC**.

### D. Use **CMakePresets** (recommended)

This repository already contains `CMakePresets.json`. In VS Code:

* `CMake: Select Configure Preset` → choose e.g. **clang-release-win** or **clang-debug-win** (or any preset you use).

If you need to override per-user variables without touching VCS, create **`CMakeUserPresets.json`** at the repo root. Example:

```json
{
  "version": 4,
  "configurePresets": [
    {
      "name": "clang-release-win-user",
      "inherits": "clang-release-win",
      "cacheVariables": {
        "BUCHAR_ENABLED_LANGS": "buchar;qpascal",
        "BUCHAR_LANG_BUCHAR_SOURCE": "Stable",
        "BUCHAR_LANG_QPASCAL_SOURCE": "Dev"
      }
    }
  ]
}
```

Then select that preset: `CMake: Select Configure Preset → clang-release-win-user`.

### E. Configure & Build

* `CMake: Configure`
* `CMake: Build` (or **Build** button on the status bar)

  * Multi-config generators: select **Release** or **Debug** in the status bar.

### F. Choose and build a **target**

* `CMake: Set Build Target` → pick **`buchardk`**, **`buchar`**, or any library/executable
* `CMake: Build Target`

### G. Run / Debug

* Use the **Run and Debug** panel
* CMake Tools can auto-generate launch configs for selected targets
* Ensure the **`bin/<Config>`** folder is on the **Debug** program path

### H. Changing language modes in VS Code

You can set CMake cache variables via:

* **CMake Presets** (preferred): `CMakeUserPresets.json` → `cacheVariables`
* Or **CMake: Edit Cache** (temporary)
* Then **`CMake: Delete Cache and Reconfigure`** when switching modes (Stable/Dev/Off)

Examples to switch **Buchar**:

* Stable: `"BUCHAR_LANG_BUCHAR_SOURCE": "Stable"`
* Dev:    `"BUCHAR_LANG_BUCHAR_SOURCE": "Dev"`
* Off:    `"BUCHAR_LANG_BUCHAR_SOURCE": "Off"`

### I. Troubleshooting

* **Link errors** after switching modes:
  Use `CMake: Delete Cache and Reconfigure`. Mode changes affect source discovery.
* **Clang not found**:
  Ensure `llvm-install\bin` is on `PATH` (VS Code terminal inherits PATH) or add absolute toolchain paths in your preset.
* **Targets missing**:
  Verify `BUCHAR_BUILD_TOOLS` / `BUCHAR_BUILD_CUT_TOOLS` and `BUCHAR_ENABLED_LANGS`/per-language `..._SOURCE` are set as expected.

---

## Quick recipes

* **Test the generated frontend (Dev mode)**

``` batch
-DBUCHAR_ENABLED_LANGS="buchar"
-DBUCHAR_LANG_BUCHAR_SOURCE=Dev
```

* **Build only core + `gen` (no language frontends)**

``` batch
-DBUCHAR_ENABLED_LANGS="buchar"
-DBUCHAR_LANG_BUCHAR_SOURCE=Off
```

* **Add `qpascal` later**

``` batch
-DBUCHAR_ENABLED_LANGS="buchar;qpascal"
-DBUCHAR_LANG_QPASCAL_SOURCE=Stable|Dev|Off
```
