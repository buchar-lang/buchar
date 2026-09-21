<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Provider Registry Reference

The provider registry is the runtime lookup table that connects a language key
such as `pascalli` or `buchar` to a hardcoded language frontend.

Canonical files:

* `include/bucle/compiler/frontend/lang/provider.hpp`
* `include/bucle/compiler/frontend/lang/provider_registry.hpp`
* `include/bucle/compiler/frontend/lang/language_init.hpp`
* `src/compiler/frontend/lang/provider_registry.cpp`
* `src/compiler/frontend/lang/language_init.cpp`
* `languages/*/interface/src/provider_adapter.cpp`

Related references:

* [Source Mode Reference](source_mode_reference.md)
* [Pascalli Pipeline Reference](pascalli_pipeline_reference.md)
* [Buchar Pipeline Reference](buchar_pipeline_reference.md)

## Provider Interface

`bucle::frontend::lang::Provider` is the language frontend interface used by
the fused `bucle` CLI and by language compilation helpers.

| Method | Purpose |
| --- | --- |
| `language_key()` | Returns the stable language key. |
| `manifest()` | Optionally returns manifest metadata. |
| `lexer_spec()` | Returns the language lexer specification. |
| `make_parser()` | Optionally creates a parser object. |
| `parse_file(...)` | Parses a source file using the provider's default lexer spec. |
| `parse_file_with_spec(...)` | Parses a source file using an explicit lexer spec. |
| `register_ast_nodes(...)` | Registers language AST node factories with a `LangRegistrar`. |
| `init_language()` | Optional provider-local initialization fallback. |

The provider owns frontend entry behavior, not semantic or lowering policy by
itself. Semantic and lowering behavior are registered by language
initialization or by language-specific C++ files that are linked into the
binary.

## Provider Registry

`ProviderRegistry` is a singleton registry with three operations:

| Operation | Meaning |
| --- | --- |
| `register_factory(key, factory)` | Adds a provider factory for a language key. Duplicate keys are rejected. |
| `make(key)` | Constructs a provider for the requested language key. |
| `keys()` | Lists registered language keys. |

Provider adapters normally register with:

```cpp
BUCLE_REGISTER_PROVIDER("pascalli", PascalliHardcodedProvider)
```

The macro creates static registration code in the provider adapter translation
unit. For the registration to happen, the adapter object file must be linked
into the executable.

## Provider Adapter Linking

Provider adapters are built as object targets and linked into:

* the fused `bucle` executable
* the relevant per-language cut CLI

This link step is essential. A provider adapter that compiles but is not linked
will not run its static registrar, so `ProviderRegistry::make("<lang>")` will
fail.

CMake handles this through language frontend setup and explicit provider
adapter object target linkage. See [Source Mode Reference](source_mode_reference.md).

## Language Init Registry

Language initialization is separate from provider registration.

`language_init.hpp` exposes:

| API | Purpose |
| --- | --- |
| `register_language_init(key, fn)` | Registers an initialization callback. |
| `has_language_init(key)` | Checks whether a language init callback exists. |
| `initLanguage(key)` | Runs language initialization once. |
| `BUCLE_REGISTER_LANGUAGE_INIT(KEY, FN)` | Static registration macro for init callbacks. |

`initLanguage` is idempotent. It records initialized language keys and returns
without re-running initialization on later calls.

If no explicit language init callback exists, `initLanguage` tries the provider
fallback path: it constructs the provider and calls `Provider::init_language()`.

## What Belongs in Language Init

Language init is the right place to register language-level runtime behavior:

* AST pass aliases
* default pass plans
* hardcoded semantic pass functions
* generated semantic package entry points
* hardcoded AST-to-BIR lowerers
* generated lowering package entry points

For example, Pascalli uses a control panel source file to register pass aliases,
semantic passes, default semantic pass order, and the hardcoded AST-to-BIR
lowerer.

## Parity Rule

Provider registration must not split dynamic and hardcoded behavior. The
provider should supply the same AST shape and language key regardless of the
outer pipeline mode. Dynamic and hardcoded differences belong in semantic and
lowering execution paths, and those paths must be verified for parity.
