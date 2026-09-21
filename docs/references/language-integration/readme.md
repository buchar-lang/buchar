<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Language Integration References

Language integration references describe how frontends connect to BUCLE through
manifests, providers, source modes, and per-language pipeline wiring.

## References

* [Language Manifest Reference](language_manifest_reference.md)
* [JSON Sources of Truth Reference](json_sources_of_truth_reference.md)
* [Language Generation and Submit Contract](../architecture/language_generation_contract.md)
* [Provider Registry Reference](provider_registry_reference.md)
* [Source Mode Reference](source_mode_reference.md)
* [Pascalli Pipeline Reference](pascalli_pipeline_reference.md)
* [Buchar Pipeline Reference](buchar_pipeline_reference.md)

## Integration Model

A language integration is split across several authority points:

* the language tree under `languages/<lang>/`
* generated development outputs under `out/generated/languages/<lang>/`
* the language manifest
* the CMake source-mode configuration
* provider adapter registration
* optional semantic and lowering packages
* optional language initialization callbacks

The `bucle` executable is the fused entry point. It links all enabled language
providers and is the only command that may expose both hardcoded and dynamic
pipeline modes. Per-language cut CLIs such as `pascalli` and `buchar` are
hardcoded entry points for their own language.
