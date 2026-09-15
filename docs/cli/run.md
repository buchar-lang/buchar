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
bucle run --language <lang> [options] <file>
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

Examples:

```text
bucle run --language buchar program.bu
bucle run --language pascalli --mode dynamic \
  --syntax languages/pascalli/grammar/pascalli.bgsyn program.pas
```

## Language cut CLIs

The cut CLIs hardcode their language and compilation mode:

```text
buchar run [options] program.bu
pascalli run [options] program.pas
bubas run [options] program.bas
```

They accept `-O`, `--lto[=thin|full]`, extra AST/BIR passes, verification
controls, and verbosity, but never expose `--mode dynamic`. Their `--lto` is the
fused CLI's option, with the same default and rejections. `buchar run` also accepts `-I`/`--module-path`.

## Execution behavior

- Existing CLI banners are printed and flushed before program output.
- The generated program executes in the CLI address space. Its `exit(code)`
  terminates that process, and a native crash also terminates it.
- ORC constructors run before `main`; deinitializers run after a normal return.
- The CLI returns the integer status returned by `main`.
- Program arguments are not supported. The current language contract generates
  a zero-argument `i32 main()`.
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

## Related commands

- [`compile.md`](compile.md) - emit BIR, LLVM, object, or executable artifacts.
- [`pascalli.md`](pascalli.md) - PASCALLI cut CLI.
- [`bubas.md`](bubas.md) - BUBAS cut CLI.
