# `bucle gen` - Generate language artifacts from manifest-driven contracts

`bucle gen` reads `languages/<lang>/manifest.json` and generates the selected artifacts for that language.

The command supports:

* AST class generation
* semantic pass generation
* lowering engine generation
* lexer generation
* parser generation
* init (control-panel, provider-adapter, CMake wiring) generation

It also supports grammar printing and parser-IR dumping when the grammar pipeline is involved.

## Usage

```text
bucle gen [ast|sem|lower|lexer|parser|init] --language <lang> [options]

bucle gen --language <lang> [--ast ON|OFF] [--sem ON|OFF] [--lower ON|OFF]
          [--lexer ON|OFF] [--parser ON|OFF] [--init ON|OFF] [options]
```

## Common examples

```text
# Generate all artifacts for Pascalli
bucle gen --language pascalli

# Generate only AST classes
bucle gen ast --language pascalli

# Generate only semantic pass C++
bucle gen sem --language pascalli

# Generate only lowering engine
bucle gen lower --language pascalli

# Generate only the init wiring (control panel, provider adapter, CMake)
bucle gen init --language pascalli

# Generate only lexer and parser
bucle gen lexer --language pascalli
bucle gen parser --language pascalli

# Print grammar and dump parser IR without emitting code
bucle gen --language pascalli --print --dump-ir --dump-only
```

## Selection options

* `--language <name>`
  Required. Language folder under `languages/<name>`.

* `-L, --languages-dir <dir>`
  Root directory containing language folders.

* `ast|sem|lower|lexer|parser|init`
  Optional first positional argument that narrows generation to one artifact kind.
  Equivalent to passing `--<kind> ON` with all others set to `OFF`.

* `--ast <ON|OFF>`
  Override manifest AST generation enablement.

* `--sem <ON|OFF>`
  Override manifest semantic generation enablement.

* `--lower <ON|OFF>`
  Override manifest lowering-engine generation enablement.

* `--lexer <ON|OFF>`
  Override manifest lexer generation enablement.

* `--parser <ON|OFF>`
  Override manifest parser generation enablement.

* `--init <ON|OFF>`
  Override manifest init (control-panel / provider-adapter / CMake) generation enablement.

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

### AST manifest block

```json
{
  "ast": {
    "enabled": true,
    "main": "languages/pascalli/ast/pascalli_ast.json",
    "outRoot": "out/generated/languages/pascalli/ast"
  }
}
```

### SEM manifest block

```json
{
  "sem": {
    "enabled": true,
    "main": "languages/pascalli/sem/pascalli_sem.json",
    "outRoot": "out/generated/languages/pascalli/sem"
  }
}
```

### Lowering manifest block

```json
{
  "lower": {
    "enabled": true,
    "main": "languages/pascalli/lowering/pascalli_lower.json",
    "outRoot": "out/generated/languages/pascalli/lowering"
  }
}
```

### Lexer and parser manifest blocks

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

### Init manifest block

```json
{
  "init": {
    "enabled": true,
    "outRoot": "out/generated/languages/pascalli/init",
    "passAliases": { "build-scopes": "BuildScopes", "..." : "..." },
    "defaultPassPlan": ["build-scopes", "collect-decls", "..."]
  }
}
```

## What the command does

Depending on the selected artifacts, `bucle gen`:

1. resolves and loads the language manifest
2. loads the AST contract from `ast.main` when AST generation is selected
3. loads and validates the semantic package from `sem.main` when semantic generation is selected
4. reads the lowering contract from `lower.main` when lowering generation is selected
5. compiles the grammar when lexer/parser generation or grammar diagnostics are requested
6. generates the init wiring sources when init generation is selected
7. emits all selected outputs and prints the emitted paths

## Generated outputs

### AST

Writes into `out/generated/languages/<lang>/ast/`:

* `include/.../` — node class headers, `registry.hpp`, `accept_hook.hpp`, visitor scaffolding
* `src/` — node class implementations, `registry.cpp`

### Semantic passes

Writes into `out/generated/languages/<lang>/sem/`:

* `include/.../package.hpp`, `include/.../passes.hpp`
* `src/package.cpp` — materializes the validated `SemanticPackage` as native C++ construction code
* `src/passes.cpp` — materializes pass registration and class scaffolding

### Lowering engine

Writes into `out/generated/languages/<lang>/lowering/`:

* `include/.../package.hpp`, `include/.../lowering_engine.hpp`
* `src/package.cpp`, `src/lowering_engine.cpp`

### Lexer and parser

Writes into `out/generated/languages/<lang>/`:

* `lexer/src/` — generated lexer spec factory
* `lexer/include/` — generated token enum header
* `parser/src/` — generated parser class and per-grammar-source rule translation units
* `parser/include/` — generated parser class header

### Init wiring

Writes into `out/generated/languages/<lang>/init/`:

* `interface/src/pascalli_control_panel.cpp` — pass alias and plan registration
* `interface/src/provider_adapter.cpp` — language provider factory
* `interface/src/lowering_entrypoint.cpp` — AST→BIR lowering entry point
* `cmake/pascalli_init.cmake` — CMake wiring fragment included by the root `CMakeLists.txt`

## Validation

**AST:** The JSON contract is validated for correct field kinds and unique node names before emission.

**SEM:** The semantic contract is loaded, converted to a `SemanticPackage`, and validated (pass ordering, rule correctness) before any C++ is emitted.

**Lowering:** The lowering contract is validated for consistent op references before emission.

## Relationship to build and submit

`bucle gen` writes development-side outputs only. It does not compile them and does not promote them into the stable language tree.

Promotion uses `bucle submit`:

```bash
bucle submit --language pascalli --what ast
bucle submit --language pascalli --what sem
bucle submit --language pascalli --what lower
bucle submit --language pascalli --what lexer
bucle submit --language pascalli --what parser
bucle submit --language pascalli --what init
```

CMake source mode controls which copy is compiled:

* `BUCLE_LANG_<LANG>_SOURCE=Dev|Stable`
* `BUCLE_LANG_<LANG>_AST_SOURCE=Dev|Stable`
* `BUCLE_LANG_<LANG>_SEM_SOURCE=Dev|Stable`

## Exit codes

* `0` — success
* `1` — grammar parse/start-rule failure
* `2` — CLI or manifest/contract input error
* `3` — generation, validation, or filesystem error
