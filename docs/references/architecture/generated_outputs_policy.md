<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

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
| formatter generated C++ | `languages/<lang>/fmt/<lang>_fmt.json`, manifest `fmt.defaults`, formatter emitters under `src/gen/` |
| init wiring and bootstrap scaffold | manifest `init` and `scaffold` blocks, init emitters under `src/gen/` |
| cut CLI tools | manifest `tools` block, tool emitters under `src/gen/` |
| template scaffold text | `.tpl` files under `src/gen/templates/` |
| CLI generation behavior | `src/tools/bucle/commands/gen_command.*` |
| submit behavior | language manifest `submit` block and `submit_command.*` |

## Generator Contract

`bucle gen` reads the resolved language manifest and writes development-side
outputs only. It does not compile generated files or promote them into the
stable language tree.

The command supports these generated artifact families:

* `ast`
* `sem`
* `lower`
* `init`
* `tools`
* `fmt`
* `lexer`
* `parser`

By default, manifest `enabled` flags select the outputs. The corresponding CLI
`--<artifact> ON|OFF` options override those flags.

The optional positional selectors `ast`, `sem`, `lower`, `init`, `tools`, and
`fmt` narrow generation to that artifact before CLI overrides are applied.
The legacy `lexer` and `parser` selectors only toggle the lexer/parser pair;
they do not disable other manifest-enabled artifact families.

Lexer/parser generation and grammar diagnostics compile `grammar.main`.
Parser generation and parser-IR dump options also build parser IR before
emission. AST, semantic, lowering, init, tools, and formatter generation do
not require grammar compilation unless lexer/parser generation or diagnostics
are selected at the same time.

## Output Roots

Lexer and parser outputs use `generator.outRoot`, which defaults to:

```text
out/generated/languages/<lang>
```

Other artifact families use their own output roots with defaults under the
same language root:

| Artifact | Manifest block | Default output root |
|---|---|---|
| AST | `ast` | `out/generated/languages/<lang>/ast` |
| semantic passes | `sem` | `out/generated/languages/<lang>/sem` |
| lowering engine | `lower` | `out/generated/languages/<lang>/lowering` |
| init wiring | `init` | `out/generated/languages/<lang>/init` |
| cut CLI tools | `tools` | `out/generated/languages/<lang>/tools` |
| formatter | formatter package, then `fmt` fallback | `out/generated/languages/<lang>/fmt` |

Init generation also emits composition adapters at stable-relative paths:

```text
sem/src/semantic_registry.generated.cpp
sem/include/bucle/langs/<lang>/sem/semantic_registry.generated.hpp
lowering/src/lowering_registry.generated.cpp
lowering/include/bucle/langs/<lang>/lowering/lowering_registry.generated.hpp
```

These are indexed as `sem` and `lowering`, not as `init`, so targeted submit
promotes them without touching protected interface control panels.

Formatter generation loads `fmt.main`, applies manifest `fmt.defaults`, fills
the generated namespace and output root when absent from the formatter
package, validates the package, and then emits C++.

## Exact Generated Inventory

Every successful generation run writes:

```text
out/generated/languages/<lang>/generated_files.json
```

The index is assembled from files explicitly reported by the emitters used in
that run. The generator does not recursively scan output directories. This
prevents stale development-side files from being mistaken for current
generated output.

Each indexed record contains:

```json
{
  "artifact": "lowering",
  "src": "out/generated/languages/<lang>/lowering/src/package.cpp",
  "dst": "languages/<lang>/lowering/src/package.cpp"
}
```

Paths are classified through the manifest's most-specific `submit.artifacts`
mapping. Bootstrap-only mappings are excluded from the ordinary index.
Duplicate emitted sources, duplicate destinations, missing reported files, and
index-write failures are fatal generation errors.

## Generator Cleanup

Generation cleanup is opt-in and narrowly scoped. `generator.clean`,
`generator.lexer.clean`, or `generator.parser.clean` can reset the generated
`lexer/` or `parser/` directory before those artifacts are emitted.

The generator command does not reset AST, semantic, lowering, init, tools, or
formatter output roots. Cleanup during generation is separate from
`bucle submit --clean`.

## Regeneration Rule

When a generated file reveals the desired fix:

1. identify the canonical generator or source input
2. change the canonical source
3. regenerate the affected artifacts
4. rebuild if the generated artifact participates in compilation
5. revalidate the narrowest affected behavior

## Submit Policy

`bucle submit` promotes generated artifacts into the stable language tree using
the exact `generated_files.json` inventory emitted by `bucle gen`. Before
touching the filesystem, submit validates the schema version, language id,
record shape, generated-source containment, stable-destination containment,
source existence, duplicate destinations, and handwritten collisions.

Successful promotion persists the merged submitted inventory at:

```text
languages/<lang>/.bucle/generated_files.lock.json
```

Targeted submits replace only the selected artifact slice in this stable lock.
Other previously promoted artifact records remain present.

Safe patterns:

```text
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what sem
bucle submit --language <lang> --what lowering
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what fmt
bucle submit --language <lang> --what all
```

`--clean` never removes directories recursively. It removes only obsolete files
that were listed by the previous stable submitted lock for the selected
artifact set and are absent from the current generated inventory. Handwritten
files and unindexed files are never cleanup candidates.

Ordinary `--what all` submission is supported for schema-v2 PASCALLI, BUBAS,
and BUCHAR. Protected interface wrappers are handwritten inputs. Semantic and
lowering composition adapters are separate generated artifacts under `sem/`
and `lowering/`.

## Manifest Fields

Language manifests describe generated roots and submit mappings:

* `schemaVersion`
* `inputs`
* `artifacts`
* `ownership.handwritten.sources`
* `ownership.handwritten.headers`
* `ownership.handwritten.resources`
* `ownership.handwrittenBuildFiles`
* `ownership.generatedBuildFiles`
* `composition`
* `grammar.main`
* `grammar.includePaths`
* `generator.outRoot`
* `generator.enabled.lexer`
* `generator.enabled.parser`
* `generator.clean`
* `generator.lexer.clean`
* `generator.parser.clean`
* `ast.outRoot`
* `sem.outRoot`
* `lower.outRoot`
* `init.outRoot`
* `tools.outRoot`
* `fmt.main`
* `fmt.outRoot`
* `fmt.defaults`
* `bootstrap.enabled`
* `bootstrap.root`
* `bootstrap.policy`
* `submit.sourceRoot`
* `submit.destRoot`
* `submit.artifacts`

The artifact names are manifest-defined. Schema-v2 ordinary generation uses:

* `ast`
* `sem`
* `lowering`
* `lexer`
* `parser`
* `cmake`
* `tools`
* `fmt`

See [Language Generation and Submit Contract](language_generation_contract.md)
for the exact reset sequence and
[JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md)
for accepted manifest and package keys.

## Bootstrap Policy

`bucle bootstrap --language <lang>` generates one-time scaffold files under:

```text
out/generated/languages/<lang>/bootstrap/
```

It writes a separate exact `bootstrap_files.json` inventory and copies only
those files into the stable language tree. Existing destinations are skipped
unless `--force` is supplied. `--dry-run` reports intended stable-tree changes
without copying. Bootstrap files never appear in ordinary
`generated_files.json` and are never submitted by `bucle submit`.

## Dev and Stable Mode

Dev mode builds from generated output where the relevant source-mode variable
selects it.

Stable mode builds from `languages/<lang>/...`.

Promotion from Dev output to Stable tree should be deliberate and artifact
scoped.
