# Buchar Pipeline Reference

BUCHAR is the primary language target of the repository. Its current BUCLE
integration is more conservative than Pascalli: parser/lexer generation and
provider registration exist, while the complete reusable semantic and lowering
pipeline is still being evolved.

Canonical files:

* `languages/buchar/manifest.json`
* `languages/buchar/interface/src/provider_adapter.cpp`
* `languages/buchar/ast/`
* `languages/buchar/grammar/`
* `languages/buchar/tools/`

Related references:

* [Language Manifest Reference](language_manifest_reference.md)
* [Source Mode Reference](source_mode_reference.md)
* [Provider Registry Reference](provider_registry_reference.md)
* [Pascalli Pipeline Reference](pascalli_pipeline_reference.md)

## Current Integration Shape

The Buchar manifest currently focuses on:

* grammar inputs
* generator outputs
* submit mappings

The Buchar language tree also contains AST, interface, tools, and stable
frontend sources used by CMake and the cut CLI workflow.

## Provider Adapter

`BucharHardcodedProvider` implements the language provider interface.

Responsibilities:

* returns the `buchar` language key
* provides the Buchar lexer spec
* parses files through `BucharParser`
* sets the AST language key on parsed units
* registers Buchar AST node factories with the BUCLE AST registrar
* registers itself with `BUCLE_REGISTER_PROVIDER("buchar", ...)`

The provider adapter object must be linked into `bucle` and the `buchar` cut
CLI for provider registration to execute.

## Control Panel Status

Buchar currently keeps control-panel style registration in the provider adapter
translation unit. It includes an AST-to-BIR lowerer registration point, but the
lowering function is a stub.

This means Buchar is wired into the provider/language registry infrastructure,
but it should not be treated as the canonical example of the completed
semantic/lowering architecture. Pascalli is the better reference for that full
pipeline today.

## Source Modes

Buchar participates in the same CMake source-mode system as other languages:

* `BUCLE_LANG_BUCHAR_SOURCE=Dev` selects generated parser/lexer outputs where
  configured.
* `BUCLE_LANG_BUCHAR_SOURCE=Stable` selects stable sources under
  `languages/buchar/`.
* `BUCLE_LANG_BUCHAR_SOURCE=Off` skips the hardcoded frontend target.

The repository development preset enables Buchar in `Dev` mode. The stable
release preset enables Buchar in `Stable` mode.

## Cut CLI Role

The `buchar` cut CLI is a hardcoded language-specific entry point. It should
not expose dynamic mode selection. Dynamic pipeline work belongs in the fused
`bucle` CLI with an explicit language key:

```text
bucle compile --mode dynamic --language buchar ...
```

Only add this runtime path when the required Buchar semantic and lowering
packages and parity validation are in place.

## Development Guidance

When extending Buchar toward the full BUCLE pipeline:

* keep Buchar language policy under `languages/buchar/`
* move reusable compiler infrastructure into BUCLE `src/` and `include/`
* follow the Pascalli pattern for semantic package, generated passes, lowering
  package, and language init
* preserve dynamic/hardcoded parity from the first working implementation
* do not complete a fix only in `out/generated/`

New Buchar semantic or lowering behavior should be designed with the same
pipeline contract used by Pascalli:

```text
source -> AST -> semantic context -> BIR -> LLVM IR/object/executable
```
