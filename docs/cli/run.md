<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `run` - In-memory program execution

`run` compiles exactly one source program through the normal BUCLE pipeline and
executes its generated `i32 main()` in the current CLI process through LLVM
ORC/LLJIT:

```text
source -> AST -> semantics -> BIR -> LLVM IR -> ORC machine code -> main()
```

No `.ll`, `.bc`, `.obj`, or `.exe` compile artifact is written by `run`.
Imported units are discovered and compiled automatically, then added with the
main module to one JIT symbol domain.

## Fused CLI

```text
bucle run --language <lang> [options] <file> [-- <program arguments>...]
```

Options:

- `--language <lang>` - required compiled-in language provider.
- `--mode <hardcoded|dynamic>` - compilation mode; default `hardcoded`.
- `--syntax <file>` - required grammar in dynamic mode.
- `-L, --languages-dir <dir>` - language-manifest root.
- `-I, --module-path <dir>` - module search root, repeatable and in order; see
  [Module search roots](compile.md#module-search-roots).
- `-O <0|1|2|3>` - native code-generation optimization level; default `2`.
- `--ast-pass <name>` / `--bir-pass <name>` - repeatable extra passes.
- `--verify-bir` / `--verify-llvm` - verification controls; both default true.
- `--heaptrc` - heap-hygiene check at exit: leaks and ARC over-releases (diagnostic).
- `--fault-alloc <n>` - fail the `n`-th heap allocation (diagnostic); `0` counts without failing. `BUCLE_FAULT_ALLOC`, when present, supplies the run-time injection point after compilation.
- `--lto[=thin|full]` - optimize the whole program as one module: the main module, every unit, and the runtime are linked into one before the optimizer runs, so the run sees the same whole program an `--lto` executable does. `thin` and `full` behave identically here. Rejected together with `--heaptrc` or `--fault-alloc`.
- `--verbosity <0|1|2>` - frontend verbosity.
- `-- <arguments>...` - everything after the first `--` is the program's own
  command line: it is not read as options, and the program receives it as its
  arguments 1..n. See [Program arguments](#program-arguments).

Examples:

```text
bucle run --language buchar program.bu
bucle run --language buchar program.bu -- alpha "two words"
bucle run --language pascalli --mode dynamic \
  --syntax languages/pascalli/grammar/pascalli.bgsyn program.pas
```

## Language cut CLIs

The cut CLIs hardcode their language and compilation mode:

```text
buchar run [options] program.bu [-- <program arguments>...]
pascalli run [options] program.pas [-- <program arguments>...]
bubas run [options] program.bas [-- <program arguments>...]
```

They accept `-O`, `--lto[=thin|full]`, extra AST/BIR passes, verification
controls, verbosity, and `--` program arguments, but never expose `--mode dynamic`. Their `--lto` is the
fused CLI's option, with the same default and rejections. `buchar run` also accepts `-I`/`--module-path`.

## Execution behavior

- Existing CLI banners are printed and flushed before program output.
- The generated program executes in the CLI address space. Its `exit(code)`
  terminates that process, and a native crash also terminates it.
- ORC constructors run before `main`; deinitializers run after a normal return.
- The CLI returns the integer status returned by `main`.
- Program arguments reach the program as they reach an emitted executable; see
  [Program arguments](#program-arguments).
- `--heaptrc` applies the same diagnostic regime the emitted executable gets:
  the JIT domain's allocators are redirected to the tracking wrappers, ARC
  blocks are quarantined rather than returned to the CRT, and a program that
  still holds a block when `main` returns - or that releases one it had already
  released - reports it. Both findings are synthesized IR rather than a linked
  object, which is why they hold here and not only in an emitted executable.
- Either regime opens its report with one unconditional
  `HEAPTRC-CENSUS: allocs=.. frees=.. live=..` line, so a program that balanced
  is distinguishable from one that never touched the heap. A clean program
  prints that line and nothing else; every finding carries the `HEAPTRC:`
  prefix, which the census deliberately does not wear.
- `--heaptrc-trace` is not part of the `run` surface. Its leak backtraces need
  the native `bucle_heaptrc_rt` object on a link line, and an in-memory program
  has none.
- `--fault-alloc` applies to the JIT domain exactly as to an emitted
  executable, and unlike `--heaptrc-trace` it needs nothing on a link line. An
  access violation in JIT-compiled code is an unhandled exception on the CLI's
  own thread, so it terminates `bucle run` with that status - `0xc0000005`, the
  same value the emitted executable exits with. Measured over the first eight
  injection points of `t649_linalg_sparse_ops`, the two agree at every one.

## Program arguments

A compiled program reads its arguments through its language's builtins -
BUCHAR `argc()`/`argv(i)`, PASCALLI `ParamCount`/`ParamStr(i)`, BUBAS
`COMMANDCOUNT`/`COMMAND$(i)` - and gets the same answer from `run` as from an
emitted executable. The runtime does not use the C runtime's `argv`: it reads
the process's wide command line and splits it with the Windows C runtime's
quoting rules, converting each argument to UTF-8.

Under `run` the process is the compiler, so `run` composes a command line from
`<file>` and the arguments after `--`, quoted by those same rules, and the
program reads that one instead of the compiler's. Argument 0 therefore differs
by design: it is the source file's path under `run` and the executable's path
when the emitted program is started directly. Arguments 1..n are identical.
An argument that is not valid UTF-8 is refused before the program runs.

## Harness execution

The compile harness can use ORC instead of launching the emitted executable:

```text
python tests/harness/test.py run <language> compile \
  --strategy parity --execution jit --build dev
```

The harness still performs its ordinary compile/emission observation first, then
uses `bucle run` for runtime stdout, stdin, timeout, and exit-status checks. It
also verifies that the JIT invocation does not change the compile output
inventory. The default remains `--execution exe` for backward compatibility.

A case marked `expect_heap_balance` is additionally executed under `--heaptrc`
in whichever execution mode is selected, so a leak or an over-release that
appears in only one of them is caught. The census line is what the lane reads to
tell a balanced case from one that allocates nothing and so proves nothing.

A case directory may carry `args.json`, a JSON array of strings. Every execution
lane passes it as the program's arguments - the emitted executable directly, and
`bucle run` after `--` - including the heap-balance probe and the
allocation-fault sweep. Without the file a case runs with no arguments.

## Related commands

- [`compile.md`](compile.md) - emit BIR, LLVM, object, or executable artifacts.
- [`pascalli.md`](pascalli.md) - PASCALLI cut CLI.
- [`bubas.md`](bubas.md) - BUBAS cut CLI.
