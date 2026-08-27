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
- `-O <0|1|2|3>` - native code-generation optimization level; default `2`.
- `--ast-pass <name>` / `--bir-pass <name>` - repeatable extra passes.
- `--verify-bir` / `--verify-llvm` - verification controls; both default true.
- `--heaptrc` - heap-balance leak check at exit (diagnostic).
- `--fault-alloc <n>` - fail the `n`-th heap allocation (diagnostic); `0` counts without failing.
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

They accept `-O`, extra AST/BIR passes, verification controls, and verbosity,
but never expose `--mode dynamic`.

## Execution behavior

- Existing CLI banners are printed and flushed before program output.
- The generated program executes in the CLI address space. Its `exit(code)`
  terminates that process, and a native crash also terminates it.
- ORC constructors run before `main`; deinitializers run after a normal return.
- The CLI returns the integer status returned by `main`.
- Program arguments are not supported. The current language contract generates
  a zero-argument `i32 main()`.
- `--heaptrc` applies the same diagnostic regime the emitted executable gets:
  the JIT domain's allocators are redirected to the tracking wrappers, and a
  program that still holds a block when `main` returns reports it. A balanced
  program prints nothing.
- `--heaptrc-trace` is not part of the `run` surface. Its leak backtraces need
  the native `bucle_heaptrc_rt` object on a link line, and an in-memory program
  has none.
- `--fault-alloc` applies to the JIT domain exactly as to an emitted
  executable, and unlike `--heaptrc-trace` it needs nothing on a link line. Note
  that an access violation inside the JIT does not surface as a nonzero CLI
  status, so a program that mishandles the injected failure looks like a clean
  exit here; use `bucle compile --emit exe` when the distinction matters.

## Harness execution

The compile harness can use ORC instead of launching the emitted executable:

```text
python tests/harness/test.py run <language> compile \
  --strategy parity --execution jit
```

The harness still performs its ordinary compile/emission observation first, then
uses `bucle run` for runtime stdout, stdin, timeout, and exit-status checks. It
also verifies that the JIT invocation does not change the compile output
inventory. The default remains `--execution exe` for backward compatibility.

A case marked `expect_heap_balance` is additionally executed under `--heaptrc`
in whichever execution mode is selected, so a leak that appears in only one of
them is caught.

## Related commands

- [`compile.md`](compile.md) - emit BIR, LLVM, object, or executable artifacts.
- [`pascalli.md`](pascalli.md) - PASCALLI cut CLI.
- [`bubas.md`](bubas.md) - BUBAS cut CLI.
