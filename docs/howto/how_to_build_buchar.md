<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# How to build BUCHAR with LLVM-MinGW

This checklist builds a native Windows, MinGW-ABI BUCLE/BUCHAR compiler with a
self-built LLVM-MinGW 22 UCRT SDK. Paths match the successful installation
described here and can be changed if the toolchains are moved.

1. **Install the MSYS2 build tools.** Open `https://www.msys2.org`, download the installer for your operational system, and install MSYS2.

2. **Install packages to MSYS2** Launch `MSYS2 MinGW64` shell and run this:

   ```bash
   pacman -S --needed \
       git wget \
       mingw-w64-x86_64-gcc \
       mingw-w64-x86_64-ninja \
       mingw-w64-x86_64-cmake \
       mingw-w64-x86_64-python3 \
       make autoconf libtool
   ```

    `pacman` installs the same packages regardless of the shell from which it is called.

3. **Download or use a stable LLVM-MinGW source release.** Clone or check out the selected stable release in `E:\Code\llvm-mingw-source`:

   ```bash
    cd /e/Code
    git clone --branch 20260616 \
        https://github.com/mstorsjo/llvm-mingw.git \
        llvm-mingw-source

    cd llvm-mingw-source
   ```

    Its scripts fetch the matching LLVM source revision automatically.

4. **Open the MSYS2 MinGW64 shell.** Build from this shell, not from a Visual
   Studio developer prompt. Enter the source directory:

   ```bash
   cd /e/Code/llvm-mingw-source
   ```

5. **Build the bootstrap LLVM-MinGW toolchain.** This first toolchain is built
   with MSYS2 GCC and supplies Clang, LLD, libc++, and the UCRT sysroot needed
   for the self-hosted build. `--disable-dylib` avoids the Windows export-ordinal
   limit encountered while linking a large `libLLVM-22.dll` with GNU `ld`.

   ```bash
   TOOLCHAIN_ARCHS=x86_64 \
   CORES=8 \
   ./build-all.sh /e/Code/llvm-mingw-built \
       --with-default-msvcrt=ucrt \
       --disable-dylib \
       --disable-lldb \
       --disable-clang-tools-extra
   ```

6. **Prepare a clean self-hosting environment.** Put both the bootstrap tools
   and their runtime DLLs before MSYS2 in `PATH`. The second directory is
   essential for running newly compiled utilities such as `llvm-min-tblgen.exe`.

   ```bash
   export PATH=/e/Code/llvm-mingw-built/bin:/e/Code/llvm-mingw-built/x86_64-w64-mingw32/bin:/mingw64/bin:/usr/bin
   hash -r

   unset CPATH C_INCLUDE_PATH CPLUS_INCLUDE_PATH
   unset CMAKE_PREFIX_PATH CMAKE_INCLUDE_PATH CMAKE_LIBRARY_PATH
   unset PKG_CONFIG_PATH
   unset CFLAGS CXXFLAGS CPPFLAGS LDFLAGS
   unset NO_RECONF
   ```

7. **Prevent MSYS2 library contamination.** The self-hosted Clang must not mix
   LLVM-MinGW libc++ with headers or static libraries from
   `E:\Code\msys64\mingw64`. Disable optional LLVM dependencies that CMake
   would otherwise discover there.

   ```bash
   export LLVM_CMAKEFLAGS="-DLLVM_ENABLE_ZLIB=OFF -DLLVM_ENABLE_ZSTD=OFF -DLLVM_ENABLE_LIBXML2=OFF -DLLVM_ENABLE_CURL=OFF -DLLVM_ENABLE_TERMINFO=OFF -DLLVM_ENABLE_LIBEDIT=OFF"
   ```

8. **Build the full self-hosted LLVM-MinGW SDK.** This installation contains
   the LLVM and LLD CMake packages and static component libraries required by
   BUCLE. Restricting `TOOLCHAIN_ARCHS` prevents unnecessary runtime builds for
   i686 and ARM targets.

   ```bash
   TOOLCHAIN_ARCHS=x86_64 \
   CORES=8 \
   ./build-all.sh /e/Code/llvm-mingw-built-full \
       --with-default-msvcrt=ucrt \
       --with-clang \
       --use-linker=lld \
       --disable-dylib \
       --full-llvm \
       --disable-lldb \
       --disable-clang-tools-extra
   ```

9. **Resume correctly after a failure.** Ninja preserves valid object files.
   Use `NO_RECONF=1` only when the CMake configuration itself was valid and no
   option or environment changed. If a configuration test compiled but failed
   to run, correct the environment, leave `NO_RECONF` unset, and re-run the
   command so CMake repeats its tests.

10. **Recognize the two characteristic failures.** They have different causes:

    - Errors from libc++ saying that `<cstddef>` cannot find the correct
     `<stddef.h>` mean that `E:/Code/msys64/mingw64/include` entered the compile
     command. Repeat steps 5 and 6 and reconfigure.
    - Exit code `0xc0000135` from `llvm-min-tblgen.exe` means
     `STATUS_DLL_NOT_FOUND`. Ensure that
     `llvm-mingw-built/x86_64-w64-mingw32/bin` is in `PATH`, then reconfigure.

