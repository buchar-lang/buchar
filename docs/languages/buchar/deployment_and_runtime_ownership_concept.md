<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Deployment and Runtime Ownership

## Status and decision

BUCHAR shall use a private LLVM-MinGW UCRT sysroot for Windows deployment.
The compiler remains self-contained with respect to LLVM code generation and
LLD, while the private sysroot supplies the startup objects, compiler support
code, and import libraries required to produce native Windows executables.

Runtime ownership and runtime delivery are separate decisions:

- BUCLE owns the common runtime substrate and ABI.
- Each language owns its semantic runtime.
- Substantial runtimes are written as ordinary C, compiled to LLVM bitcode at
  compiler build time, and embedded in the compiler.
- Compilation contributes exactly one runtime instance to the final program.
- A separately installed `buchar_runtime.lib` or `pascalli_runtime.lib` is not
  required.

This is the hybrid architecture. It replaces large hand-written LLVM runtime
materializers without turning the language runtime into another deployed
dependency.

## 1. Observed Windows dependencies

The current Release compiler is built by Clang-CL with `/MD`. Its import table
contains:

- `MSVCP140.dll`;
- `VCRUNTIME140.dll`;
- `VCRUNTIME140_1.dll`;
- Windows UCRT API-set DLLs;
- normal Windows system DLLs.

A representative BUCHAR-generated executable imports:

- `VCRUNTIME140.dll`;
- Windows UCRT API-set DLLs;
- `KERNEL32.dll`.

The compiler already links LLVM and the COFF LLD driver into `buchar.exe`.
It does not need `clang-cl.exe`, `link.exe`, or `lld-link.exe` at run time.
The present LLD invocation nevertheless requires development-time linker
inputs such as `msvcrt.lib` and `legacy_stdio_definitions.lib`. These files are
found through the Visual Studio `LIB` environment or `BUCLE_LIBPATHS`; they are
not part of bare Windows.

Three dependency classes must therefore be kept distinct:

| Dependency | Consumer | Present solution | Distribution decision |
| --- | --- | --- | --- |
| Microsoft C++ runtime DLLs | `buchar.exe` | `/MD` build | install the x64 VC Redistributable |
| Windows UCRT DLLs | compiler and generated programs | Windows 10/11 component | use the operating-system UCRT |
| Linker startup and import libraries | embedded LLD | Visual Studio/SDK `LIB` paths | replace with a private LLVM-MinGW UCRT sysroot |

Installing the VC Redistributable is sufficient to start the current compiler.
It is not sufficient to make the embedded linker operational, because the
Redistributable does not install the development `.lib` files.

## 2. Deployment objectives

The Windows distribution shall satisfy the following requirements:

1. BUCHAR installs and runs on a clean 64-bit Windows 10 or Windows 11 system.
2. Visual Studio, Visual C++ Build Tools, Windows SDK, LLVM, Python, CMake, and
   Ninja are not target-machine prerequisites.
3. `buchar compile --emit exe` works in an ordinary command prompt with no
   developer environment.
4. Compiler behaviour is independent of an accidentally installed Visual
   Studio version or the process `LIB` variable.
5. PASCALLI can retain a small, simple distribution.
6. BUCHAR can grow its string, collection, sparse, numerical, and I/O runtimes
   without turning `buchar_runtime.cpp` into an IR-construction subsystem.
7. A program and all of its units share one allocation and ARC domain.
8. AOT compilation and ORC JIT execution use the same language-runtime
   semantics.
9. Runtime ABI evolution is explicit and testable.
10. The architecture remains extensible to other targets and architectures.

## 3. Host and target are different toolchains

The compiler executable and the program it produces need not use the same C
runtime ABI.

### 3.1 Compiler host

