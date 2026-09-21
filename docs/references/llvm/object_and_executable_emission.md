<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Object and Executable Emission

This document describes backend artifact emission after LLVM IR has been
created.

## Source Files

* `include/bucle/compiler/backend/llvm/pipeline.hpp`
* `src/compiler/backend/llvm/pipeline.cpp`
* `src/cli/cmd/compile_engine.cpp`
* `docs/cli/compile.md`

## Entry Point

```cpp
bool optimizeAndEmit(llvm::LLVMContext& C,
                     llvm::Module& M,
                     const EmitOptions& opt);
```

## Emit Options

```cpp
enum class EmitKind { BIR, LL, BC, OBJ, EXE };
enum class OptLevel { O0, O1, O2, O3 };
```

`EmitOptions` contains:

* output kind
* optimization level
* optional output directory
* base input path for deriving output filename
* LLVM verification flag

`EmitKind::BIR` is handled by the compile engine before LLVM emission. The
LLVM pipeline handles `LL`, `BC`, `OBJ`, and `EXE`.

## LLVM Verification

When `EmitOptions::verify` is true, `optimizeAndEmit` calls:

```text
llvm::verifyModule
```

If verification fails, emission stops.

## `.ll` Emission

Textual LLVM IR is written with:

```text
llvm::Module::print
```

The output path is derived from the input basename and `.ll` extension.

## `.bc` Emission

LLVM bitcode is written with:

```text
llvm::WriteBitcodeToFile
```

## `.obj` Emission

Object emission:

1. initializes native target, asm printer, and asm parser once
2. uses the default host target triple
3. looks up the target through LLVM target registry
4. creates a target machine using host CPU name and selected codegen opt level
5. sets module target triple and data layout
6. emits an object file through a legacy pass manager

## `.exe` Emission

Single-file EXE emission:

```text
LLVM module
-> .obj
-> linkObjects({obj}, exe)
```

Multi-file EXE emission in dynamic mode compiles the main file and unit files
to objects, then links all objects into one executable.

## Windows Linking

On Windows, `linkObjects` uses LLD COFF:

```text
lld-link
```

Default arguments include:

* `-defaultlib:msvcrt`
* `-defaultlib:legacy_stdio_definitions`
* `-subsystem:console`
* `-entry:mainCRTStartup`

Optional environment variables:

| Variable | Meaning |
|---|---|
| `BUCLE_LIBPATHS` | semicolon-separated `-libpath:` entries |
| `BUCLE_DEFAULTLIBS` | semicolon-separated additional default libraries |

Non-Windows EXE linking is currently not implemented in this path; object
emission remains the fallback.
