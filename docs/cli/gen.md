# `bucle gen` - Generate language artifacts from manifest-driven contracts

`bucle gen` reads `languages/<lang>/manifest.json` and generates the selected artifacts for that language.

The command supports:

* AST class generation
* semantic pass generation
* lowering engine generation
* lexer generation
* parser generation
* init (control-panel, provider-adapter, CMake wiring, scaffold headers) generation
* CLI tool layer generation (lex, parse, compile commands)

It also supports grammar printing and parser-IR dumping when the grammar pipeline is involved.

## Usage

```text
bucle gen [ast|sem|lower|lexer|parser|init|tools] --language <lang> [options]

bucle gen --language <lang> [--ast ON|OFF] [--sem ON|OFF] [--lower ON|OFF]
          [--lexer ON|OFF] [--parser ON|OFF] [--init ON|OFF] [--tools ON|OFF]
          [options]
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

# Generate only the init wiring (control panel, provider adapter, CMake, scaffold stubs)
bucle gen init --language pascalli

# Generate CLI tool layer (lex, parse, compile commands)
bucle gen tools --language pascalli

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

* `ast|sem|lower|lexer|parser|init|tools`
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
  Override manifest init (control-panel / provider-adapter / CMake / scaffold stubs) generation enablement.

* `--tools <ON|OFF>`
  Override manifest tools (CLI commands) generation enablement.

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
    "passAliases": { "resolve-uses": "ModuleResolution", "build-scopes": "BuildScopes", "..." : "..." },
    "defaultPassPlan": ["resolve-uses", "build-scopes", "collect-decls", "..."]
  },
  "scaffold": {
    "enabled": true,
    "lowerContextComment": "Add language-specific runtime shim handles here."
  }
}
```

The `scaffold` block gates generation of bootstrap-only stub files (sem hooks headers,
lowering infrastructure headers). See [Generated outputs — Init wiring](#init-wiring) below
for the submit-safe vs bootstrap-only distinction.

### Tools manifest block

```json
{
  "tools": {
    "enabled": true,
    "binaryName": "pascalli",
    "outRoot": "out/generated/languages/pascalli/tools"
  }
}
```

`binaryName` is the executable name printed in usage messages and used as the `argv[0]`
prefix in help text. All other values (namespace, class prefix, include paths) are derived
from `language`.

## What the command does

Depending on the selected artifacts, `bucle gen`:

1. resolves and loads the language manifest
2. loads the AST contract from `ast.main` when AST generation is selected
3. loads and validates the semantic package from `sem.main` when semantic generation is selected
4. reads the lowering contract from `lower.main` when lowering generation is selected
5. compiles the grammar when lexer/parser generation or grammar diagnostics are requested
6. generates the init wiring sources when init generation is selected
7. generates the CLI tool layer when tools generation is selected
8. emits all selected outputs and prints the emitted paths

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

Writes into `out/generated/languages/<lang>/init/`.

**Submit-guarded** (may be promoted with `bucle submit --what init`, subject to
collision checks against `manifest.integration.handwrittenSources`; for established
languages use `--what cmake` for the cmake fragment and `--what lower-registry` for
the lowering registry — `--what init` will collide on handwritten interface files):

* `interface/src/<lang>_control_panel.cpp` — pass alias and plan registration (manifest-driven)
* `interface/src/provider_adapter.cpp` — language provider factory
* `interface/src/lowering_entrypoint.cpp` — AST→BIR lowering entry point
* `interface/include/.../interface/provider_adapter.hpp`
* `interface/include/.../interface/lowering_entrypoint.hpp`
* `lowering/src/dynamic_lowerer.cpp` — thin dynamic lowering registrar
* `lowering/src/lower_hooks.cpp` — intentionally empty placeholder
* `cmake/<lang>_init.cmake` — CMake wiring fragment

**Bootstrap-only** (promote with `bucle submit --what init-scaffold` for new languages only;
do not submit for languages with existing implementations):

* `scaffold/sem/include/.../sem/json_hooks.hpp` — empty hook header stub
* `scaffold/sem/src/json_hooks.cpp` — empty hook implementation stub with registrar
* `scaffold/lowering/include/.../lowering/context.hpp` — empty `Hooks` + `Context` stub
* `scaffold/lowering/include/.../lowering/visitor_api.hpp` — empty visitor interface stub
* `scaffold/lowering/include/.../lowering/default_visitor.hpp` — empty default visitor stub
* `scaffold/lowering/include/.../lowering/bir_lowerer.hpp` — empty BIR lowerer stub
* `scaffold/lowering/include/.../lowering/lower_hook_registry.hpp` — empty header
* `scaffold/lowering/include/.../lowering/postorder.hpp` — `collectPostOrder` utility

### Tools

Writes into `out/generated/languages/<lang>/tools/<lang>/`:

* `cli/main.cpp` — entry point; registers lex, parse, compile commands; prints banner
* `cli/args.hpp` — `ArgvPack` / `make_argv` utility for cxxopts subcommand parsing
* `cli/registry.hpp` — `Registry` class declaration
* `cli/registry.cpp` — `Registry` method implementations
* `commands/lex_command.hpp` — `make_lex_command()` factory declaration
* `commands/lex_command.cpp` — `LexCmd` class delegating to `bucle::cli::cmd::run_lex`
* `commands/parse_command.hpp` — `make_parse_command()` factory declaration
* `commands/parse_command.cpp` — `ParseCmd` class delegating to `bucle::cli::cmd::run_parse`
* `commands/compile_command.hpp` — `make_compile_command()` factory declaration
* `commands/compile_command.cpp` — `CompileCmd` class with `--emit ll|bc|obj|exe`,
  `-O 0..3`, `--output-dir`, pass override, and verification flags;
  delegates to `bucle::cli::cmd::run_compile`

CMakeLists.txt requires no changes for tools generation: `bucle_add_cut_cli` already
globs `tools/<lang>/cli/*.cpp` and `tools/<lang>/commands/*.cpp` automatically.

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
bucle submit --language pascalli --what lowering
bucle submit --language pascalli --what lexer
bucle submit --language pascalli --what parser
bucle submit --language pascalli --what init          # submit-safe init wiring
bucle submit --language pascalli --what init-scaffold # bootstrap-only stubs (new languages only)
bucle submit --language pascalli --what tools         # CLI tool layer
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