`buchar.exe` is a Windows x64 application built for the `x86_64-w64-mingw32`
target with LLVM-MinGW, and **every executable links `-static`**
(`CMAKE_EXE_LINKER_FLAGS` in `CMakeLists.txt`). The LLVM-MinGW C++ runtime is
inside the binary, so there is no redistributable prerequisite of any kind and
the installer runs none.

`llvm-objdump -p` over a built `bucle.exe` reports imports from
`api-ms-win-crt-*`, KERNEL32, ADVAPI32, SHELL32, ole32 and ntdll and from
nothing else, which is what makes "everything else is in the file" a
measurement rather than an inference (`OTHER/LICENCE-5`).

This is a deployment property of the compiler itself. It does not require
BUCHAR-generated programs to use any particular startup library.

**What this section used to say.** It required the supported x64 Visual C++
Redistributable as an installer prerequisite and described an MSVC-ABI
compiler built with Clang-CL and `/MD` that imports `MSVCP140.dll`, with a
static build named as an optional later step. `BUCLE/TOOLCHAIN` T4 took that
step: the move to LLVM-MinGW removed the MSVC-ABI presets entirely, and
`CMakePresets.json` now defines `llvm-mingw-release-dev` and
`llvm-mingw-release-stable` and nothing else. Corrected by `BUCHAR/INSTALL-1`.

### 3.2 Generated-program target

Generated Windows programs target the LLVM-MinGW UCRT environment. Their
target triple, runtime family, startup objects, and library search paths are
explicit toolchain properties. They must not be inferred from the compiler
host through `llvm::sys::getDefaultTargetTriple()`.

The initial target is conceptually:

```text
x86_64-w64-windows-gnu + UCRT
```

The exact triple and linker recipe shall be validated against the selected
LLVM-MinGW release. BUCHAR should reproduce the relevant linker inputs of an
LLVM-MinGW Clang driver invocation, but it does not need to ship that driver.
The recipe can be derived during toolchain integration with a reference
`clang --target=... -###` link and then represented as BUCHAR toolchain data.

The generated program remains a native PE/COFF executable. No POSIX emulation
layer or MSYS runtime is involved.

### 3.3 Portable CPU baseline

The current backend passes `getHostCPUName()` to the target machine. That is
appropriate for explicitly native builds, but it is not a safe distribution
default. A program compiled on a new processor may then fail on an older one.

The default Windows toolchain shall use a documented x86-64 baseline CPU and
feature set. Native tuning becomes an explicit option, for example
`--cpu native` or a future `-march=native`. Target selection therefore covers:

- object format and ABI;
- architecture;
- CPU baseline;
- enabled instruction-set features;
- C runtime family;
- linker sysroot.

## 4. Private LLVM-MinGW UCRT sysroot

### 4.1 Purpose

The sysroot is the small, curated set of target files required by embedded
LLD. It is not a complete compiler installation. It replaces the dependence
on Visual Studio and the Windows SDK on the user's machine.

The sysroot contains, as required by the validated LLVM-MinGW link recipe:

- executable startup objects;
- MinGW-w64 UCRT support objects and libraries;
- Windows system import libraries;
- UCRT import libraries;
- LLVM compiler-rt builtins needed by generated code;
- license and attribution texts;
- a machine-readable toolchain manifest.

BUCHAR-generated code uses a C ABI and does not require libc++ or another C++
standard library.

### 4.2 Package layout

An installed distribution is **flat**: every private directory sits in the same
directory as the executables, because every lookup resolves relative to the
running executable and none of them looks anywhere else.

```text
Buchar/
    buchar.exe
    bu_help.exe
    lib/
        targets/
            x86_64-windows-ucrt/
                toolchain.json
                crt/
                lib/
                builtins/
                LICENSE.TXT
                COPYING.MinGW-w64-runtime.txt
    languages/
        buchar/
            stdlib/
    docs/
    examples/
    editors/
    licenses/
        NOTICE
        NOTICE-COMPILED-PROGRAM.txt
        LICENSE
        COPYRIGHT
        TRADEMARKS.md
        Apache-2.0.txt
        LLVM-exception.txt
        MIT.txt
        LicenseRef-BUCHAR-marks.txt
        nlohmann-json.licence.mit
        cxxopts.licence.mit
```

