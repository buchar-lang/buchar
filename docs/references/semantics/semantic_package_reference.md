<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Semantic Package Reference

This document describes `bucle::sem::SemanticPackage`, the in-memory form of a
language semantic JSON contract.

## Source Files

* `include/bucle/compiler/sem/package.hpp`
* `src/compiler/sem/package.cpp`
* `src/compiler/sem/validator.cpp`
* `languages/pascalli/sem/pascalli_sem.json`
* `src/gen/emit_sem_passes.cpp`

## Manifest Entry

For a language `<lang>`, the semantic package path is usually referenced by:

```json
{
  "sem": {
    "enabled": true,
    "main": "languages/<lang>/sem/<lang>_sem.json",
    "outRoot": "out/generated/languages/<lang>/sem"
  }
}
```

## Top-Level Model

```cpp
struct SemanticPackage {
  std::string language;
  int contractVersion = 0;
  std::string cppNamespace;
  std::string generatedOutRoot;
  SemanticNamePolicy namePolicy;
  std::vector<std::string> builtinTypes;
  nlohmann::json tables;
  nlohmann::json hooks;
  std::vector<SemanticPass> passes;
  nlohmann::json raw;
};
```

## Top-Level JSON Shape

```json
{
  "language": "pascalli",
  "contractVersion": 1,
  "cppNamespace": "bucle::langs::pascalli::sem",
  "generatedOutRoot": "out/generated/languages/pascalli/sem",
  "namePolicy": {
    "caseSensitive": true,
    "canonicalization": "ascii"
  },
  "builtinTypes": [],
  "tables": {},
  "hooks": {},
  "passes": []
}
```

## Name Policy

`SemanticNamePolicy` contains:

| Field | Meaning |
|---|---|
| `caseSensitive` | whether identifiers are case-sensitive |
| `canonicalization` | canonicalization strategy string, currently loaded as data |

The execution path copies `namePolicy.caseSensitive` into
`sem::Context::identifiersCaseSensitive`.

## Pass Model

```cpp
struct SemanticPass {
  std::string name;
  std::string kind;
  std::vector<std::string> requires;
  std::vector<std::string> reads;
  std::vector<std::string> writes;
  SemanticTraversal traversal;
  std::vector<SemanticRule> rules;
  nlohmann::json postconditions;
};
```

`requires` defines pass dependencies and must refer to earlier passes in the
package.

`reads`, `writes`, and `postconditions` are loaded into the model. Current
validation mostly enforces structural pass/rule/traversal/opcode constraints.

## Traversal Model

```cpp
struct SemanticTraversal {
  std::string strategy;
  std::string order;
  std::vector<SemanticOperand> roots;
  bool visitChildren = true;
};
```

Current supported validation values:

| Field | Supported values |
|---|---|
| `strategy` | `walk` |
| `order` | `preorder`, `postorder` |
| `roots[*].kind` | `root` |

The interpreter walks AST child descriptors unconditionally. `visitChildren` is
loaded but is not currently used to suppress traversal.

## Rule Model

```cpp
struct SemanticRule {
  std::string name;
  nlohmann::json match;
  std::vector<SemanticInstruction> steps;
  std::string control = "continue";
};
```

Supported `control` values:

* `continue`
* `break_node_rules`

`match` must contain at least one of:

* `all`
* `any`
* `none`

Each clause contains predicate instructions.

## Instruction Model

```cpp
struct SemanticInstruction {
  std::string op;
  nlohmann::json args;
};
```

Validation recognizes predicate opcodes and action opcodes. The detailed opcode
vocabulary is documented in
[`semantic_instruction_vocabulary.md`](./semantic_instruction_vocabulary.md).

## Raw Package

`SemanticPackage::raw` preserves the original JSON object. Legacy
`invoke_hook` callbacks receive this raw package JSON.

## Loader Behavior

`loadSemanticPackage`:

1. requires the source to be a JSON object
2. initializes `SemanticPackage` from JSON fields
3. requires `passes` to exist and be an array
4. loads each pass, traversal, rule, and instruction
5. preserves the full JSON in `raw`

`loadSemanticPackageFromFile` loads JSON from disk, then calls
`loadSemanticPackage`.
