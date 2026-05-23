# Generated Outputs Policy

This document defines how generated development outputs are used in BUCLE.

## Source Files

* `docs/cli/gen.md`
* `docs/cli/submit.md`
* `docs/concepts/generated_source_code_vs_development_outputs.md`
* `CMakeLists.txt`
* `languages/*/manifest.json`
* `src/tools/bucle/commands/gen_command.cpp`
* `src/tools/bucle/commands/submit_command.*`
* `src/gen/`
* `src/gen/templates/`

## Rule

Files under `out/generated/` are development-side generated outputs. They are
not the final source of truth.

Files under `out/build/` are build artifacts. Do not edit them.

## What Generated Output Is For

Generated output is useful for:

* inspecting the concrete C++ emitted by generators
* diagnosing generator bugs
* confirming that a source input or generator change emits the expected code
* building Dev-mode frontends

Generated output is not acceptable as the only location of a final fix.

## Canonical Fix Locations

| Generated behavior | Canonical source to inspect or change |
|---|---|
| lexer/parser output | `languages/<lang>/grammar/`, manifest generator config, parser/lexer emitters under `src/gen/` |
| AST classes/descriptors | `languages/<lang>/ast/<lang>_ast.json`, AST emitters under `src/gen/` |
| semantic generated C++ | `languages/<lang>/sem/<lang>_sem.json`, semantic emitters under `src/gen/`, shared sem helpers |
| lowering generated C++ | `languages/<lang>/lowering/<lang>_lower.json`, `src/gen/emit_lower_package.cpp`, lowering ops |
| template scaffold text | `.tpl` files under `src/gen/templates/` |
| CLI generation behavior | `src/tools/bucle/commands/gen_command.*` |
| submit behavior | language manifest `submit` block and `submit_command.*` |

## Regeneration Rule

When a generated file reveals the desired fix:

1. identify the canonical generator or source input
2. change the canonical source
3. regenerate the affected artifacts
4. rebuild if the generated artifact participates in compilation
5. revalidate the narrowest affected behavior

## Submit Policy

`bucle submit` promotes generated artifacts into the stable language tree using
the selected language manifest.

Safe patterns:

```text
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what sem
bucle submit --language <lang> --what lowering
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what all
```

Do not combine `--clean` with `--what all`.

The clean step removes destination subtrees before copying. A language tree can
contain canonical files that are not regenerated, including lowering hooks,
interface code, grammar files, manifests, and tool-specific files.

`--backup` is also discouraged on Windows because recursive backup paths can
exceed path-length limits.

## Manifest Fields

Language manifests describe generated roots and submit mappings:

* `generator.outRoot`
* `ast.outRoot`
* `sem.outRoot`
* `lower.outRoot`
* `submit.sourceRoot`
* `submit.destRoot`
* `submit.artifacts`

The artifact names are manifest-defined. Common names include:

* `ast`
* `sem`
* `lowering`
* `lexer`
* `parser`
* `init`
* `init-scaffold`
* `tools`

## Dev and Stable Mode

Dev mode builds from generated output where the relevant source-mode variable
selects it.

Stable mode builds from `languages/<lang>/...`.

Promotion from Dev output to Stable tree should be deliberate and artifact
scoped.