The private files are located relative to the executable, through
`GetModuleFileNameW`: the sysroot by `pipeline.cpp`, the standard library by
`module_search_roots` (`BUCLE/MODPATH-1`), and the licence set by
`licence_command.cpp` (`OTHER/LICENCE-5`). The installer does not set
`BUCLE_LIBPATHS` as a machine-wide configuration mechanism. An environment
override may remain available for developers, but it is not the normal
deployment path.

**What this section used to say.** It placed `buchar.exe` in `bin/` with
`lib/`, `licenses/` and `docs/` beside `bin/` rather than beside the
executable. As written that breaks `--emit exe`, because the sysroot lookup
would find nothing: the split requires every exe-relative lookup to learn a
second place to look. It also named five licence files that do not exist, from
before `OTHER/LICENCE-4` and `-5` established the licence map, and it predates
both the installed standard library and the documentation viewer.
`DG-INSTALL-1-B` resolved the layout in favour of the code; corrected by
`BUCHAR/INSTALL-1`, which staged this layout as a working image and compiled
and ran a standard-library importer from it.

The sysroot may later be embedded in `buchar.exe` and extracted to a versioned
cache. That packaging refinement does not alter the architecture.

### 4.3 Toolchain manifest

The target manifest should describe at least:

```text
target triple
object format
CPU baseline and features
subsystem
entry point
startup objects and their order
library directories
default libraries and their order
compiler-rt builtins
minimum Windows version
runtime ABI versions
```

Paths stored in the manifest are relative to the manifest or sysroot root.
Absolute build-machine paths must never enter an installed package.

### 4.4 Deterministic linking

The LLD command shall:

- pass all sysroot paths explicitly;
- add `-lldignoreenv` so `%LIB%` cannot affect the result;
- use stable storage for every argument string;
- select the target and machine explicitly;
- report the complete logical link recipe at diagnostic verbosity;
- fail when linking fails;
- never silently succeed after leaving only an object file.

The present `BUCLE_LIBPATHS` loop stores pointers into one reused string. It is
unsafe for multiple paths and must be replaced by a vector whose strings remain
stable for the whole LLD call. The obsolete diagnostic referring to `LLD_LINK`
must also be removed because the variable is not used.

## 5. Runtime ownership is not runtime representation

`registerLanguageRuntime` removed the earlier contamination in which the BUCLE
core knew language-specific runtime details. That ownership boundary should be
preserved.

| Owner | Runtime responsibility |
| --- | --- |
| BUCLE | ARC header and operations, process-wide type registry, shared allocation contract, truly language-neutral primitives |
| PASCALLI | PASCALLI string behaviour, formatting, errors, and other Pascal-family semantics |
| BUCHAR | Dynamic strings, collections, sparse structures, numerical helpers, formatting, and I/O semantics |
| Target platform | executable startup, UCRT and Win32 imports, platform services |

Sharing an implementation does not transfer semantic ownership. BUCLE may
provide a common fixed-string algorithm or storage protocol while PASCALLI and
BUCHAR retain their own public runtime symbols, diagnostics, and language
contracts.

## 6. Why pure LLVM materialization does not scale

Small compiler-generated wrappers are naturally expressed with LLVM IRBuilder.
Substantial algorithms are not.

The current BUCHAR materializer demonstrates the problem:

- the source is more than five thousand lines;
- helper definition order is significant;
- one helper may declare another helper as a side effect;
- the string allocation chain requires an explicit declarer-before-definer
  order;
- collections require repeated passes to reach a definition fixpoint;
- algorithms cannot be exercised easily as normal native unit tests;
- ordinary control flow becomes verbose IR-construction code;
- the compiler executable contains the code that constructs runtime code, not
  merely the runtime code itself.

