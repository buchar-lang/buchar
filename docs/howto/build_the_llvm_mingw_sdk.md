<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Building the LLVM-MinGW SDK the presets use

The compiler is built with a self-built LLVM-MinGW UCRT SDK: a Clang, LLD and
libc++ toolchain that also carries the LLVM and LLD CMake packages and static
libraries BUCLE links against. This checklist builds it once per machine. The
checked-in presets find the SDK through the environment variable
`BUCLE_LLVM_MINGW_ROOT` and MSYS2 through `BUCLE_MSYS2_ROOT`. The paths below
use `E:/Code/llvm-mingw-built-full` and `E:/Code/msys64` as the example; any
location works once the two variables name it. Building the compiler itself is
[Building BUCHAR on Windows](build_buchar.md).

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

12. **Point the presets at the SDK.** `CMakePresets.json` derives the
    compilers, `LLVM_DIR` and `LLD_DIR` from `BUCLE_LLVM_MINGW_ROOT`, and
    MSYS2's Ninja and Python from `BUCLE_MSYS2_ROOT`. Set both once, with
    forward slashes, then restart the terminal and VS Code:

    ```powershell
    setx BUCLE_LLVM_MINGW_ROOT E:/Code/llvm-mingw-built-full
    setx BUCLE_MSYS2_ROOT E:/Code/msys64
    ```

    Leave the checked-in presets alone.

13. **Build the compiler.** Follow [Building BUCHAR on Windows](build_buchar.md)
    from the repository root.

14. **Verify the selected compiler.** Check the generated cache rather than
    relying only on VS Code's IntelliSense message:

    ```bash
    grep -E '^CMAKE_(C|CXX)_COMPILER:'         out/build/llvm-mingw-release-stable-win/CMakeCache.txt
    ```

    Both entries must point into `$BUCLE_LLVM_MINGW_ROOT/bin`.
    Capitalization of `E:/Code` is normally irrelevant on Windows. A timestamped
    `Unable to resolve configuration with compilerPath` message comes from the
    VS Code C/C++ extension, not from CMake itself.

15. **Inspect the compiler's imports.** It must use the MinGW ABI. Use LLVM
    tools instead of `dumpbin`:

    ```bash
    /e/Code/llvm-mingw-built-full/bin/llvm-objdump.exe -p         out/build/llvm-mingw-release-stable-win/bin/Release/bucle.exe         | grep 'DLL Name'
    ```

    It must not import `VCRUNTIME140.dll` or `MSVCP140.dll`.

The same SDK is also where the build takes the private sysroot that programs
compiled by BUCHAR are linked against: the presets set
`BUCLE_TARGET_SYSROOT_SOURCE` to `BUCLE_LLVM_MINGW_ROOT`. Any LLVM-MinGW UCRT installation can stand
in for that role through `CMakeUserPresets.json`; see
[LLVM-MinGW Toolchain Setup](../references/development/llvm_mingw_toolchain_setup.md).
