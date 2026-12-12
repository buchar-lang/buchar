<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# JSON Sources of Truth Reference

This page is the compact schema reference for language generation and pipeline
composition. It distinguishes canonical JSON inputs from generated operational
inventories and identifies which fields are enforced by current loaders.

## Canonical JSON Files

| File | Purpose |
| --- | --- |
| `languages/<lang>/manifest.json` | generation selection, protected ownership, generated build inputs, composition metadata, submit mappings |
| `languages/<lang>/ast/<lang>_ast.json` | AST classes, fields, registration batches, visitor integration |
| `languages/<lang>/sem/<lang>_sem.json` | dynamic semantic package and hardcoded semantic pass generation |
| `languages/<lang>/lowering/<lang>_lower.json` | AST-node to lowering-op map, Tier C declarations, generated hardcoded lowerer |
| `languages/<lang>/fmt/<lang>_fmt.json` | optional formatter program; present for PASCALLI and BUBAS |

Grammar `.bg` files are canonical inputs but are not JSON.

## Manifest Schema Version 2

### Identity and Input Index

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `schemaVersion` | integer `2` | enables protected ownership and exact indexed submit contract |
| `language` | non-empty language key | must match the CLI language for submit and bootstrap |
| `version` | string | descriptive language version |
| `acronym` | string | banner text for generated files |
| `inputs.grammar` | repo-relative path | canonical input index |
| `inputs.ast` | repo-relative path | canonical input index |
| `inputs.sem` | repo-relative path | canonical input index |
| `inputs.lower` | repo-relative path | canonical input index |
| `inputs.fmt` | repo-relative path | optional formatter input index |

`inputs` is the concise ownership index. Concrete generator consumers read the
corresponding sections below.

### Generator Families

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `grammar.main` | `.bg` path | primary grammar source |
| `grammar.includePaths` | array of paths | grammar module search paths |
| `ast.enabled`, `sem.enabled`, `lower.enabled`, `init.enabled`, `tools.enabled`, `fmt.enabled` | boolean | default family selection for `bucle gen --language <lang>` |
| `ast.main`, `sem.main`, `lower.main`, `fmt.main` | JSON path | package loaded for the family |
| `ast.outRoot`, `sem.outRoot`, `lower.outRoot`, `init.outRoot`, `tools.outRoot`, `fmt.outRoot` | generated-tree path | family output root |
| `generator.outRoot` | generated-tree path | shared lexer/parser output root |
| `generator.enabled.lexer`, `.parser` | boolean | lexer/parser default selection |
| `generator.clean`, `generator.lexer.clean`, `generator.parser.clean` | boolean | opt-in generated lexer/parser-root cleanup only |
| `generator.lexer.ns`, `.func` | C++ namespace and function strings | generated lexer factory identity |
| `generator.lexer.out.cpp`, `.hpp` | output paths | generated lexer output locations |
| `generator.lexer.spec` | lexer-engine JSON object | delimiter, comment, directive, newline, and include behavior |
| `generator.parser.ns`, `.class` | C++ namespace and class strings | generated parser identity |
| `generator.parser.scaffold` | output-path object | parser header/source and token-header paths |
| `generator.parser.rules` | rule-emission object | output directory, split mode, banner, and common-header settings |
| `generator.parser.dump` | diagnostic object | parser-IR diagnostic defaults |
| `tools.binaryName` | string | cut CLI display name |
| `tools.explain` | boolean | register the cut CLI's `explain` subcommand; default false |
| `tools.examples` | boolean | register the cut CLI's `examples` subcommand; default false |

`artifacts.<name>` records the declared generated families. Current manifests
use `{ "enabled": boolean, "inventory": "emitter"|"fixed", "root": path }`.
These fields document artifact policy; actual ordinary index classification is
performed by `submit.artifacts`.

### Protected Ownership and CMake Inputs

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `ownership.handwritten.sources` | array of stable-relative paths | protected handwritten implementation files |
| `ownership.handwritten.headers` | array of stable-relative paths | protected handwritten headers |
| `ownership.handwritten.resources` | array of stable-relative paths | protected JSON, grammar, docs, and other resources |
| `ownership.handwrittenBuildFiles` | array of protected paths | stable files compiled into provider-adapter CMake target |
| `ownership.generatedBuildFiles` | array of generated paths | generated files compiled from selected semantic/lowering roots |

Every protected path must exist. Every handwritten build file must also appear
in one of the protected arrays. A generated build file must not collide with a
protected path.

`composition` is a human-readable index of important language integration
entry points: `providerAdapter`, `languageInit`, `hardcodedLoweringEntrypoint`,
`semanticRegistrar`, `dynamicLowerer`, and `runtimeRegistrar`. Current
generation uses sem/lower package `extensions` for adapter emission; keep both
descriptions consistent.

