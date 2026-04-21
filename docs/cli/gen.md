# `bucle gen` - Generate frontend code from a language manifest

Generate C++ sources for a language's frontend artifacts from `languages/<lang>/manifest.json` and its supporting contract files.

The command currently supports generation of:

* AST scaffolding
* lexer sources
* parser sources

It also supports printing the compiled grammar and dumping parser IR when the grammar-driven lexer/parser path is in use.

## Usage

```bash
# Legacy subcommand form:
bucle gen [ast|lexer|parser] --language <lang> [options]

# Selection by ON/OFF switches:
bucle gen --language <lang> [--ast ON|OFF] [--lexer ON|OFF] [--parser ON|OFF] [options]
```

## Common examples

```bash
# Generate the Phase 1 AST scaffolding for Pascalli
bucle gen ast --language pascalli

# Generate both lexer and parser for a language
bucle gen --language buchar

# Generate only the lexer
bucle gen lexer --language buchar

# Generate only the parser
bucle gen parser --language buchar

# Print compiled grammar and parser IR, but do not emit code
bucle gen --language buchar --print --dump-ir --dump-only
```

## Options

### Selection

* `--language <name>`
  Language folder under `languages/<name>`. Required.

* `-L, --languages-dir <dir>`
  Root directory containing language folders.

* `ast|lexer|parser`
  Optional first positional subcommand that narrows generation to one component.

* `--ast <ON|OFF>`
  Override manifest AST generation enablement from the CLI.

* `--lexer <ON|OFF>`, `--parser <ON|OFF>`
  Override manifest lexer/parser generation enablement from the CLI.

### Printing and diagnostics

* `--print`
  Print the compiled syntax rule graph.

* `--printcode`
  When printing grammar, include inline AST assembler snippets.

* `--dump-ir`
  Dump parser IR built from the compiled grammar.

* `--dump-only`
  Dump parser IR and exit without emitting lexer/parser sources.

* `--verbosity <0..2>`
  Verbosity for grammar compilation and codegen steps. Default: `0`.

## Manifest inputs

The command reads from `languages/<lang>/manifest.json`.

Phase 1 AST generation uses a dedicated AST block:

```json
{
  "ast": {
    "enabled": true,
    "main": "languages/pascalli/ast/pascalli_ast.json",
    "outRoot": "out/generated/languages/pascalli/ast"
  }
}
```

The grammar-driven lexer/parser path continues to use:

```json
{
  "grammar": {
    "main": "languages/<lang>/grammar/whatever.syn",
    "includePaths": ["languages/<lang>/grammar/modules"]
  },
  "generator": {
    "outRoot": "out/generated/languages/<lang>",
    "enabled": {
      "lexer": true,
      "parser": true
    }
  }
}
```

## What it does

1. Resolve and load the language manifest.
2. Emit AST scaffolding if `ast` generation is enabled or selected.
3. Compile the grammar if lexer/parser generation or parser diagnostics are needed.
4. Dump parser IR if requested.
5. Emit lexer sources if enabled or selected.
6. Emit parser scaffold and rule sources if enabled or selected.
7. Print the paths of generated outputs.

## AST generation notes

Phase 1 AST generation currently emits:

* generated AST node headers
* generated AST node source files
* a generated registry source
* a generated typed visitor header

For Pascalli, the first generated subset is:

* `pascalli_values`
* `pascalli_arithmetic`
* `pascalli_statements`

AST-only generation does not require grammar compilation unless lexer/parser generation or parser diagnostics are also requested.

## Exit codes

* `0` - success
* `1` - grammar failed to parse or the compiled grammar had no valid start rule
* `2` - CLI or manifest/spec load error
* `3` - emission or filesystem error

## Notes

* AST generation currently writes only into `out/generated/languages/<lang>/ast`.
* Phase 1 does not yet switch build source modes to generated AST.
* Phase 1 does not yet add `submit --what ast`; promotion to stable AST trees is a later phase.
