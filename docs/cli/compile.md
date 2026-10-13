<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bucle compile` - Compilation driver

Compile one or more source files through the BUCLE pipeline:

```text
AST -> semantic passes -> BIR -> LLVM IR -> artifact
```

Depending on `--emit`, the command can stop at BIR, or continue to LLVM-based emission of `.ll`, `.bc`, `.obj`, or `.exe`.

## Usage

```bash
bucle compile [options] <files>...
```

## Options

* `--language <lang>` - language name. Required in practice for selecting the frontend in shared `bucle` mode.
* `--mode <dynamic|hardcoded>` - compile through the dynamic grammar-driven frontend or a compiled-in hardcoded provider. Default: `hardcoded`.
* `--syntax <file>` - syntax grammar file for dynamic mode.
* `-L, --languages-dir <dir>` - root directory that contains language folders and manifests.
* `-I, --module-path <dir>` - module search root, repeatable; roots are tried in command-line order. One occurrence may also carry a list separated by the platform path separator (`;` on Windows, `:` elsewhere). See [Module search roots](#module-search-roots).
* `--syntax-check` - stop after syntax checking.
* `--emit <bir|ll|bc|obj|exe>` - output artifact kind. Default: `ll`.
* `-O <0|1|2|3>` - optimization level. Default: `2`.
* `--lto[=thin|full]` - link-time optimization of a program: `--emit exe` only. Bare `--lto` selects ThinLTO. Every program object - the main module, each unit, and `program_runtime.obj` - is written as pre-link bitcode under its usual `.obj` name, with the program CPU recorded on each function, and the linker optimizes the whole program at `-O`. It inlines across units, which the default build does not. Rejected together with `--heaptrc`, `--heaptrc-trace`, or `--fault-alloc`, because link-time optimization may remove allocations those diagnostics count, and with any other `--emit` value. See [Program builds and the runtime](#program-builds-and-the-runtime).
* `-o, --output-dir <dir>` - output directory for emitted artifacts.
* `--unit-cache-dir <dir>` - opt into a content-addressed cache for imported-unit objects. The importing program's module resolution and semantic scope injection, its main module, the program-wide runtime-requirement union, and final linking still run normally. A hit restores the dependency object and its previously collected runtime requirements, skipping that unit's separate compilation. Entries are keyed by source contents, compiler and target identity, optimization/pass settings, verification settings, and diagnostic instrumentation.
* `--ast-pass <name>` - AST pass, repeatable, applied in order.
* `--bir-pass <name>` - BIR pass, repeatable, applied in order.
* `--print-ast` - print AST before lowering.
* `--print-flattened` - flatten sequence chains in AST printing. Default: `true`.
* `--print-sem` - print semantic tables after semantic analysis and before AST -> BIR lowering.
* `--print-bir` - print BIR after AST -> BIR lowering.
* `--verify-bir` - verify BIR before LLVM lowering. Default: `true`.
* `--verify-llvm` - verify LLVM IR before emission. Default: `true`.
* `--log-lexer-engine` - enable lexer-engine logging in dynamic mode.
* `--log-ast-engine` - log AST engine activity in dynamic mode.
* `--fault-alloc <n>` - diagnostic allocation fault injection: make the `n`-th heap allocation, and only that one, fail. `0` installs the counting wrappers and reports the program's total allocation count without failing any; omitted, the regime is absent and emission is unchanged. An instrumented executable reads `BUCLE_FAULT_ALLOC` once at startup; when present, that value replaces `n`, so the same executable can be rerun at multiple injection points without recompilation.
* `--verbosity <0|1|2>` - frontend verbosity. Default: `0`.
* `-h, --help` - show help.

## Behavior

### Hardcoded mode

`--mode=hardcoded` uses a compiled-in language provider:

1. initialize the selected language control panel
2. parse source into AST
3. run native C++ semantic passes
4. lower AST to BIR
5. verify / print / transform BIR
6. lower BIR to LLVM IR
7. materialize the built-in runtime layer
8. emit the requested artifact

This is the normal path for compiled frontends such as `pascalli`.

### Dynamic mode

`--mode=dynamic` first compiles the grammar and builds a runtime `CodeParser`, then resolves the semantic package from the selected language manifest and interprets it over the AST:

1. syntax grammar -> grammar IR
2. dynamic `CodeParser`
3. source -> AST
4. `manifest.json -> sem.main -> SemanticPackage`
5. dynamic semantic interpretation
6. BIR
7. LLVM
8. emission

## Module search roots

An imported module is looked for beside the importing file first, then under
each of these, highest precedence first:

| # | Source | Kind |
| --- | --- | --- |
| 1 | `-I` / `--module-path` occurrences, in order | module root |
| 2 | `BUCLE_MODULE_PATH` entries, in list order | module root |
| 3 | `--languages-dir`, if given | languages directory |
| 4 | `<compiler executable directory>/languages` | languages directory |
| 5 | `<working directory>/languages` | languages directory |

A module root is a directory that holds module paths directly - for BUCHAR, one
that contains `math/` or `physics/`. A languages directory holds language
folders, and each language completes it with its own library subpath; BUCHAR's
is `buchar/stdlib`. The first root holding the module wins. When none does,
`module not found` lists every directory tried, in order.

```powershell
bucle compile --language buchar -I local/mylib -I vendor/theirlib main.bu
bucle compile --language buchar -I "local/mylib;vendor/theirlib" main.bu
$env:BUCLE_MODULE_PATH = "local/mylib;vendor/theirlib"
```

A root path containing a comma cannot be passed through `-I`: the option parser
splits every repeatable value on `,`, so it silently becomes two roots. Put such
a root in `BUCLE_MODULE_PATH`, which is split on the path separator only.

## Program builds and the runtime

`--emit exe` builds a program: the main module, one module per used unit, and
one `program_runtime.obj` that holds the only definition of every runtime
function and of all runtime state.

Above `-O 0`, each program module also carries an inlinable copy of the runtime
bodies it calls. The optimizer inlines what is profitable - element access in a
collection loop becomes a bounds check and a load instead of a call - and the
copy itself is never emitted as a definition, so the runtime object stays the
single owner. At `-O 0` nothing inlines and no copy is made.

`--lto[=thin|full]` goes further. Every program object is bitcode, and the
linker optimizes the whole program at once: a function exported by a unit can
inline into the loop that calls it, and program-wide values that no other
object can see become private. `thin` runs ThinLTO, which optimizes modules in
parallel; `full` merges the program into one module first. The two favour
different programs, so neither is uniformly faster.

`bucle run --lto` merges the program's modules into one before optimizing, the
in-memory counterpart of an `--lto` executable.

The language cut CLIs expose the same option on `compile` and `run`
(`buchar compile --emit exe --lto`, `pascalli run --lto=full`, ...), with the
same default and rejections.

## Emission kinds

* `bir` - textual BIR dump written to a `.bir` file
* `ll` - textual LLVM IR
* `bc` - LLVM bitcode
* `obj` - object file
* `exe` - linked executable

On Windows, executable emission currently links through LLVM/LLD and the CRT-based console runtime path.

An executable build writes no object until its main module and every imported
unit have compiled. A unit that fails in its own pipeline fails the build with
exit code 4 and leaves none of the program's objects behind - not the
importer's, and not one compiled or restored from `--unit-cache-dir` before it.

For executable builds with imported units, `--unit-cache-dir` stores immutable
dependency-object entries below the named directory. Concurrent compilers may
compute the same miss, but publish complete object-and-metadata entries
atomically. Omitting the option creates no cache state. Cache invalidation is
content-addressed: changing a unit or transitive unit, compiler executable,
target/CPU, optimization/pass setting, `--heaptrc`, `--heaptrc-trace`, or
`--fault-alloc` selects a different entry rather than rewriting an old one.
The compiler executable is identified from the running file's stable filesystem
identity, size, and last-write value; the compiler does not re-hash its own
binary on every short-lived compile.

## Current lowering notes

For the current Pascalli implementation:

* semantic passes build scopes, collect declarations, resolve names, resolve builtins, and resolve basic types
* `--print-sem` dumps the semantic context after the full semantic pass pipeline
* lowering is semantic-aware for identifiers, assignments, and typed `write/writeln`
* the built-in output runtime is materialized from a dedicated runtime layer

### Module resolution (`uses` clause) — hardcoded mode only

When a Pascalli program contains a `uses` clause (e.g. `uses Foo, Bar;`), the
`ModuleResolutionPass` runs as the first semantic pass and resolves each named
unit from the **same directory** as the compiled source file.

```bash
# Directory layout required:
#   src/mylib.pas   ← unit
#   src/main.pas    ← uses mylib;
pascalli compile src/main.pas --emit obj
```

The pass parses each unit file, extracts its top-level declarations as external
symbols (`isExternal = true`), and makes them visible in the caller's scope.
External procedure/function symbols appear as declaration-only stubs (no body)
in the BIR and as `declare` directives in LLVM IR.

**Dynamic mode does not support the `uses` clause.** The dynamic semantic
interpreter has no equivalent of `ModuleResolutionPass`, so programs with a
`uses` clause must be compiled with `--mode hardcoded`.

## Examples

```bash
# Compile a hardcoded Pascalli source directly to an executable
bucle compile --language pascalli --mode hardcoded --emit exe -o out/ir file.pas

# Print AST and BIR while compiling
bucle compile --language pascalli --mode hardcoded --print-ast --print-bir --emit exe file.pas

# Emit only textual BIR
bucle compile --language pascalli --mode hardcoded --emit bir -o out/ir file.pas

# Dynamic mode from a grammar file
bucle compile --language pascalli --mode dynamic \
  --syntax languages/pascalli/grammar/pascalli.bgsyn \
  --languages-dir languages \
  --emit exe file.pas
```

## Related commands

* [`run.md`](./run.md) - compile one program and execute it in memory without
  emitting a compile artifact
* [`lex.md`](./lex.md) - inspect tokenization
* [`parse.md`](./parse.md) - inspect AST construction without full code generation