These properties make future I/O, containers, sparse algorithms, error paths,
and ownership changes unnecessarily risky. More features would deepen the
ordering graph and increase the chance of an unfilled declaration or accidental
duplicate runtime body.

IRBuilder remains appropriate for:

- type-specific glue generated from the current program;
- small thunks and witnesses;
- global constructors whose contents depend on compiled functions;
- ABI adaptation around a generic runtime operation;
- diagnostics instrumentation such as program-specific HEAPTRC tables.

It should not be the primary language for implementing general runtime
algorithms.

## 7. Why a mandatory external runtime library is also rejected

A separately compiled `pascalli_runtime.lib` or `buchar_runtime.lib` would make
runtime implementation and native testing simpler. Making it a deployed
requirement would nevertheless create several problems:

- another file must always accompany the compiler;
- one library build is needed for every target and architecture;
- compiler and runtime ABI versions can drift;
- ORC JIT needs a separate object/archive loading path;
- PASCALLI loses its simple single-compiler distribution;
- runtime packaging becomes entangled with the platform sysroot;
- a native library still depends on UCRT and Windows import libraries, so it
  does not solve deployment by itself;
- whole-program optimization and inlining require LTO-aware library variants.

A native static library remains useful as an optional artifact for ABI tests,
external SDK use, debugging, or third-party native linking. It shall be built
from the same runtime sources and shall not become the compiler's primary
runtime source of truth.

## 8. Hybrid runtime implementation

### 8.1 Source form

Substantial runtime components are written in C17 with fixed-width types and a
narrow C ABI. They do not expose C++ objects, STL types, exceptions, RTTI, or
compiler-specific templates.

Suggested source organization:

```text
runtime/
    bucle/
        arc.c
        allocation.c
        fixed_string_core.c
    pascalli/
        string.c
        formatting.c
        errors.c
    buchar/
        scalar.c
        string.c
        collections.c
        sparse.c
        math.c
        io.c
```

BUCHAR may split large domains further. Smaller fragments reduce bitcode parse
and link cost and make dependency boundaries explicit.

### 8.2 Build-time conversion

At compiler build time, the matching Clang compiles each runtime fragment to
LLVM bitcode. The bitcode is embedded as generated byte arrays, following the
existing BUCHAR linear-algebra precedent.

```text
C runtime source
      |
      v
targeted LLVM bitcode
      |
      v
embedded compiler resource
```

The bitcode is built by the same LLVM generation used by the compiler. This is
important because LLVM bitcode is not a permanent cross-version distribution
format. Embedding compiler-matched bitcode removes the possibility that users
combine an arbitrary runtime bitcode version with another compiler.

Runtime sources use fixed-width C types and avoid target-dependent assumptions.
Where representation still differs by target, build and embed a target-specific
bitcode package. The Windows x64 UCRT package is the first such package.

### 8.3 Compile-time assembly

Lowering declares versioned runtime symbols but does not define them. After the
main source and all units have been lowered, the compiler collects their runtime
requirements. It then loads the required embedded fragments and produces one
program-level runtime module containing the transitive definitions.

Only needed definitions should be linked when supported by the LLVM linker
API. Global dead-code elimination provides the final safeguard. Runtime helper
symbols not called across the ABI receive internal linkage.

The emitted artifacts are:

```text
main.obj
unit_1.obj
unit_2.obj
program_runtime.obj
```

Embedded LLD links those objects with the private target sysroot.

```mermaid
flowchart TD
    S["BUCHAR sources and units"] --> C["BUCHAR compiler"]
    C --> O["Program objects"]
    C --> R["One runtime object"]
    T["LLVM-MinGW UCRT sysroot"] --> L["Embedded LLD"]
    O --> L
    R --> L
    L --> E["Native Windows EXE"]
```

No standalone language-runtime library is installed or searched at program
compile time.

