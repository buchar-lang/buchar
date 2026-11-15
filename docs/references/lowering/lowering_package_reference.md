<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Lowering Package Reference

This document describes `bucle::lower::LoweringPackage`, the in-memory form of
the AST -> BIR lowering JSON contract.

## Source Files

* `include/bucle/compiler/dyn-lower/package.hpp`
* `src/compiler/dyn-lower/package.cpp`
* `src/compiler/dyn-lower/validator.cpp`
* `languages/pascalli/lowering/pascalli_lower.json`
* `src/gen/emit_lower_package.cpp`

## Manifest Entry

For a language `<lang>`, the lowering package path is referenced by:

```json
{
  "lower": {
    "enabled": true,
    "main": "languages/<lang>/lowering/<lang>_lower.json",
    "outRoot": "out/generated/languages/<lang>/lowering"
  }
}
```

## Top-Level Model

```cpp
struct LoweringPackage {
  std::string language;
  int contractVersion = 0;
  std::string cppNamespace;
  std::string generatedOutRoot;
  bool unsignedIntegers = false;
  bool logicalShiftRight = false;
  std::string shortCircuitNode;
  std::string shortCircuitOperField;
  std::string shortCircuitRhsField;
  nlohmann::json hooksDecl;
  std::unordered_map<std::string, LoweringNodeHook> nodeHooks;
  nlohmann::json raw;
};
```

## JSON Shape

```json
{
  "language": "pascalli",
  "contractVersion": 1,
  "cppNamespace": "bucle::langs::pascalli::lowering",
  "generatedOutRoot": "out/generated/languages/pascalli/lowering",
  "hooks": {},
  "nodeHooks": {}
}
```

### Language-wide settings

`unsignedIntegers` (default `false`) says that the language reads a 64-bit
integer kind that `sem::helpers::isUnsignedIntKind` names as unsigned
(BUCHAR/1-52). Core lowering then divides, takes remainders, orders, converts to
`f64`, prints and stringifies such a value unsigned; an operation is unsigned
when either integer operand is. A language whose unsigned kinds share the 64-bit
representation without promising its range - PASCALLI's `byte`, `word` and
`longword` - leaves it off. The dynamic interpreter and the generated engine
both copy it onto `LoweringContext::unsignedIntegers`; the generator emits the
assignment only when the contract sets it.

`logicalShiftRight` (default `false`) says that `shr` of a signed integer shifts
in zeros (BUCHAR/1-60). Core otherwise shifts a signed value arithmetically, so
`-8 shr 1` is `-4`; an unsigned value always shifts logically. PASCALLI sets it,
because Pascal's `shr` is logical. The count rule is not a setting: in every
language a negative count is a run-time error and a count of 64 or more
saturates. It is copied and emitted exactly as `unsignedIntegers` is.

`shortCircuitLogical` (default absent) says that the right operand of a `bool`
`and`, `or` or `nand` is evaluated only when the left one leaves the answer
open (BUCHAR/1-96). It is an object naming the binary node and two of its
fields, `{"node": "BinaryOpASTNode", "operField": "op", "rhsField": "RHS"}`,
because the expression walk needs them before any op runs: both engines' walks
leave such an operand out of the post-order list through
`ops::defer_logical_operand`, and `impl_emit_binary_op` lowers it inside its
`and.rhs` or `or.rhs` block, in an ARC-temporary frame drained there. Integer
`and` and `or` stay bitwise. BUCHAR and PASCALLI set it; BUBAS does not. It is
copied and emitted as `unsignedIntegers` is, and a contract without it keeps
both operands evaluated.

## Node Hooks

```cpp
struct LoweringNodeHook {
  std::string mode;
  std::string hook;
  std::vector<LoweringInstruction> steps;
};
```

Each `nodeHooks` entry maps an AST node type name to a hook descriptor:

```json
"NumberASTNode": {
  "mode": "expr",
  "steps": [
    {
      "op": "emit_number_const",
      "args": { "valueField": "value" }
    }
  ]
}
```

Supported modes:

* `expr`
* `stmt`

## Instructions

```cpp
struct LoweringInstruction {
  std::string op;
  nlohmann::json args;
};
```

The validator checks opcode legality by mode. The opcode vocabulary is
documented in
[`lowering_instruction_vocabulary.md`](./lowering_instruction_vocabulary.md).

## Loader Behavior

`loadLoweringPackage`:

1. requires the source to be a JSON object
2. copies top-level metadata, including `unsignedIntegers` and
   `shortCircuitLogical`, which must name all three of its fields
3. copies `hooks` into `hooksDecl`
4. requires `nodeHooks` to be an object
5. loads each node hook and step list
6. preserves the full JSON in `raw`

`loadLoweringPackageFromFile` loads JSON from disk, then calls
`loadLoweringPackage`.

## Validation Rules

`validateLoweringPackage` requires:

* non-empty `nodeHooks`
* each hook mode is `expr` or `stmt`
* each hook has either steps or a hook name
* every step opcode is legal for the hook mode
* non-empty hook names refer to declared hooks

Current code contains validation logic for `invoke_hook`, but `invoke_hook` is
not in the current expression or statement opcode set, so a package step using
that opcode is rejected before hook-specific validation becomes relevant.

## Prebuilt Package Registration

Generated lowering package C++ registers a prebuilt package through:

```text
registerPrebuiltLoweringPackage(language, getter)
```

Dynamic lowering prefers a registered prebuilt package over loading JSON from
disk. This is used by generated lowering C++ in Dev/Stable source-mode builds.