### Submit and Bootstrap

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `submit.cleanup` | exactly `"previous-index-only"` | required schema-v2 cleanup policy |
| `submit.sourceRoot` | generated root, normally `out/generated/languages/${language}` | base for artifact classification |
| `submit.destRoot` | stable root, normally `languages/${language}` | promotion base |
| `submit.artifacts.<name>.from` | source-relative path | generated artifact root |
| `submit.artifacts.<name>.to` | stable-relative path | destination artifact root |
| `submit.artifacts.<name>.bootstrapOnly` | optional boolean | excludes matching output from ordinary inventory |
| `submit.defaultArtifacts` | artifact-name array | documented default family list |
| `submit.backup`, `submit.clean` | booleans | compatibility metadata; CLI behavior is controlled by explicit options |
| `bootstrap.enabled` | boolean | enables one-time scaffold command |
| `bootstrap.root` | exactly `out/generated/languages/${language}/bootstrap` after expansion | dedicated scaffold output root |
| `bootstrap.policy` | `"create-if-absent"` convention | documents default skip-existing behavior |
| `scaffold.enabled` | boolean | enables bootstrap scaffold emission |
| `scaffold.lowerContextComment` | string | comment inserted into generated starting context header |

## AST JSON

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `language`, `cppNamespace`, `visitorNamespace`, `visitorName`, `acceptHookHeader`, `acceptHookMacro` | required strings | generated AST and visitor identities |
| `batches` | required array | output batches |
| `batches[].name` | required string | generated batch header/source basename |
| `batches[].registerFunction` | required string | batch node registrar |
| `batches[].nodes` | required array | AST class definitions |
| `nodes[].name` | required string | C++ AST class name |
| `nodes[].registrationName` | optional string; defaults to `name` | factory registration name |
| `nodes[].fields` | required array | descriptors and storage |
| `fields[].name` | required string | field name |
| `fields[].kind` | `"scalar"` or `"child"` | scalar storage or child AST pointer |
| scalar `fields[].type` | `"string"`, `"bool"`, `"double"`, or `"int64"` | generated C++ scalar type |

## Semantic JSON

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `language`, `cppNamespace`, `generatedOutRoot` | strings | package identity and generated output |
| `contractVersion` | integer | package revision |
| `namePolicy.caseSensitive` | boolean | copied into semantic context identifier policy |
| `namePolicy.canonicalization` | string, currently data-only | documented canonicalization policy |
| `builtinTypes` | string array | names legal for builtin-type operands |
| `tables`, `hooks` | objects | opcode lookup tables and declared hook names |
| `extensions.hookHeader`, `.hookRegistrar` | strings | generated semantic adapter include and handwritten registrar call |
| `extensions.bridgePasses` | array | C++ pre-package passes required for dynamic parity |
| `bridgePasses[].name` | non-empty pass alias | pass registered before JSON interpretation |
| `bridgePasses[].phase` | currently `"pre-package"` | bridge execution phase |
| `bridgePasses[].preserveContextFields` | string array | context facts preserved across interpreter reset |
| `passes` | required array; may be empty | semantic pass program |
| `passes[].kind` | string metadata | pass classification |
| `passes[].requires` | earlier pass-name array | dependency ordering |
| `passes[].reads`, `.writes`, `.postconditions` | metadata arrays | declared semantic contract |
| `passes[].traversal.strategy` | `"walk"` | AST traversal strategy |
| `passes[].traversal.order` | `"preorder"` or `"postorder"` | visit order |
| `passes[].traversal.roots[].kind` | `"root"` | traversal starting point |
| `passes[].rules[].control` | `"continue"` or `"break_node_rules"` | rule flow |
| `passes[].rules[].match` | object with at least one of `all`, `any`, `none` | predicate clauses |
| `passes[].rules[].steps` | non-empty action array | semantic instructions |

Accepted semantic predicates and actions are listed in
[Semantic Instruction Vocabulary](../semantics/semantic_instruction_vocabulary.md).

## Lowering JSON

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `language`, `cppNamespace`, `generatedOutRoot` | strings | package identity and generated output |
| `contractVersion` | integer | package revision |
| `hooks` | object | declared named hooks |
| `nodeHooks` | required non-empty object | AST-node lowering map |
| `nodeHooks.<node>.mode` | `"expr"` or `"stmt"` | opcode allowlist and result treatment |
| `nodeHooks.<node>.steps` | instruction array | ordered lowering operations |
| `nodeHooks.<node>.hook` | declared hook name | alternate named hook path |
| `steps[].op` | legal shared or declared Tier C opcode | dynamic and generated hardcoded dispatch |
| `steps[].args` | object | opcode-specific parameters |
| `tierCOpcodes[]` | `{ "name": string, "kind": "expr"|"stmt" }` | language-owned op allowlist and generated registration |
| `extensions.dynamicLowererHeader`, `.dynamicLowererFn` | strings | generated adapter includes and registers dynamic lowerer |
| `extensions.runtimeHeader`, `.runtimeRegistrar` | strings | generated adapter includes and calls runtime registrar |
| `extensions.opcodeRegistrar` | string | generated adapter function name |
| `extensions.dispatcherFn` | optional string | Tier C dynamic dispatcher; enables Tier C allowlist registration |
| `extensions.contextType`, `.opcodeHeader` | optional strings | generated hardcoded engine Tier C context/header wiring |

