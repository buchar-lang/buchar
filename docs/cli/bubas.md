<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `bubas` — BUBAS language CLI

The `bubas` binary is the language-specific cut CLI for BUBAS. It wraps the
hardcoded BUBAS frontend; no grammar file or `--language` flag is required.

```text
bubas <command> [options]
bubas <command> --help
```

## Commands

* `lex` — tokenize `.bas` files with the built-in BUBAS lexer
* `parse` — parse `.bas` files and print the AST
* `compile` — compile `.bas` files through the full BUCLE pipeline
* `run` — compile one `.bas` program and execute it in memory through ORC/LLJIT
* `fmt` — format `.bas` files using the built-in BUBAS formatter
* `licence` — state what this compiler and the programs it builds contain
* `version` — state the version, commit and LLVM this build was made from
  (`bubas --version` is the same command)

---

## `bubas lex`

Tokenize one or more BUBAS source files using the hardcoded generated lexer.

### Usage

```bash
bubas lex [options] <files>...
```

### Options

* `-I, --include <dir>` (repeatable)
  Extra include directories for lexer directive handling.

* `--print-specs`
  Print the effective `LexerSpec` (token list, delimiters, flags) before lexing.

* `-h, --help`
  Show help.

### Examples

```bash
# Lex a source file and print all tokens
bubas lex src/hello.bas

# Print the lexer spec
bubas lex --print-specs src/hello.bas
```

---

## `bubas parse`

Parse one or more BUBAS source files with the hardcoded generated parser and print
their ASTs.

### Usage

```bash
bubas parse [options] <files>...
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

### Examples

```bash
# Parse and print AST
bubas parse src/hello.bas

# Parse without AST output (check syntax only)
bubas parse --print-ast=false src/hello.bas
```

---

## `bubas compile`

Compile one or more BUBAS source files through the full BUCLE pipeline:
AST → semantic passes → BIR → LLVM IR → artifact.

### Usage

```bash
bubas compile [options] <files>...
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
  [Module search roots](./compile.md#module-search-roots). BUBAS has no imports, so no BUBAS program consults it.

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

### Emit kinds

| Value | Output |
|-------|--------|
| `ll`  | Textual LLVM IR (`.ll`) |
| `bc`  | LLVM bitcode (`.bc`) |
| `obj` | Object file (`.obj` on Windows, `.o` on Linux) |
| `exe` | Linked executable (`.exe` on Windows) |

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
bubas compile src/hello.bas

# Compile to object file, output in build/
bubas compile --emit obj -o build src/hello.bas

# Compile to executable with optimization
bubas compile --emit exe -O 2 -o bin src/hello.bas
```

---

## `bubas fmt`

Format one or more BUBAS source files using the compiled-in BUBAS formatter.
Language defaults (`keywordCase: upper`, no indentation) are applied automatically;
no `--language` flag is required or accepted.

### Usage

```bash
bubas fmt [options] <files>...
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
  Override keyword casing. Default: `upper` (from compiled BUBAS defaults).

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
bubas fmt src/hello.bas

# Rewrite in place
bubas fmt --in-place src/hello.bas

# Check without writing (CI use)
bubas fmt --check src/*.bas

# Override keyword case to lowercase
bubas fmt --keyword-case lower src/hello.bas
```

---

## See also

* [`run.md`](./run.md) — shared `run` behavior, options, and harness integration
* [`compile.md`](./compile.md) — `bucle compile` reference (includes dynamic mode,
  all flags, and detailed pipeline description)
* [`fmt.md`](./fmt.md) — `bucle fmt` reference (includes `--language` flag and all options)
* [`parse.md`](./parse.md) — `bucle parse` reference (includes dynamic mode)
* [`lex.md`](./lex.md) — `bucle lex` reference (includes dynamic and syntax modes)
