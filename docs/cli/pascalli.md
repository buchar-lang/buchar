<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `pascalli` — Pascalli language CLI

The `pascalli` binary is the language-specific cut CLI for PASCALLI. It wraps the
hardcoded Pascalli frontend; no grammar file or `--language` flag is required.

```text
pascalli <command> [options]
pascalli <command> --help
```

## Commands

* `lex` — tokenize `.pas` files with the built-in Pascalli lexer
* `parse` — parse `.pas` files and print the AST
* `compile` — compile `.pas` files through the full BUCLE pipeline
* `run` — compile one `.pas` program and execute it in memory through ORC/LLJIT
* `fmt` — format `.pas` files using the built-in Pascalli formatter
* `licence` — state what this compiler and the programs it builds contain
* `version` — state the version, commit and LLVM this build was made from
  (`pascalli --version` is the same command)

---

## `pascalli lex`

Tokenize one or more Pascalli source files using the hardcoded generated lexer.

### Usage

```bash
pascalli lex [options] <files>...
```

### Options

* `-I, --include <dir>` (repeatable)
  Extra include directories for lexer directive handling.

* `--print-specs`
  Print the effective `LexerSpec` (token list, delimiters, flags) before lexing.

* `-h, --help`
  Show help.

### Example

```bash
# Lex a source file and print all tokens
pascalli lex src/main.pas

# Print the lexer spec
pascalli lex --print-specs src/main.pas
```

---

## `pascalli parse`

Parse one or more Pascalli source files with the hardcoded generated parser and print
their ASTs.

### Usage

```bash
pascalli parse [options] <files>...
```

### Options

* `--print-ast`
  Print the AST for each successfully parsed file. Default: `true`.

* `--print-specs`
  Print the effective `LexerSpec` before parsing.

* `--print-flattened`
  Flatten `SequenceItemASTNode` chains when printing the AST. Default: `false`.

* `-h, --help`
  Show help.

### Example

```bash
# Parse and print AST
pascalli parse src/main.pas

# Parse without AST output (check syntax only)
pascalli parse --print-ast=false src/main.pas

# Print flattened AST (sequence chains collapsed)
pascalli parse --print-flattened src/main.pas
```

---

## `pascalli compile`

Compile one or more Pascalli source files through the full BUCLE pipeline:
AST → semantic passes → BIR → LLVM IR → artifact.

### Usage

```bash
pascalli compile [options] <files>...
```

### Options

* `--emit <ll|bc|obj|exe>`
  Output artifact kind. Default: `ll`.

* `-O <0|1|2|3>`
  Optimization level. Default: `2`.

