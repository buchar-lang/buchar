<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCLE CLI

Two binaries are the command-line entry points for the BUCLE environment.

## `bucle` — shared infrastructure tool

```text
bucle <command> [options]
```

### Commands

* `gen` — generate AST / semantic / lowering / lexer / parser / init sources from manifest-driven inputs
* `submit` — promote generated outputs into stable language trees
* `bootstrap` — create a new language's one-time handwritten starting files
* `lex` — inspect tokenization
* `parse` — inspect AST construction
* `compile` — run the full lowering pipeline to BIR / LLVM / executable artifacts
* `fmt` — format source files with a compiled-in language formatter
* `run` — compile one program and execute it in memory through LLVM ORC/LLJIT
* `licence` — state what this compiler and the programs it builds contain, and which notices ship with each
* `version` — state the version, commit and LLVM this build was made from
* `examples` — copy a language's installed examples into a writable folder

### Preferred workflow

For the current Windows-first development flow, prefer the repository CMake presets and VS Code launch configurations rather than ad hoc command lines.

```bash
bucle --help
bucle gen --help
bucle submit --help
bucle lex --help
bucle parse --help
bucle compile --help
bucle fmt --help
bucle run --help
bucle licence
bucle --version
bucle examples --help
```

### Command references

* [`gen.md`](./gen.md)
* [`submit.md`](./submit.md)
* [`lex.md`](./lex.md)
* [`parse.md`](./parse.md)
* [`compile.md`](./compile.md)
* [`fmt.md`](./fmt.md)
* [`run.md`](./run.md)
* [`licence.md`](./licence.md)
* [`version.md`](./version.md)
* [`examples.md`](./examples.md)
* [`bootstrap.md`](./bootstrap.md)
* [`bglab.md`](./bglab.md)

---

## `buchar` — BUCHAR language cut CLI

```text
buchar <command> [options]
```

The language-specific BUCHAR binary uses the hardcoded frontend. It exposes
`lex`, `parse`, `compile`, `fmt`, `run`, `licence`, `examples`, and `version`; `buchar fmt` fixes the
language to BUCHAR and accepts `.bu` source files without `--language` or
`--mode`.

---

## `pascalli` — Pascalli language cut CLI

```text
pascalli <command> [options]
```

A language-specific binary that wraps the hardcoded Pascalli frontend. All commands
operate in hardcoded mode only; no grammar file is required.

* `lex` — tokenize `.pas` files with the built-in Pascalli lexer
* `parse` — parse `.pas` files and print the AST
* `compile` — compile `.pas` files through the full BUCLE pipeline
* `run` — compile one `.pas` program and execute it in memory
* `licence` — the same licensing statement every BUCLE binary carries
* `version` — the same build statement every BUCLE binary carries

See [`pascalli.md`](./pascalli.md) for the full reference.

---

## `bglab` — the BUCLE grammar lab

```text
bglab <command> [options]
```

The interpreting parser on its own, for experimenting with LL(1) grammars: a
`.bg` grammar and a source give a syntax check or, when the grammar's
snippets create nodes, the syntax tree. It links no language provider and no
LLVM.

* `check` — what a grammar builds and how its lexer reads a source
* `parse` — check sources and show the tree, as text or JSON
* `version` — the build statement, without an LLVM line

See [`bglab.md`](./bglab.md) for the full reference.

---

## See also

* [`../readme.md`](../readme.md) — documentation index
* [`../todo.md`](../todo.md) — tracked planned / ongoing / finished work