## 9. Exactly one runtime instance per program

This rule is essential for strings and ARC-managed collections.

The current multi-unit path materializes runtime functions in individual LLVM
modules and then changes runtime definitions in units to internal linkage to
avoid duplicate symbols. Stateful runtime functions must not follow that
pattern. Independent modules can otherwise contain independent ARC type
registries and runtime globals.

An unsafe sequence would be:

1. a unit registers its string type in its private registry;
2. the unit allocates and returns a string;
3. the main program receives the string;
4. the main program releases it through another registry;
5. the stored type identifier is interpreted in the wrong registry.

The program-level runtime module prevents this. Units emit external references
to `bucle_rt_v1_*`, `pascalli_rt_v1_*`, or `buchar_rt_v1_*`. The runtime object
supplies one set of definitions and one set of process-wide state.

An alternative future implementation may link all program LLVM modules before
code generation. The invariant remains the same: one runtime state per final
program, never one state per source module.

## 10. AOT and JIT use the same semantic runtime

For AOT compilation, the program-level runtime module is emitted as an object
and linked with the target sysroot.

For ORC JIT execution:

- the same embedded language-runtime bitcode is added once to the JIT domain;
- executable startup objects are not used;
- standard C and operating-system functions resolve through the host process
  or an explicit JIT platform-symbol generator;
- all JIT modules see the same ARC and language-runtime symbols.

This preserves behavioural parity between `buchar run` and a generated
executable without requiring the JIT to consume a separately installed static
library.

## 11. Runtime ABI

### 11.1 Naming

Runtime symbols should be versioned before public binary compatibility matters:

```text
bucle_rt_v1_arc_alloc
bucle_rt_v1_arc_retain
bucle_rt_v1_arc_release
bucle_rt_v1_arc_register_type

pascalli_rt_v1_fixed_copy
pascalli_rt_v1_fixed_insert
pascalli_rt_v1_print_string

buchar_rt_v1_string_concat
buchar_rt_v1_dynarray_new
buchar_rt_v1_list_append
buchar_rt_v1_sparse_find
```

The prefixes identify ownership. The version identifies the complete ABI,
including relevant data layouts and ownership rules, not only function
signatures.

### 11.2 Signature discipline

The ABI shall use:

- `uint8_t`, `uint32_t`, `int64_t`, and other fixed-width scalar types;
- opaque pointers for language-managed objects;
- explicit byte length and capacity parameters;
- explicit result buffers for nontrivial aggregate results where appropriate;
- no C++ name mangling;
- no variadic language-runtime ABI except at an isolated platform-formatting
  boundary;
- no exceptions crossing the boundary.

Lowering declarations and runtime definitions must not duplicate signature
knowledge manually. A single ABI description should generate or validate:

- the C declarations used to compile runtime sources;
- LLVM function declarations used by lowering;
- a symbol/signature audit used by tests;
- ABI documentation.

### 11.3 Visibility

Only functions called by generated code are runtime ABI exports. Internal
algorithms, error-formatting helpers, and implementation globals receive
internal linkage after the runtime module is assembled. This reduces symbol
collision risk and gives the optimizer freedom.

## 12. String representation and ownership

### 12.1 Fixed strings

BUCLE may define the shared physical protocol already used by the generic
fixed-string helper:

```text
u32 length
byte data[capacity + 1]
```

Fixed strings:

- are stored inline;
- own no separate heap allocation;
- are copied by value;
- receive capacity from their static type or an explicit ABI parameter;
- maintain a trailing zero only as an interoperability property;
- are not dynamically reinterpreted as ARC strings.

The common representation does not make PASCALLI and BUCHAR string semantics
identical. Their public operations, errors, indexing rules, and conversions
remain language-owned. Shared byte algorithms may sit behind language-specific
wrappers.

### 12.2 Dynamic strings

Dynamic strings use the single BUCLE ARC instance. The ownership contract is:

