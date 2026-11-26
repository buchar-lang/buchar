<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# LLVM-MinGW Toolchain Setup

How to put the LLVM-MinGW UCRT toolchain on a development machine, and how to
prove it works before relying on it. This is a **machine setup** record, not a
build step. `CMakeLists.txt` stages the target sysroot from
`BUCLE_TARGET_SYSROOT_SOURCE`, which the checked-in presets set to the
self-built SDK named by the environment variable `BUCLE_LLVM_MINGW_ROOT`
([Building the LLVM-MinGW SDK the presets use](../../howto/build_the_llvm_mingw_sdk.md));
this downloaded package can stand in for it through `CMakeUserPresets.json`.
Without either, the compiler builds, but `--emit exe` fails.

Related references:

* [The program target is decoupled from the host toolchain](../../decisions/build.md#the-program-target-is-decoupled-from-the-host-toolchain) —
  what is built on top, as the four resolved DG-TC gates;
  `docs/references/development/logs/bucle-toolchain.md` carries the
  `BUCLE/TOOLCHAIN` record itself

## What this toolchain is for, and what it is not

BUCHAR needs LLVM-MinGW for its **sysroot** — startup objects, MinGW-w64 UCRT
support libraries, Windows import libraries, and compiler-rt builtins — so that
the LLD already embedded in `buchar.exe` can link a program without Visual
Studio or the Windows SDK on the user's machine.

It is **not** a second compiler. BUCHAR-generated code is C-ABI and compiles
nothing at program-build time, so `clang.exe` and `lld-link.exe` from this
package are used only for reference and verification, never shipped.

The version skew is deliberate and harmless. The package ships clang 22.1.8
while the compiler is built against LLVM 23: the runtime fragments are compiled
to bitcode by the **host** clang (`E:\Code\llvm-install`) at compiler build
time, and only the sysroot's native `.o` and `.a` files come from this package.
Nothing crosses an LLVM version boundary as bitcode.

## The version in use

| Field | Value |
| --- | --- |
| Release | `20260616` |
| Asset | `llvm-mingw-20260616-ucrt-x86_64.zip` |
| Size | 187 504 083 bytes (178.8 MiB) |
| SHA-256 | `b9b68a4d276e16fa25802aaba458e4638f64b3884c290aaccdc2d87083b6ca35` |
| Clang | 22.1.8, default target `x86_64-w64-windows-gnu` |
| Installed at | `E:\Code\llvm-mingw` |
| Installed size | 727 MB |

Pick the **`ucrt`** asset, not `msvcrt`. The whole point is that generated
programs import the UCRT API sets rather than a VC redistributable.

## Install

Run in PowerShell. Every path is absolute on purpose — see the traps below.

```powershell
$ver  = '20260616'
$zip  = "llvm-mingw-$ver-ucrt-x86_64.zip"
$url  = "https://github.com/mstorsjo/llvm-mingw/releases/download/$ver/$zip"
$dl   = "$env:TEMP\$zip"
$root = 'E:\Code'

# 1. Download. The ProgressPreference line is not cosmetic: without it
#    Invoke-WebRequest on Windows PowerShell 5.1 renders a progress bar per
#    chunk and a 179 MB download takes many minutes instead of about one.
$ProgressPreference = 'SilentlyContinue'
Invoke-WebRequest -Uri $url -OutFile $dl

# 2. Verify before extracting.
(Get-FileHash -Algorithm SHA256 $dl).Hash
# expect B9B68A4D276E16FA25802AABA458E4638F64B3884C290AACCDC2D87083B6CA35

# 3. Extract. Expand-Archive works but is slow for this archive's 9736
#    entries; the .NET call takes about ten seconds.
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::ExtractToDirectory($dl, $root)

# 4. The archive has one root directory named after the release. Rename it so
#    the path does not carry a version, which every later reference assumes.
Rename-Item "$root\llvm-mingw-$ver-ucrt-x86_64" 'llvm-mingw'
```

Nothing is added to `PATH` and no environment variable is set. The toolchain is
referenced by absolute path, which is what keeps it from interfering with the
host `clang-cl` build.

### Traps

* **`ExtractToDirectory` needs absolute paths.** .NET resolves a relative path
  against the process working directory, which is not PowerShell's current
  location. A relative path silently extracts somewhere unexpected.
* **`ExtractToDirectory` fails if the destination subdirectory already exists.**
  Delete a previous `E:\Code\llvm-mingw-<ver>-ucrt-x86_64` first.
* **Do not extract into `E:\Code\llvm-mingw` directly.** The archive already
  contains its own root directory, so you would get
  `llvm-mingw\llvm-mingw-<ver>-ucrt-x86_64\`.
* **`Rename-Item` fails if `E:\Code\llvm-mingw` exists**, even empty. Remove it
  first.

## Verify

Four checks, in increasing strength. Run at least the first two on a new
machine; the last two only matter if you are debugging the link recipe.

### 1. The toolchain answers

```powershell
E:\Code\llvm-mingw\bin\clang.exe --version
```

Expect `clang version 22.1.8` and `Target: x86_64-w64-windows-gnu`.

### 2. A trivial C program links and imports only UCRT

```powershell
'int main(void){return 0;}' | Set-Content -Encoding ascii $env:TEMP\t.c
E:\Code\llvm-mingw\bin\clang.exe --target=x86_64-w64-windows-gnu `
    $env:TEMP\t.c -o $env:TEMP\t.exe
E:\Code\llvm-install\release\bin\llvm-objdump.exe -p $env:TEMP\t.exe `
    | Select-String 'DLL Name'
```

Expect `api-ms-win-crt-*` API sets and `KERNEL32.dll`, and **no**
`VCRUNTIME140.dll`. That absence is the property the whole deployment plan
rests on.

### 3. Re-derive the link recipe

The recipe the compiler will eventually reproduce is whatever the reference
driver emits. Ask it rather than transcribing it:

```powershell
E:\Code\llvm-mingw\bin\clang.exe --target=x86_64-w64-windows-gnu `
    -### $env:TEMP\t.c -o $env:TEMP\t.exe
```

The second line of output is the `ld.lld` invocation: startup objects, library
search paths, the library list and its deliberate repetition, and the
compiler-rt builtins archive. The recipe is not transcribed anywhere in these
documents: `linkObjects()` in `src/compiler/backend/llvm/pipeline.cpp` builds it
from the sysroot's own `toolchain.json`, which is where a reader should check
it. Re-derive rather than trust a transcription if the release changes.

### 4. Link a real BUCHAR program through the sysroot

This is the check that proves the sysroot serves BUCHAR specifically, and it
needs no compiler change — emit the objects normally and link them by hand.

```powershell
$MG = 'E:\Code\llvm-mingw'
$B  = 'out\build\clang-release-dev-win\bin\Release\bucle.exe'
$C  = 'tests\buchar\cases\compile\t308_set_string_key'

& $B compile --language buchar "$C\main.bu" --emit exe --output-dir local\mingw

# The MSVC-target backend emits this marker for any module using floating
# point and the GNU CRT does not define it. It disappears once the emission
# triple becomes x86_64-w64-windows-gnu; until then, supply it.
'int _fltused = 0x9875;' | Set-Content -Encoding ascii local\mingw\fltused.c
& "$MG\bin\clang.exe" --target=x86_64-w64-windows-gnu -c `
    local\mingw\fltused.c -o local\mingw\fltused.o

& "$MG\bin\ld.lld.exe" -m i386pep -Bdynamic -o local\mingw\mingw.exe `
    "$MG\x86_64-w64-mingw32\lib\crt2.o" `
    "$MG\x86_64-w64-mingw32\lib\crtbegin.o" `
    "-L$MG\x86_64-w64-mingw32\lib" "-L$MG\lib" "-L$MG\lib\clang\22\lib\windows" `
    local\mingw\main.obj local\mingw\program_runtime.obj local\mingw\fltused.o `
    -lmingw32 "$MG\lib\clang\22\lib\windows\libclang_rt.builtins-x86_64.a" `
    -lunwind -lmoldname -lmingwex -lmsvcrt `
    -ladvapi32 -lshell32 -luser32 -lkernel32 `
    -lmingw32 "$MG\lib\clang\22\lib\windows\libclang_rt.builtins-x86_64.a" `
    -lunwind -lmoldname -lmingwex -lmsvcrt -lkernel32 `
    "$MG\x86_64-w64-mingw32\lib\crtend.o"

.\local\mingw\mingw.exe
```

The output must match `.\local\mingw\main.exe` — the MSVC-linked build of the
same program — byte for byte. It did for `t846_map_into_family`,
`t308_set_string_key` and `t253_list_insert_remove` on 2026-08-23, which is
kernels, ARC strings and ARC collections respectively.

Two details in that command are easy to get wrong. The library list is
**repeated**: GNU-flavour archive resolution is single-pass and the two groups
are how the circular dependency between `mingwex` and `msvcrt` is closed.
And `-lmsvcrt` is correct in a UCRT build — in llvm-mingw's UCRT configuration
`libmsvcrt.a` imports from the UCRT API sets, which check 2 confirms.

## What actually ships

Of the 727 MB installed, the sysroot BUCHAR would distribute is thirteen files
and 4.3 MB:

| Piece | Files |
| --- | --- |
| startup objects | `crt2.o`, `crtbegin.o`, `crtend.o` |
| MinGW-w64 support | `libmingw32.a`, `libmingwex.a`, `libmoldname.a`, `libunwind.a` |
| CRT import | `libmsvcrt.a` |
| Windows imports | `libkernel32.a`, `libadvapi32.a`, `libshell32.a`, `libuser32.a` |
| builtins | `libclang_rt.builtins-x86_64.a` |

All under `E:\Code\llvm-mingw\x86_64-w64-mingw32\lib\` except the builtins
archive, which is under `E:\Code\llvm-mingw\lib\clang\22\lib\windows\`. Note the
`22` in that path is the clang major version and moves with the release, which
is one reason the sysroot is repackaged into a flat layout rather than
referenced in place.

Licence texts for LLVM, LLVM-MinGW and MinGW-w64 come from
`E:\Code\llvm-mingw\LICENSE.TXT` and ship with the sysroot.

## Uninstall

Delete `E:\Code\llvm-mingw`. Nothing else on the machine refers to it.
