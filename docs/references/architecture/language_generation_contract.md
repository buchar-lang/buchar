<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Language Generation and Submit Contract

This is the operator contract for regenerating a language tree while preserving
handwritten language code. Read it before changing `manifest.json`, running
`bucle gen`, or promoting generated files.

## Ordinary Factory Reset

PASCALLI, BUBAS, and BUCHAR use manifest schema version `2`. Their supported
ordinary reset is:

```text
bucle gen --language <lang>
bucle submit --language <lang> --what all
```

The first command recreates every manifest-enabled non-bootstrap artifact below
`out/generated/languages/<lang>/` and writes an exact inventory:

```text
out/generated/languages/<lang>/generated_files.json
```

The second command promotes only files listed by that inventory. It does not
scan generated directories recursively and does not copy or delete any
unindexed path.

## Ownership Boundary

Each schema-v2 `languages/<lang>/manifest.json` separates:

| Category | Manifest authority | Treatment |
| --- | --- | --- |
| canonical inputs | `inputs`, grammar, AST, sem, lower, optional fmt sections | edited by hand; consumed by generators |
| protected files | `ownership.handwritten.sources`, `headers`, `resources` | edited by hand; never submitted |
| handwritten CMake inputs | `ownership.handwrittenBuildFiles` | protected files compiled into the provider adapter |
| generated CMake inputs | `ownership.generatedBuildFiles` | regenerated files compiled from the selected Dev or Stable root |
| generated artifact mappings | `submit.artifacts` | classify emitted files and map them into the stable tree |

Generation rejects missing protected files, a handwritten build file not listed
as protected, and generated build paths that collide with protected paths.
Submit performs a second handwritten-collision check before modifying the
stable tree.

## Exact Generation Steps

`bucle gen --language <lang>`:

1. loads and validates `languages/<lang>/manifest.json`;
2. generates enabled AST, semantic, lowering, lexer, parser, init/CMake, tools,
   and optional formatter families;
3. generates semantic and lowering composition adapters during init generation;
4. collects only paths explicitly reported by emitters;
5. maps each path through the most-specific `submit.artifacts` entry;
6. rejects missing outputs, unmapped outputs, duplicate sources, and duplicate
   destinations;
7. writes deterministic `generated_files.json`.

For schema-v2 languages, ordinary init generation writes:

```text
init/cmake/<lang>_init.cmake
sem/include/bucle/langs/<lang>/sem/semantic_registry.generated.hpp
sem/src/semantic_registry.generated.cpp
lowering/include/bucle/langs/<lang>/lowering/lowering_registry.generated.hpp
lowering/src/lowering_registry.generated.cpp
```

The composition adapters are indexed as `sem` and `lowering`. The CMake
fragment is indexed as `cmake`. There is no ordinary schema-v2 submit artifact
named `init`.

## Exact Submit Steps

`bucle submit --language <lang> --what <artifact>|all [--clean]`:

1. loads `generated_files.json`;
2. requires inventory schema version `1` and matching language id;
3. validates every indexed source and destination before stable-tree mutation;
4. rejects missing sources, path escapes, duplicate paths, and protected-file
   collisions;
5. copies the selected artifact records;
6. optionally removes obsolete selected-artifact files listed by the previous
   stable lock but absent from the new inventory;
7. persists the merged promoted inventory:

```text
languages/<lang>/.bucle/generated_files.lock.json
```

`--clean` is optional and previous-lock-only. It removes individual obsolete
indexed files. It never recursively deletes directories and never removes
unindexed handwritten files. `bucle submit` has no `--backup` option; use Git
for history.

Targeted submit remains useful for narrow changes:

```text
bucle submit --language <lang> --what ast
bucle submit --language <lang> --what sem
bucle submit --language <lang> --what lowering
bucle submit --language <lang> --what cmake
bucle submit --language <lang> --what lexer
bucle submit --language <lang> --what parser
bucle submit --language <lang> --what tools
bucle submit --language <lang> --what fmt
```

## Bootstrap Is Separate

Use this only when creating handwritten starting files for a new language:

```text
bucle bootstrap --language <lang>
```

Bootstrap writes `out/generated/languages/<lang>/bootstrap/bootstrap_files.json`
and copies scaffold files directly into the stable tree. Existing destinations
are skipped unless `--force` is supplied. Review an established tree with:

```text
bucle bootstrap --language <lang> --dry-run --force
```

Bootstrap output never appears in ordinary `generated_files.json` and is never
promoted by `bucle submit`.

## Composition Contract

Ordinary generation produces adapters that connect handwritten language code:

```text
<lang>_control_panel.cpp
-> register_<lang>_semantic_extensions()
-> sem JSON extensions.hookRegistrar

<lang>_control_panel.cpp
-> lower JSON extensions.opcodeRegistrar
-> registerDynamicLowerer
-> optional registerLangOpcodeDispatcher + registerLanguageOpcodes
-> lower JSON extensions.runtimeRegistrar
```

The generated CMake fragment compiles `ownership.handwrittenBuildFiles` from
the stable language tree and `ownership.generatedBuildFiles` from independently
selected semantic and lowering Dev/Stable roots.

## Current Languages

| Language | Ordinary artifacts | Language-specific detail |
| --- | --- | --- |
| PASCALLI | `lexer`, `parser`, `ast`, `sem`, `lowering`, `cmake`, `tools`, `fmt` | full semantic package; `resolve-uses` semantic bridge; Tier A/B lowering only |
| BUBAS | `lexer`, `parser`, `ast`, `sem`, `lowering`, `cmake`, `tools`, `fmt` | semantic package generation disabled but semantic adapter emitted by init; language-owned Tier-C lowering; formatter enabled |
| BUCHAR | `lexer`, `parser`, `ast`, `sem`, `lowering`, `cmake`, `tools` | generated semantic package; language-owned Tier-C lowering; formatter not configured |

Query current manifest flags and JSON entry counts with
[Live Repository Inventory](../development/live_repository_inventory.md).

## Completion Check

After a generator, manifest, or JSON contract change:

```text
python tests/harness/python/check_regen_idempotence.py
```

The harness performs two ordinary reset cycles for all three languages,
requires byte-identical generated output, verifies Dev/Stable submitted-file
equivalence, and confirms protected handwritten files remain unchanged.

See also:

* [JSON Sources of Truth Reference](../language-integration/json_sources_of_truth_reference.md)
* [Generated Outputs Policy](generated_outputs_policy.md)
* [Regeneration Workflow](../development/regeneration_workflow.md)
* [`bucle gen`](../../cli/gen.md)
* [`bucle submit`](../../cli/submit.md)