- a constructor returns one owned reference;
- a borrowed argument remains owned by its caller;
- retain creates one additional owned reference;
- release consumes one owned reference;
- the final release invokes the registered destructor;
- the allocator and destructor belong to the same program-level runtime;
- backing storage is never freed directly by another language runtime;
- a returned owned reference may cross a program/unit boundary safely.

Until cross-language interoperability is explicitly designed, BUCHAR and
PASCALLI dynamic strings remain distinct ABI types even if they share the BUCLE
ARC header.

### 12.3 Conversion boundary

Fixed-to-dynamic conversion copies `(data, length)` into a new dynamic value.
Dynamic-to-fixed conversion reads `(data, length)`, checks capacity, and copies
the bytes. Neither conversion casts one representation into the other.

This boundary prevents language semantics and ownership from leaking through a
shared memory layout.

## 13. Platform-runtime boundary

Language runtime code may call a deliberately small platform surface:

- allocation and memory operations;
- process termination;
- elementary C formatting and parsing while those remain part of the runtime;
- operating-system file and console services through a platform shim;
- compiler-rt builtins emitted by LLVM code generation.

The longer-term I/O architecture should place OS handles, append state, binary
buffering, and file-position management behind BUCHAR-owned runtime calls.
Generated code should not encode Win32 structures directly. A future Linux or
macOS backend can then replace the platform layer while keeping the BUCHAR I/O
ABI and ownership model.

LLVM intrinsics should replace external functions where they are semantically
exact, especially `memcpy`, `memmove`, and `memset`. This reduces the required
platform surface and allows LLVM to optimize operations with known size and
alignment.

## 14. Installer contents

The first public Windows x64 installer contains:

- `buchar.exe`, the hardcoded cut CLI, and nothing else that compiles;
- `bu_help.exe`, the documentation viewer;
- the private `x86_64-windows-ucrt` sysroot, including the two licence texts
  that are mandatory members of it;
- the BUCHAR standard library, at `languages/buchar/stdlib/`;
- BUCHAR and all third-party licence notices, in `licenses/`;
- the reader's documentation set and the six BUCHAR example bundles;
- the BUCHAR VS Code extension as a `.vsix`, as an optional component;
- optional per-user `PATH` registration.

It does not contain:

- a full LLVM installation;
- `clang-cl.exe`;
- `clang.exe`;
- `lld-link.exe`;
- Visual Studio Build Tools;
- Windows SDK;
- CMake, Ninja, or Python;
- **any redistributable prerequisite**; see section 3.1;
- `bucle.exe`, `pascalli.exe` or `bubas.exe` (`DG-INSTALL-1-A`);
- the HEAPTRC trace runtime: `buchar.exe` exposes no HEAPTRC option, so
  `bucle_heaptrc_rt.lib` is not part of the suite;
- prebuilt external direct-solver provider packs (`DG-INSTALL-1-E`);
- source-tree language manifests for the hardcoded compiler path;
- separately deployed PASCALLI or BUCHAR runtime libraries.

**What this section used to say.** It listed the x64 Visual C++
Redistributable as a prerequisite, which section 3.1 now corrects; it made
documentation and editor support optional, where `DG-INSTALL-1-H` and `-J` make
the documentation a shipped component and the extension the optional one; and
it carried the HEAPTRC runtime as a conditional exception, which the cut CLI's
command set settles outright. Corrected by `BUCHAR/INSTALL-1`.

## 15. Migration plan

### Phase 1: target abstraction

1. Replace host-derived target selection with an explicit target descriptor.
2. Add the Windows x64 UCRT toolchain manifest.
3. Locate the sysroot relative to the compiler executable.
4. Make LLD independent of `%LIB%` and the Visual Studio environment.
5. Establish a portable CPU baseline.
6. Validate a minimal program against an LLVM-MinGW reference link.

### Phase 2: single runtime state

