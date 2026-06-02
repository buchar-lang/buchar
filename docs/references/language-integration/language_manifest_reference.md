# Language Manifest Reference

The language manifest describes the files and generated artifacts that belong
to a language frontend. The manifest is read by generator, submit, and compile
flows to locate grammar, AST, semantic, and lowering assets.

Canonical examples:

* `languages/pascalli/manifest.json`
* `languages/buchar/manifest.json`
* `languages/bubas/manifest.json`

Related references:

* [Source Mode Reference](source_mode_reference.md)
* [Provider Registry Reference](provider_registry_reference.md)
* [Semantic Package Reference](../semantics/semantic_package_reference.md)
* [Lowering Package Reference](../lowering/lowering_package_reference.md)

## Top-Level Fields

| Field | Purpose |
| --- | --- |
| `schemaVersion` | Manifest ownership schema. PASCALLI and BUBAS use schema version `2`; BUCHAR remains legacy until its migration stage. |
| `language` | Stable language key used by CLI, provider registration, generated files, and package lookup. |
| `version` | Language manifest version string. |
| `acronym` | Human-facing short name used by some generated or displayed artifacts. |
| `inputs` | Canonical grammar, AST, semantic, lowering, and optional formatter inputs. |
| `grammar` | Grammar source paths used by lexer/parser generation. |
| `ast` | AST source, schema, generated node, and registration paths. |
| `sem` | Semantic package and generated semantic pass outputs. |
| `lower` | Lowering package and generated lowering outputs. |
| `generator` | Generator-side output paths. |
| `init` | Generated language initialization outputs. |
| `scaffold` | Optional scaffold metadata for generated project files. |
| `tools` | Per-language cut CLI source paths. |
| `artifacts` | Schema-v2 generated artifact-family policy. |
| `ownership` | Schema-v2 protected handwritten files and generated/handwritten build inputs. |
| `composition` | Schema-v2 language-specific registration entry points. |
| `submit` | Mapping from generated outputs to stable language-tree destinations. |

## Schema-V2 Ownership

Schema-v2 manifests declare:

* `inputs` for canonical grammar and JSON contracts;
* `artifacts` for generated-family policy;
* `ownership.handwritten.sources`, `headers`, and `resources` for protected files;
* `ownership.handwrittenBuildFiles` for handwritten provider-adapter build inputs;
* `ownership.generatedBuildFiles` for generated provider-adapter build inputs;
* `composition` for language-specific registration entry points.

PASCALLI and BUBAS are migrated examples. Legacy manifests continue to use
`integration.handwrittenSources` and `integration.generatedSources`.

Not every language has every section. `pascalli` has AST, semantic, and
lowering sections. `buchar` currently has grammar, generator, and submit
sections in the manifest and keeps more of its pipeline as language-tree C++.
`bubas` has grammar and AST integration but disables semantic generation.

## Grammar Section

The `grammar` section identifies grammar inputs consumed by `bucle gen`.
Typical entries name the grammar file and may describe auxiliary lexer or
parser inputs depending on the language.

Generated parser and lexer artifacts are not the stable source of truth while
working in `Dev` mode. They are copied into stable language trees only through
controlled submit operations.

## AST Section

The `ast` section describes AST schema files, generated AST node headers and
sources, and language-specific AST registration code. These outputs connect
language-shaped AST classes to the BUCLE AST engine.

The generated AST registration entry is later called by the language provider
through `Provider::register_ast_nodes`.

## Semantic Section

The `sem` section points at semantic package inputs and generated semantic C++
outputs. In dynamic mode, `bucle compile --mode dynamic --language <lang>`
needs a semantic package path for languages that use package-driven semantics.

The dynamic semantic interpreter validates and executes the package. The
hardcoded path uses generated C++ passes registered during language
initialization. Both paths must produce equivalent semantic facts.

See [Semantic Dynamic/Hardcoded Parity](../semantics/semantic_dynamic_hardcoded_parity.md).

## Lowering Section

The `lower` section points at the lowering package and generated lowering C++
outputs. Dynamic lowering interprets package node hooks. Hardcoded lowering
uses generated C++ functions registered as the language AST-to-BIR lowerer.

The package path is optional for languages that do not yet have dynamic
lowering. If it is absent, compile setup clears the dynamic lowering package
path rather than inventing one.

See [Lowering Dynamic/Hardcoded Parity](../lowering/lowering_dynamic_hardcoded_parity.md).

## Init Section

The `init` section describes generated language initialization sources.
Language initialization is where a frontend registers pass aliases, default
pass plans, semantic passes, lowerers, and other language-specific callbacks.

Generated init files are linked through the language provider adapter object
targets or language frontend libraries, depending on the language and source
mode.

## Submit Section

The `submit` section maps generated outputs into their stable locations under
`languages/<lang>/`.

Safe usage rules:

* Use `bucle submit --language <lang> --what lowering` for lowering-only output.
* Use `bucle submit --language <lang> --what sem` for semantic-only output.
* `--clean` removes only obsolete files listed by the previous submitted lock;
  it never recursively deletes stable language directories.
* PASCALLI and BUBAS support full `--what all` factory-reset submission.
* Continue using targeted submits for BUCHAR. Full submission fails safely
  while its generated `init` interface wrappers collide with protected
  handwritten files.

See [Generated Outputs Policy](../architecture/generated_outputs_policy.md).

## Manifest Consumers

| Consumer | Manifest Use |
| --- | --- |
| `bucle gen` | Reads grammar, AST, semantic, lowering, init, and generator paths to produce development outputs. |
| `bucle submit` | Uses submit mappings to copy generated outputs into stable language trees. |
| `bucle compile` | Uses semantic and lowering package paths for dynamic mode setup. |
| CMake language fragments | Include generated or stable language sources depending on source mode. |

When adding a new generated artifact family, update the manifest, generator,
submit mapping, and CMake/source-mode wiring together.