* `--lto[=thin|full]`
  Link-time optimization of an `--emit exe` program. Bare `--lto` selects
  ThinLTO. Rejected with any other `--emit` value. Same option as
  `bucle compile --lto`; see
  [Program builds and the runtime](./compile.md#program-builds-and-the-runtime).

* `-o, --output-dir <dir>`
  Directory for emitted artifacts. Default: current directory.

* `-I, --module-path <dir>` (repeatable)
  Module search root, the same option as `bucle compile -I`; see
  [Module search roots](./compile.md#module-search-roots). PASCALLI's `uses` looks for a unit beside the source only, so no
  PASCALLI program consults it.

* `--ast-pass <name>` (repeatable)
  Additional AST pass to append to the default plan, in order.

* `--bir-pass <name>` (repeatable)
  BIR pass to apply after lowering, in order.

* `--print-sem`
  Print the semantic tables after the semantic pipeline and before lowering.

* `--verify-bir`
  Run the BIR verifier before LLVM lowering. Default: `true`.

* `--verify-llvm`
  Run the LLVM IR verifier before emission. Default: `true`.

* `--verbosity <0|1|2>`
  Frontend diagnostic verbosity. Default: `0`.

* `-h, --help`
  Show help.

### Default semantic pass plan

The Pascalli compiler runs these passes in order by default:

1. `resolve-uses` — parse unit files named in the `uses` clause and inject their
   top-level declarations as external symbols into the caller's scope
2. `build-scopes` — create scope hierarchy from the AST structure
3. `collect-decls` — declare procedures, functions, variables, constants, and type aliases
4. `resolve-names` — bind identifier references to declared symbols
5. `resolve-builtins` — bind calls to built-in procedures and functions
6. `resolve-types` — infer and propagate types across the AST

### Emit kinds

| Value | Output |
|-------|--------|
| `ll`  | Textual LLVM IR (`.ll`) |
| `bc`  | LLVM bitcode (`.bc`) |
| `obj` | Object file (`.obj` on Windows, `.o` on Linux) |
| `exe` | Linked executable (`.exe` on Windows) |

### Multi-file programs via `uses`

When a program contains a `uses` clause, `resolve-uses` locates each named unit file
in the **same directory** as the compiled source file and resolves its declarations.
Each unit must be compiled separately to produce its own object file before linking.

```bash
# Compile the unit
pascalli compile --emit obj mylib.pas

# Compile the program (declares @mylib_proc externally)
pascalli compile --emit obj main.pas

# Link (using lld-link or equivalent)
lld-link main.obj mylib.obj /out:main.exe /entry:mainCRTStartup ...
```

### Exit codes

* `0` — success
* `1` — no input files
* `2` — option error or unknown `--emit` value
* `4` — parse failed
* `5` — semantic errors detected
* `6` — BIR verification or lowering to LLVM failed
* `7` — BIR pass failed
* `8` — LLVM lowering failed
* `9` — LLVM emission failed

### Examples

```bash
# Compile to LLVM IR
pascalli compile src/main.pas

# Compile to object file, output in build/
pascalli compile --emit obj -o build src/main.pas

# Compile to executable with optimization
pascalli compile --emit exe -O 2 -o bin src/main.pas

# Print semantic tables before lowering
pascalli compile --print-sem --emit ll src/main.pas
```

---

## `pascalli fmt`

Format one or more Pascalli source files using the compiled-in Pascalli formatter.
Language defaults (`trailingNewline: false`, `indentWidth: 2`) are applied automatically;
no `--language` flag is required or accepted.

### Usage

```bash
pascalli fmt [options] <files>...
```

### Options

* `-i, --in-place`
  Rewrite each file in place via a safe `.fmt.tmp` write-and-rename.

* `--check`
  Exit `1` if any file would change; do not write.

* `--print-diff`
  Print a unified diff for each file that would change.

* `--indent-width <n>`
  Override indent width (spaces per level). Default: from compiled language defaults.

* `--use-tabs`
  Indent with tabs instead of spaces.

* `--keyword-case <lower|upper|preserve>`
  Override keyword casing. Default: from compiled language defaults.

* `--max-line-width <n>`
  Soft line length limit (`0` = unlimited). Default: from compiled language defaults.

* `--verbosity <0|1|2>`
  Diagnostic verbosity. Default: `0`.

* `-h, --help`
  Show help.

### Exit codes

* `0` — all files formatted (or already formatted in `--check` mode)
* `1` — `--check` mode: at least one file would change
* `2` — option error
* `3` — parse failure on at least one file
* `4` — formatter internal error

### Examples

```bash
# Print formatted output to stdout
pascalli fmt src/main.pas

# Rewrite in place
pascalli fmt --in-place src/main.pas

# Check without writing (CI use)
pascalli fmt --check src/*.pas

# Override indent width
pascalli fmt --indent-width 4 src/main.pas
```

---

## See also

* [`run.md`](./run.md) — shared `run` behavior, options, and harness integration
* [`compile.md`](./compile.md) — `bucle compile` reference (includes dynamic mode,
  all flags, and detailed pipeline description)
* [`parse.md`](./parse.md) — `bucle parse` reference (includes dynamic mode)
* [`lex.md`](./lex.md) — `bucle lex` reference (includes dynamic and syntax modes)
