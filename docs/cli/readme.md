# BUCLE CLI

Two binaries are the command-line entry points for the BUCLE environment.

## `bucle` — shared infrastructure tool

```text
bucle <command> [options]
```

### Commands

* `gen` — generate AST / semantic / lowering / lexer / parser / init sources from manifest-driven inputs
* `submit` — promote generated outputs into stable language trees
* `lex` — inspect tokenization
* `parse` — inspect AST construction
* `compile` — run the full lowering pipeline to BIR / LLVM / executable artifacts

### Preferred workflow

For the current Windows-first development flow, prefer the repository CMake presets and VS Code launch configurations rather than ad hoc command lines.

```bash
bucle --help
bucle gen --help
bucle submit --help
bucle lex --help
bucle parse --help
bucle compile --help
```

### Command references

* [`gen.md`](./gen.md)
* [`submit.md`](./submit.md)
* [`lex.md`](./lex.md)
* [`parse.md`](./parse.md)
* [`compile.md`](./compile.md)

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

See [`pascalli.md`](./pascalli.md) for the full reference.

---

## See also

* [`../readme.md`](../readme.md) — documentation index
* [`../to-do.md`](../to-do.md) — tracked planned / ongoing / finished work
* [`../references/development/ini_api.md`](../references/development/ini_api.md) — INI and lexer-spec support