11. **Verify the completed SDK.** The following files must exist:

    ```bash
    ls /e/Code/llvm-mingw-built-full/bin/x86_64-w64-mingw32-clang++.exe
    ls /e/Code/llvm-mingw-built-full/lib/cmake/llvm/LLVMConfig.cmake
    ls /e/Code/llvm-mingw-built-full/lib/cmake/lld/LLDConfig.cmake
    ls /e/Code/llvm-mingw-built-full/x86_64-w64-mingw32/bin/*.dll
    ```

12. **Add an LLVM-MinGW CMake configure preset.** Keep the old MSVC presets
    during migration. The essential part of the new preset is:

    ```json
    {
      "name": "llvm-mingw-release-dev",
      "displayName": "[Win] LLVM-MinGW UCRT x64 [Release] (buchar/dev)",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/out/build/llvm-mingw-release-dev-win",
      "environment": {
        "PATH": "E:/Code/llvm-mingw-built-full/bin;E:/Code/llvm-mingw-built-full/x86_64-w64-mingw32/bin;E:/Code/msys64/mingw64/bin;$penv{PATH}"
      },
      "cacheVariables": {
        "CMAKE_BUILD_TYPE": "Release",
        "CMAKE_MAKE_PROGRAM": "E:/Code/msys64/mingw64/bin/ninja.exe",
        "CMAKE_C_COMPILER": "E:/Code/llvm-mingw-built-full/bin/x86_64-w64-mingw32-clang.exe",
        "CMAKE_CXX_COMPILER": "E:/Code/llvm-mingw-built-full/bin/x86_64-w64-mingw32-clang++.exe",
        "CMAKE_RC_COMPILER": "E:/Code/llvm-mingw-built-full/bin/x86_64-w64-mingw32-windres.exe",
        "CMAKE_AR": "E:/Code/llvm-mingw-built-full/bin/llvm-ar.exe",
        "CMAKE_RANLIB": "E:/Code/llvm-mingw-built-full/bin/llvm-ranlib.exe",
        "Python3_EXECUTABLE": "E:/Code/msys64/mingw64/bin/python3.exe",
        "LLVM_USE_DIA_SDK": "OFF",
        "LLVM_DIR": "E:/Code/llvm-mingw-built-full/lib/cmake/llvm",
        "LLD_DIR": "E:/Code/llvm-mingw-built-full/lib/cmake/lld",
        "BUCLE_ENABLED_LANGS": "buchar;pascalli;bubas"
      }
    }
    ```

    Copy the existing `BUCLE_LANG_*_SOURCE`, `*_AST_SOURCE`, `*_SEM_SOURCE`,
    and `*_LOWER_SOURCE` Dev selections into this preset. Do not set
    `CMAKE_SYSTEM_NAME`, and do not use the old WSL MinGW toolchain file: this
    is a native Windows build.

13. **Add the corresponding build preset.** Place this in `buildPresets`:

    ```json
    {
      "name": "build-llvm-mingw-release-dev",
      "configurePreset": "llvm-mingw-release-dev",
      "jobs": 8
    }
    ```

14. **Configure and build BUCLE/BUCHAR.** Run from the repository root:

    ```bash
    cmake --preset llvm-mingw-release-dev
    cmake --build --preset build-llvm-mingw-release-dev
    ```

15. **Verify the selected compiler.** Check the generated cache rather than
    relying only on VS Code's IntelliSense message:

    ```bash
    grep -E '^CMAKE_(C|CXX)_COMPILER:' \
        out/build/llvm-mingw-release-dev-win/CMakeCache.txt
    ```

    Both entries must point into `E:/Code/llvm-mingw-built-full/bin`.
    Capitalization of `E:/Code` is normally irrelevant on Windows. A timestamped
    `Unable to resolve configuration with compilerPath` message comes from the
    VS Code C/C++ extension, not from CMake itself.

16. **Run the BUCLE/BUCHAR test suite and inspect imports.** The compiler should
    build and run with the MinGW ABI. Use LLVM tools instead of `dumpbin`:

    ```bash
    /e/Code/llvm-mingw-built-full/bin/llvm-objdump.exe -p \
        out/build/llvm-mingw-release-dev-win/bin/Release/bucle.exe \
        | grep 'DLL Name'
    ```

    A development build may import LLVM-MinGW runtime DLLs such as
    `libc++.dll`; it must not import `VCRUNTIME140.dll` or `MSVCP140.dll`.

17. **Keep host migration and target deployment separate.** This CMake preset
    changes the ABI of the BUCLE/BUCHAR compiler itself. The private UCRT
    sysroot and embedded LLD MinGW-driver work determine how programs generated
    by BUCHAR are linked and distributed; that remains a separate deployment
    phase.
