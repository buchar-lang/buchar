# LLVM libc - the elementary functions

Vendored by `BUCLE/RUNTIME-15-LIBM` (DG-7-23-A and DG-7-23-B in
`docs/decisions/runtime.md`). Every file here except this one is copied unmodified from
the LLVM Project. `LICENSE.TXT` is the licence file of LLVM libc's own subtree,
Apache-2.0 WITH LLVM-exception, the licence of this project's runtime.

## The pin

| | |
| --- | --- |
| Tag | `llvmorg-22.1.8` |
| Archive | `https://github.com/llvm/llvm-project/releases/download/llvmorg-22.1.8/llvm-project-22.1.8.src.tar.xz` |
| Archive SHA-256 | `922f1817a0df7b1489272d18134ee0087a8b068828f87ac63b9861b1a9965888` |
| Subtree | `llvm-project-22.1.8.src/libc/`, paths kept as they are there |

The tag is the one the configured LLVM-MinGW toolchain reports
(`clang version 22.1.8`). It is pinned here and does not follow the toolchain:
moving it is a phase of its own, because it can move a program's printed
digits, and is never a side effect of a toolchain upgrade.

## What is here and why

The double-precision `sin`, `cos`, `tan`, `asin`, `acos`, `atan`, `atan2`,
`hypot`, `exp`, `expm1`, `log`, `log2`, `log10`, `log1p` and `pow`, which
`src/compiler/backend/runtime/fragments/bucle_libm_rt.cpp` wraps as the
runtime's `bucle_libm_*` entry points, and `cbrt`, which only the compiler's
constant folding uses (`src/compiler/backend/runtime/libm/libm.cpp`). `sinh`
and `cosh` have no double implementation at this tag and are written in
`bucle_libm_rt.cpp` over `exp` and `expm1`.

Nine of them are header-only under `src/__support/math/`. `tan`, `hypot`, `pow`,
`log2`, `log10` and `log1p` exist only as `src/math/generic/*.cpp` and are
compiled as separate units, because three of those define file-scope tables
under one name (see `bucle_add_runtime_fragment`'s `UNITS` in
`CMakeLists.txt`).

The file set is exactly the include closure of those sources and nothing
more: each translation unit was preprocessed with the build's own flags
(`-std=c++17 -nostdinc++ -march=x86-64-v3`, `bucle_libm_config.h`
force-included) and `-MD`, and every file the dependency lists named under
`libc/` was copied. A file missing from the set fails the build at its
`#include`. A file the set no longer needs is found the same way, by
regenerating the list.

## Configuration

`src/compiler/backend/runtime/libm/bucle_libm_config.h` is force-included into
every translation unit: overlay mode, with `LIBC_MATH_NO_ERRNO` and
`LIBC_MATH_NO_EXCEPT`. Neither changes a returned value. Each translation unit
gets a `LIBC_NAMESPACE` of its own from the build, so no symbol here can
collide with another copy of LLVM libc or with the C runtime.