Accepted shared lowering operations and their args are listed in
[Lowering Instruction Vocabulary](../lowering/lowering_instruction_vocabulary.md).

## Formatter JSON

| Key | Accepted value | Mechanism |
| --- | --- | --- |
| `language`, `cppNamespace`, `outRoot` | strings | formatter identity and output; generator fills namespace/root from manifest when absent |
| `contractVersion` | integer | package revision |
| `operatorPrecedence` | object of integer ranks | tighter-binding expressions have higher rank |
| `defaults.indentWidth`, `.maxLineWidth` | integers | compiled formatter defaults |
| `defaults.useTabs`, `.trailingNewline` | booleans | compiled formatter defaults |
| `defaults.keywordCase` | `"lower"`, `"upper"`, or `"preserve"` | keyword rendering |
| `nodes` | non-empty object | AST-node formatter map |
| `nodes.<node>.print` | instruction array | formatting program |
| `print[].op` | formatter opcode string | operation selected by loader |
| `print[].value`, `.field`, `.separator`, `.role` | opcode-dependent strings | normalized into instruction args |

See [Source Formatter System Reference](../architecture/fmt_system_reference.md)
for the formatter opcode table.

## Generated Operational Inventories

`out/generated/languages/<lang>/generated_files.json` and
`languages/<lang>/.bucle/generated_files.lock.json` use:

```json
{
  "schemaVersion": 1,
  "language": "<lang>",
  "generated": [
    {
      "artifact": "lowering",
      "src": "out/generated/languages/<lang>/lowering/src/package.cpp",
      "dst": "languages/<lang>/lowering/src/package.cpp",
      "sha256": "optional"
    }
  ]
}
```

`bootstrap/bootstrap_files.json` uses the same record shape with artifact
`"bootstrap"`. These inventories are generated operational truth, not files to
edit manually.

## Language-Specific Profile

| Language | Semantic JSON | Lowering JSON | Formatter JSON |
| --- | --- | --- | --- |
| PASCALLI | full package plus `resolve-uses` bridge preserving module-resolution fields | Tier A/B operations; empty `tierCOpcodes` | enabled |
| BUBAS | empty package; `sem.enabled` is `false`; semantic composition adapter still emitted by init | language context, dispatcher, runtime, and Tier-C operations | enabled |
| BUCHAR | generated semantic package with `hook_call` rules pointing to handwritten hooks | language context, dispatcher, runtime, and Tier-C operations | absent |

Query current manifest flags, `tierCOpcodes` entry counts, and unique names with
[Live Repository Inventory](../development/live_repository_inventory.md).

## BUCHAR Semantic Rule Authoring — Three-Site Contract

Adding a semantic rule to BUCHAR requires changes at three sites. Two of those
sites are generated automatically from the JSON source; one is permanent
handwritten work.

| Site | File | How it is produced | Must stay in sync with |
| --- | --- | --- | --- |
| **JSON source** | `languages/buchar/sem/buchar_sem.json` | hand-edited (canonical input) | `passes.cpp`, `package.cpp` |
| **Hardcoded pass driver** | `languages/buchar/sem/src/passes.cpp` | generated by `bucle gen --language buchar`, promoted by `bucle submit` | `buchar_sem.json` |
| **Interpreter package** | `languages/buchar/sem/src/package.cpp` | generated by `bucle gen --language buchar`, promoted by `bucle submit` | `buchar_sem.json` |

Both `passes.cpp` and `package.cpp` are declared as `generatedBuildFiles` in
`manifest.json`. They are the canonical output of the generator, not files to
maintain by hand.

**When a `hook_call` rule is added**, a fourth site requires permanent manual
work:

| Permanent handwritten site | Files |
| --- | --- |
| Hook implementation and registrar | `json_hooks.cpp`, `json_hooks.hpp` |

The hook must be declared in `json_hooks.hpp`, implemented in `json_hooks.cpp`,
and registered via `registerSemStateHook("buchar", "hook_name", &fn)` in
`registerBucharSemExtensions`. The generator emits the call site in `passes.cpp`
automatically when `"op": "hook_call"` is found in a rule step.

**Correct workflow** after any `buchar_sem.json` change:

```powershell
bucle gen --language buchar
bucle submit --language buchar --what sem
cmake --build --preset build-llvm-mingw-release-dev
python tests/harness/test.py run buchar compile --strategy parity --build dev
```

**Manual bypass** (generator unavailable): edit stable `passes.cpp` and
`package.cpp` directly. Treat these edits as temporary scaffolding; run the
generator and submit as soon as it is available to replace them.

See `docs/languages/buchar/semantics/semantic_hooks_reference.md` for the
full hook table and detailed step-by-step instructions.

See also:

* [Language Generation and Submit Contract](../architecture/language_generation_contract.md)
* [Language Manifest Reference](language_manifest_reference.md)
* [Semantic and Lowering Wiring](../architecture/semantic_and_lowering_wiring.md)