1. Inventory all BUCLE, PASCALLI, and BUCHAR runtime symbols and globals.
2. Define the versioned ABI names and signatures.
3. Change units to emit runtime declarations only.
4. Assemble one runtime module after all program modules are known.
5. Add cross-unit allocation and destruction tests.

This phase should precede broad runtime source conversion because it closes the
ownership hazard independently of implementation language.

### Phase 3: PASCALLI pilot

1. Move PASCALLI runtime algorithms to C17.
2. Compile and embed PASCALLI runtime bitcode.
3. Retain IRBuilder only for program-specific glue.
4. Verify AOT/JIT parity and distribution without a runtime `.lib`.

PASCALLI is the smaller and safer pilot for the package-registration and ABI
machinery.

### Phase 4: shared fixed-string core

1. Freeze the inline fixed-string storage protocol.
2. Move common byte operations to C or intrinsic-based helpers.
3. Preserve language-owned wrapper symbols and diagnostics.
4. Validate capacity failure, conversion, mutation, and boundary cases.

### Phase 5: BUCHAR runtime migration

Migrate in bounded domains:

1. scalar formatting, casts, and errors;
2. dynamic strings and ARC registration;
3. dynamic arrays and lists;
4. sets and sparse structures;
5. numerical helpers;
6. I/O runtime;
7. optional diagnostics.

The existing linear-algebra bitcode already follows the intended implementation
model and can be integrated into the new runtime package mechanism.

### Phase 6: optional portable compiler

Rebuild BUCHAR, LLVM, LLD, and their C++ dependencies consistently with `/MT`.
If import inspection confirms that only Windows system DLLs remain, publish a
portable ZIP without the VC Redistributable prerequisite.

## 16. Validation contract

### 16.1 Clean-machine deployment

Test in Windows Sandbox or a clean virtual machine with:

```bat
set LIB=
set INCLUDE=
set VCToolsInstallDir=
set WindowsSdkDir=
set UniversalCRTSdkDir=
```

Visual Studio, LLVM, Windows SDK, Python, CMake, and Ninja must be absent.

Validate:

- compiler startup and `--help`;
- `.ll`, `.bc`, `.obj`, and `.exe` emission;
- execution of the generated program;
- compiler behaviour with spaces and non-ASCII characters in paths;
- installation and portable relocation of the BUCHAR directory;
- failure diagnostics when the sysroot is missing or corrupt.

`tests/runtime/check_clean_machine.py` performs all of the above. It runs
anywhere, because it relocates the install out of the build tree and cuts
`PATH` to the two Windows system directories, which is what proves the
compiler reaches no host tool by name. The one thing it cannot establish on a
developer machine is that nothing is reached by *absolute* path, so it reports
that as a SKIP; `--clean-machine`, inside Windows Sandbox, turns the SKIP into
an assertion. Its docstring carries the procedure.

### 16.2 Import audit

Use `llvm-readobj --coff-imports` or `llvm-objdump -p` to audit:

- `buchar.exe` imports;
- minimal generated program imports;
- string and collection program imports;
- future I/O program imports.

After the LLVM-MinGW transition, generated programs should not depend on
`VCRUNTIME140.dll`, `VCRUNTIME140_1.dll`, or `MSVCP140.dll`. UCRT API-set and
normal Windows system imports are expected.

`tests/runtime/check_program_target.py` performs this over every compile case
rather than over a chosen few, and states it as an allowlist - a program may
import the `api-ms-win-crt-*` API sets and `kernel32.dll` - so a DLL nobody
thought to forbid fails it too. The same walk audits the CPU baseline, which
this section did not ask for and which needs the same evidence: no emitted
object may contain an instruction outside `x86-64-v3` (DG-TC-B).

### 16.3 Runtime uniqueness

Build multi-unit cases that:

- allocate a string in a unit and release it in the main program;
- allocate in the main program and release in a unit;
- pass nested lists, dynamic arrays, and strings across unit boundaries;
- register several ARC-managed types in different source-order permutations;
- execute the same cases through AOT and JIT;
- confirm that exactly one ARC registry and one language-runtime state exist.

### 16.4 ABI audit

Automated tests shall compare the runtime bitcode exports with the ABI
description. They must reject:

- missing definitions;
- unexpected public symbols;
- signature or calling-convention mismatches;
- wrong integer widths;
- layout-version mismatches;
- accidental C++-mangled exports.

### 16.5 Reproducibility

Linking the same objects with the same toolchain package should produce
equivalent output regardless of:

- whether Visual Studio is installed;
- contents of `%LIB%` and `%INCLUDE%`;
- the current directory;
- unrelated DLLs or libraries on `PATH`.

## 17. Rejected alternatives

### Visual Studio Build Tools prerequisite

This works with the current implementation but installs a large development
environment and makes compiler behaviour depend on external toolset state. It
is acceptable for internal development only.

### Repackaged Microsoft development libraries

Copying selected MSVC and Windows SDK `.lib` files would require little code
change, but couples BUCHAR to Microsoft toolset layout and servicing. Runtime
redistribution rights do not automatically imply permission to redistribute
arbitrary development libraries. The LLVM-MinGW sysroot provides a cleaner,
explicitly distributable toolchain boundary.

### Pure hand-materialized runtime

This preserves single-file deployment but does not scale safely to BUCHAR's
runtime. It remains appropriate only for small program-dependent glue.

### Mandatory external language-runtime library

This improves source-level runtime development but creates another deployment
and versioning dependency and complicates JIT. An optional library generated
from the same C sources remains allowed.

### Freestanding Win32-only runtime

Replacing the CRT with direct `HeapAlloc`, `WriteFile`, `ExitProcess`, custom
formatting, parsing, mathematics, and I/O could eventually minimize external
dependencies. It would also create a substantial operating-system runtime
project and reduce portability. It is not justified while LLVM-MinGW and UCRT
provide a robust target layer.

## 18. Final architectural contract

1. `buchar.exe` contains LLVM code generation, COFF LLD, and embedded runtime
   bitcode packages.
2. The first Windows compiler build uses `/MD`; its installer provides the x64
   VC Redistributable.
3. Generated programs target a private LLVM-MinGW UCRT sysroot, not the host
   Visual Studio environment.
4. Target triple, CPU baseline, startup objects, libraries, and ABI versions
   are explicit toolchain data.
5. BUCLE owns the common ARC and allocation ABI; languages own their semantic
   runtimes.
6. Substantial runtime algorithms are written in C17 and embedded as
   compiler-matched LLVM bitcode.
7. IRBuilder is retained for small program-specific glue.
8. Exactly one runtime module and one ARC state are contributed to each final
   program.
9. Runtime names use versioned C ABI prefixes: `bucle_rt_v1_*`,
   `pascalli_rt_v1_*`, and `buchar_rt_v1_*`.
10. Fixed strings share only a documented storage protocol; dynamic strings
    and collections follow explicit owned/borrowed ARC rules.
11. A separately shipped language-runtime library is optional, never required.
12. Clean-machine and import-table tests are release gates.

## References

- [Microsoft `/MD` and `/MT` runtime selection](https://learn.microsoft.com/en-us/cpp/build/reference/md-mt-ld-use-run-time-library?view=msvc-170)
- [Microsoft Universal CRT deployment](https://learn.microsoft.com/en-us/cpp/windows/universal-crt-deployment?view=msvc-170)
- [Microsoft Visual C++ redistribution](https://learn.microsoft.com/en-us/cpp/windows/redistributing-visual-cpp-files?view=msvc-170)
- [Latest supported Visual C++ Redistributable](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170)
- [MinGW-w64](https://www.mingw-w64.org/)
- [LLVM-MinGW](https://github.com/mstorsjo/llvm-mingw)
