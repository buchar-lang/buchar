<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# `buchar` - BUCHAR language CLI

`buchar` is the language-specific compiler for `.bu` programs. It always uses
the built-in BUCHAR frontend; it does not accept `--language`, `--mode`, or a
grammar path.

```text
buchar <command> [options]
buchar <command> --help
```

## Commands

- `lex` tokenizes one or more source files.
- `parse` parses source and prints its AST.
- `compile` checks and emits a program artifact.
- `fmt` formats source or checks formatting.
- `run` compiles one program and executes it in memory.
- `licence` states what this compiler and the programs it builds contain.
- `version` states the version, commit and LLVM this build was made from;
  `buchar --version` is the same command.

## `buchar lex`

```powershell
buchar lex model.bu
buchar lex --print-specs model.bu
```

`-I`/`--include` adds a lexer include directory and may be repeated.
`--print-specs` prints the effective lexer specification.

## `buchar parse`

```powershell
buchar parse model.bu
buchar parse --print-flattened model.bu
```

`--print-ast` controls AST output and defaults to true. `--print-flattened`
collapses sequence chains in that output. `--print-specs` also prints the lexer
specification.

## `buchar compile`

```powershell
buchar compile --emit exe -O 2 -o build model.bu
```

| Option | Meaning |
| --- | --- |
| `--emit ll\|bc\|obj\|exe` | Emit LLVM IR, bitcode, an object, or a linked executable; default `ll` |
| `-O 0\|1\|2\|3` | Select optimization; default `2` |
| `--lto[=thin\|full]` | Optimize a linked executable across its program modules; bare `--lto` means ThinLTO |
| `-o`, `--output-dir DIR` | Put every emitted artifact under `DIR` |
| `--ast-pass NAME` | Append an AST pass; repeatable |
| `--bir-pass NAME` | Append a BIR pass; repeatable |
| `--print-sem` | Print checked semantic tables |
| `--verify-bir BOOL` | Enable BIR verification; default true |
| `--verify-llvm BOOL` | Enable LLVM verification; default true |
| `--verbosity 0\|1\|2` | Select diagnostic detail |

The cut CLI does not currently expose `-I`/`--module-path` or `--cpu native`.
For an extra module root, set `BUCLE_MODULE_PATH`; on Windows, separate roots
with `;`. The compiler searches beside the importing file first, then that
environment variable, its installed language library, and the working-tree
language library. The shared `bucle compile --language buchar` command exposes
the corresponding `-I` and `--cpu` controls when an explicit command-line
setting is required.

`--lto` is valid only with `--emit exe`. ThinLTO is the usual first choice;
full LTO trades more link time and memory for a more global optimization pass.

## `buchar run`

```powershell
buchar run -O 2 model.bu
buchar run args.bu -- alpha "two words"
```

`run` accepts one input file. Arguments following `--` become the program's
`argv(1)`, `argv(2)`, and so on. It accepts `-O`, `--lto[=thin|full]`, repeated
`--ast-pass` and `--bir-pass`, both verification switches, and `--verbosity`.
It emits no persistent executable.

## `buchar version`

```powershell
buchar version
buchar --version
```

Print the version, the commit and the LLVM this compiler was built from, then
exit. `--version` and `-V` run the same code as the subcommand, so the flag and
the command cannot come to disagree.

It is the answer to the first question any support conversation asks - *which
compiler produced this?* - and the product name it prints is a compile-time
fact of the binary rather than something read from the file's name, so a copy
someone renamed still reports what it actually is.

The command takes no options besides `--help`; any other argument is an error.

## `buchar fmt`

```powershell
buchar fmt model.bu
buchar fmt --check --print-diff model.bu
buchar fmt --in-place model.bu
```

Without `--in-place`, formatted source is written to standard output.
`--check` writes nothing and exits nonzero if formatting would change;
`--print-diff` shows the proposed change. Formatting options include
`--indent-width`, `--use-tabs`, `--keyword-case`, and `--max-line-width`.

## See also

- [Getting started](../languages/buchar/user/getting_started.md)
- [Performance](../languages/buchar/user/performance.md)
