<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# The LLVM back end

The back end turns BIR, the compiler's own internal representation, into LLVM
IR. LLVM then optimises it and generates machine code, and a linker built into
the compiler produces a Windows executable. Nothing in the back end knows which
language it is compiling. Language rules have been applied by the time a
program reaches BIR, so the back end only has to realise what BIR says.

The compiler is built against LLVM 22 and embeds it: optimiser, code
generator, JIT and linker are all part of the one compiler executable.
`buchar version` reports the exact LLVM version.

## From BIR to LLVM IR

BIR is already machine-shaped. It uses SSA form, with phi nodes, branches,
address arithmetic and memory operations, and it uses the target's data layout.
So most BIR instructions map directly onto LLVM instructions. The translation
adds nothing of its own:

- **Arithmetic is plain.** Integer arithmetic carries no assumption that it
  never overflows, and floating-point arithmetic carries no fast-math flags,
  so LLVM may not reassociate or contract a computation the program did not
  write. The C parts of the runtime are compiled under the same two rules.
- **Pure functions are marked pure.** A language can declare a runtime
  function free of side effects. Such a function is marked as reading and
  writing no memory, always returning, and never unwinding. With all three
  attributes LLVM's standard passes may merge repeated calls with equal
  arguments, such as two evaluations of the same mathematical function.
- **Reference counting is a call.** BIR's retain and release instructions
  become calls to two small runtime functions. The count sits in a 16-byte
  header in front of each object. When it reaches zero, the object's type
  supplies a destructor, if it has one, to release what the object owns, and
  then the memory is freed.

The LLVM module is verified before and after optimisation. Both checks are on
by default. `--emit ll` and `--emit bc` show the optimised module as text or
bitcode, and `--emit obj` and `--emit exe` carry it on to machine code.

## Optimisation

The optimiser is LLVM's new pass manager running its standard per-module
pipelines for `-O 1`, `-O 2` and `-O 3`. `-O 0` skips the optimiser entirely.
The default is `-O 2`.

- **Tuned for AVX2.** Programs are compiled for the `x86-64-v3` level of the
  x86-64 architecture, which includes AVX2 and FMA. Every processor of that
  level runs them.
- **Vectorised.** From `-O 2`, loop vectorisation and SLP vectorisation, which
  packs independent scalar operations into vector instructions, are switched
  on explicitly.
- **Bounds checks hoisted out of loops.** From `-O 2`, LLVM's inductive
  range-check elimination runs too. It splits a loop so that the checks on an
  index that steps through a range are made once rather than on every
  iteration.

## A runtime the optimiser can see

Most of what a program calls - strings, collections, linear algebra, file
input and output, reference counting - is the runtime's. It comes in two
kinds:

- **runtime parts written in C**, compiled to LLVM bitcode when the compiler
  is built and carried inside it;
- **runtime functions built directly as LLVM IR** by the compiler.

The compiler treats them alike, function by function. Each program has
exactly one runtime module, which holds the only definition of every runtime
function it uses and all runtime state, so a global counter or buffer has one
owner however many modules the program has.

From `-O 1`, each of the program's modules also receives a copy of the runtime
functions it calls, marked `available_externally`. LLVM may inline such a
copy, but must not emit it, so a small runtime function disappears into the
loop that calls it, while the real definition stays in the runtime module.
The copies declare runtime state and never define it.

## Whole-program optimisation

`--lto` makes the program's modules - the main program, every imported module
and the runtime - into one optimisation unit at link time. Bare `--lto` means
ThinLTO, which optimises the modules in parallel with summaries of each other.
`--lto=full` merges them into one first. Each module is then written as
bitcode, and the linker runs the link-time pipeline.

The linker is LLD, linked into the compiler as a library and called in the
compiler's own process. No external linker, assembler or C compiler is
involved.

## A self-contained Windows toolchain

Programs target 64-bit Windows with the MinGW-w64 conventions and the Universal
C Runtime. This is the one target the compiler generates programs for.

The compiler carries what a link needs: a private MinGW-UCRT sysroot of about
4 MB holding the start-up code and import libraries, beside its own executable.
An installed compiler therefore needs no Visual Studio, no MinGW installation
and no SDK.

A compiled program imports only the Universal C Runtime, which is part of
Windows itself, and KERNEL32. A program that uses network sockets imports
Winsock as well.

## Audited output

Scripts in the compiler's test suite check what it produces:

- **the import table** - no DLL outside the list above;
- **the instruction baseline** - no instruction beyond the `x86-64-v3` level
  in a compiled program, so it runs on every machine of that level;
- **the runtime ABI** - every runtime function a program calls is described,
  and its signature agrees with the description;
- **reproducible paths** - no binary records the directory it was built in.

## What it does not do

The code the compiler generates carries no type-based alias metadata and no
debug information. A compiled program can be inspected with a debugger at the
machine-code level only.
