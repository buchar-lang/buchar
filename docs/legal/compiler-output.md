<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The compiler-output policy

What a program compiled by BUCHAR contains, what its author owes as a result,
and how that list was established and is kept true.

The operative texts are `NOTICE-COMPILED-PROGRAM.txt`, which ships beside the
compiler and is written to be copied into a user's own distribution, and
`NOTICE`, which covers a redistributed compiler binary. This page is the
explanation behind them. Nothing here is a legal opinion; the wording of the
grant, the exception and this statement should be reviewed by a qualified
person before release.

## The policy in one paragraph

A program you compile with BUCHAR is yours, under any licence you choose,
including a proprietary one and including the GPLv2. It carries no
attribution obligation from this project and none from the LLVM Project. It
does carry one obligation from the mingw-w64 project, whose C runtime is
statically linked into it, and mingw-w64 supplies a single file that
discharges it.

## Why the project's own licence cannot reach your program

This compiler embeds runtime code in every program it builds. Under a plain
Apache-2.0 that would be a problem twice over: section 4's attribution
conditions would travel into the user's binary, and Apache-2.0 conflicts with
the GPLv2, so a GPLv2 program could not be built with this compiler at all.

The SPDX-registered `LLVM-exception` answers both, and this project adopted
it verbatim rather than drafting one. Its operative text names no project:

* the first paragraph waives sections 4(a), 4(b) and 4(d) for portions
  embedded into object form *as a result of compiling* — which is exactly and
  only this case;
* the second waives the sections a court finds to conflict with the GPLv2,
  for a combined work.

The same words already govern the LLVM and compiler-rt code that is inside the
program anyway, so the user's binary is under one consistent rule rather than
two.

## The asymmetry worth knowing

The exception covers compiling. It does not cover linking a library into an
application.

So the compiler's *output* is unencumbered, while the compiler *executable* —
which links LLVM, LLD, libc++, libunwind and compiler-rt as ordinary
libraries — is subject to Apache-2.0 section 4 in full, for the LLVM Project's
code and for this project's alike. That is why there are two notices and not
one, and why the stricter of the two is the one about our own binary.

## What is actually in a compiled program

Fixed by the compiler's packaged target directory
(`lib/targets/x86_64-windows-ucrt/` in the installation, taken from the
LLVM-MinGW UCRT toolchain when the compiler was built) and by the
`defaultLibs` list in the `toolchain.json` beside it. It does not vary with the machine that runs the
compiler.

| Inside the program | Origin | Terms | Obligation on the program's author |
| --- | --- | --- | --- |
| the compiled user code | the user | the user's | — |
| the BUCHAR/BUCLE runtime module | this project | Apache-2.0 WITH LLVM-exception | none — waived by the exception |
| its elementary functions, inside that module | LLVM Project (LLVM libc, vendored at `third_party/llvm-libc`) | Apache-2.0 WITH LLVM-exception | none — waived by the exception |
| `libclang_rt.builtins-x86_64.a`, `libunwind.a` | LLVM Project | Apache-2.0 WITH LLVM-exception | none — waived by the exception |
| `crt2.o`, `crtbegin.o`, `crtend.o`, `libmingw32.a`, `libmingwex.a`, `libmoldname.a` | mingw-w64 | ZPL-2.1, plus public-domain, BSD and MIT parts the notice names | **reproduce the notice with the binary** |
| `libmsvcrt.a`, `libkernel32.a`, `libadvapi32.a`, `libshell32.a`, `libuser32.a` | mingw-w64 import stubs | same notice | covered by the same file |

The import stubs bind the program to Microsoft's Universal CRT and the Win32
API at load time. No Microsoft code is inside the executable and none is
redistributed.

The elementary functions - `sin`, `exp`, `pow` and the rest - are not among
what the program takes from the Universal CRT. Since `BUCLE/RUNTIME-15-LIBM`
they are LLVM libc's, compiled into the runtime module, so the program computes
the same values on every machine whatever `ucrtbase.dll` it finds. They change
nothing above: their licence is the runtime's own, and the exception waives the
same conditions for them.

An external direct-solver provider is a DLL loaded at run time, not a part of
the program. Its terms are its own; see
[`../howto/enable_external_direct_solvers.md`](../howto/enable_external_direct_solvers.md)
and the notices under `providers/superlu/licenses/`.

## Discharging the one obligation

mingw-w64 wrote the answer into its own notice file:

> if you create binary packages of your software with MinGW-w64, you can
> simply copy `COPYING.MinGW-w64-runtime.txt` into your package to fulfill the
> license requirements of the MinGW runtime.

That file ships with the compiler at
`lib/targets/x86_64-windows-ucrt/COPYING.MinGW-w64-runtime.txt`. Copying it
beside the executable, into an installer, or into a source distribution is
the whole requirement.

`COPYING.MinGW-w64.txt` — which applies to mingw-w64 itself rather than to
binaries built with it — and the notices for `winpthreads` and
`winstorecompat` are not staged, because nothing in that list is linked here.

## How this list was established, and one correction

The list was read from the built compiler and the files it links into a
program, not from the build recipe. The compiler executable imports Windows
system DLLs only, which is what makes the static-link claim a measurement, and
the program list is exactly what the target directory holds and its
`toolchain.json` names.

One earlier statement did not survive that check. It recorded that
mingw-w64's own terms were not present in the toolchain and lived only in the
mingw-w64 source tree. They are present in the LLVM-MinGW installation, so the
right file is copied from there into the target directory every time the
compiler is built, as a required part of it rather than on a best-effort basis.

## What keeps this true

Three mechanisms, in the order they fire:

1. **The compiler cannot be built without its notices.** `LICENSE.TXT` and
   `COPYING.MinGW-w64-runtime.txt` are required members of the target
   directory. A toolchain missing either yields no target directory at all,
   and `--emit exe` then fails with a diagnostic, the same as for a missing
   start-up file.
2. **A check reads the files, not the intent.** The project's test suite walks
   the target directory and the installation's `licenses/` directory, and
   fails if a file is named by no notice, if a notice names a file that is not
   there, or if a licence text an SPDX tag refers to is absent.
3. **The compiler can state it.** `buchar licence` prints the summary and
   reports whether each named file is present beside the running executable.

## See also

* `NOTICE` — what a redistributed compiler binary contains
* `NOTICE-COMPILED-PROGRAM.txt` — the file a user copies into their own package
* `COPYRIGHT` — who holds what, and which licence governs which directory
* [`../cli/licence.md`](../cli/licence.md) — the `licence` command
