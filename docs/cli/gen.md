# `bucle gen` - Generate language artifacts from manifest-driven contracts

`bucle gen` reads `languages/<lang>/manifest.json` and generates the selected artifacts for that language.

The command currently supports:

* AST class generation
* semantic pass generation
* lexer generation
* parser generation

It also supports grammar printing and parser-IR dumping when the grammar pipeline is involved.

## Usage

```text
bucle gen [ast|sem|lexer|parser] --language <lang> [options]

bucle gen --language <lang> [--ast ON|OFF] [--sem ON|OFF] [--lexer ON|OFF] [--parser ON|OFF] [options]
```

## Common examples

```text
# Generate AST classes for Pascalli
bucle gen ast --language pascalli

# Generate semantic pass C++ for Pascalli
bucle gen sem --language pascalli

# Generate lexer and parser for a language
bucle gen --language buchar

# Generate only the parser
bucle gen parser --language buchar

# Print grammar and dump parser IR without emitting lexer/parser code
bucle gen --language buchar --print --dump-ir --dump-only
```

## Selection options

* `--language <name>`
  Required. Language folder under `languages/<name>`.

* `-L, --languages-dir <dir>`
  Root directory containing language folders.

* `ast|sem|lexer|parser`
  Optional first positional selector that narrows generation to one artifact kind.

* `--ast <ON|OFF>`
  Override manifest AST generation enablement.

* `--sem <ON|OFF>`
  Override manifest semantic generation enablement.

* `--lexer <ON|OFF>`
  Override manifest lexer generation enablement.

* `--parser <ON|OFF>`
  Override manifest parser generation enablement.

## Grammar diagnostics

* `--print`
  Print the compiled syntax rules.

* `--printcode`
  Include inline AST assembler snippets when printing grammar.

* `--dump-ir`
  Dump parser IR built from the compiled grammar.

* `--dump-only`
  Dump parser IR and exit without emitting lexer/parser sources.

* `--verbosity <0..2>`
  Verbosity for grammar compilation and generation.

## Manifest entry points

`bucle gen` starts from `languages/<lang>/manifest.json`.

### AST

```json
{
  "ast": {
    "enabled": true,
    "main": "languages/pascalli/ast/pascalli_ast.json",
    "outRoot": "out/generated/languages/pascalli/ast"
  }
}
```

### SEM

```json
{
  "sem": {
    "enabled": true,
    "main": "languages/pascalli/sem/pascalli_sem.json",
    "outRoot": "out/generated/languages/pascalli/sem"
  }
}
```

### Lexer and parser

```json
{
  "grammar": {
    "main": "languages/<lang>/grammar/<lang>.bgsyn",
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

## What the command does

Depending on the selected artifacts, `bucle gen`:

1. resolves and loads the language manifest
2. loads the AST contract from `ast.main` when AST generation is selected
3. loads and validates the semantic package from `sem.main` when semantic generation is selected
4. compiles the grammar when lexer/parser generation or grammar diagnostics are requested
5. emits the selected generated outputs
6. prints the emitted output paths

## Generated outputs

### AST generation

AST generation writes into:

* `out/generated/languages/<lang>/ast/include/...`
* `out/generated/languages/<lang>/ast/src/...`

The generated AST tree contains:

* node headers
* node source files
* `registry.hpp`
* `registry.cpp`
* `accept_hook.hpp`
* typed visitor scaffolding

### Semantic generation

Semantic generation writes into:

* `out/generated/languages/<lang>/sem/include/...`
* `out/generated/languages/<lang>/sem/src/...`

The generated semantic tree currently contains:

* `package.hpp`
* `package.cpp`
* `passes.hpp`
* `passes.cpp`

`package.*` materializes the validated `SemanticPackage` as native C++ construction code.  
`passes.*` materializes the native pass registration and pass-class scaffolding for that package.

### Lexer and parser generation

Lexer and parser generation write into the language generator out root, typically:

* `out/generated/languages/<lang>/lexer/...`
* `out/generated/languages/<lang>/parser/...`

## Validation performed during generation

### AST

The AST contract is read from the JSON contract file named by `ast.main`, then emitted into the generated AST tree.

### SEM

The semantic contract is:

1. loaded from `sem.main`
2. converted into a shared `SemanticPackage`
3. validated before code emission
4. emitted into native C++ semantic sources

If semantic validation fails, generation stops before any semantic C++ is emitted.

## Relationship to build and submit workflows

`bucle gen` writes development-side generated outputs.  
It does not compile them and it does not promote them into the stable language tree.

The related workflows are:

* `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable`
* `BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable`
* `bucle submit --language <lang> --what ast`
* `bucle submit --language <lang> --what sem`

## Exit codes

* `0` - success
* `1` - grammar parse/start-rule failure
* `2` - CLI or manifest/contract input error
* `3` - generation, validation, or filesystem error
