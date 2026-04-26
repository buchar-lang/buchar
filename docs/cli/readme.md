# BUCLE CLI

The `bucle` binary is the shared command-line entry point for the BUCLE environment.
It keeps frontend generation, parsing, and compilation flows behind one stable command shape:

```text
bucle <command> [options]
```

## Commands

* `gen` - generate AST / semantic / lexer / parser sources from manifest-driven inputs
* `submit` - promote generated frontend outputs into stable language trees
* `lex` - inspect tokenization
* `parse` - inspect AST construction
* `compile` - run the full lowering pipeline to BIR / LLVM / executable artifacts

## Preferred workflow

For the current Windows-first development flow, prefer the repository CMake presets and VS Code launch configurations rather than ad hoc command lines.

Typical command discovery:

```bash
bucle --help
bucle gen --help
bucle submit --help
bucle lex --help
bucle parse --help
bucle compile --help
```

## Command references

* [`gen.md`](./gen.md)
* [`submit.md`](./submit.md)
* [`lex.md`](./lex.md)
* [`parse.md`](./parse.md)
* [`compile.md`](./compile.md)

## See also

* [`../readme.md`](../readme.md) - documentation index
* [`../to-do.md`](../to-do.md) - tracked planned / ongoing / finished work
* [`../references/ini_api.md`](../references/ini_api.md) - INI and lexer-spec support
