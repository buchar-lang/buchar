<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# Pascalli Lowering Overview

Pascalli lowering turns a Pascalli AST plus `sem::Context` facts into BIR. The
stable path is now shared-op based: hardcoded lowering and dynamic lowering both
execute the same parametric lowering operations against `LoweringContext`.

## Sources of Truth

* `languages/pascalli/lowering/pascalli_lower.json`
* `languages/pascalli/lowering/src/package.cpp`
* `languages/pascalli/lowering/src/lowering_engine.cpp`
* `languages/pascalli/lowering/src/dynamic_lowerer.cpp`
* `languages/pascalli/lowering/src/bir_lowerer.cpp`
* `include/bucle/compiler/lowering/context.hpp`
* `src/compiler/lowering/ops/lower_ops.cpp`
* `src/compiler/dyn-lower/interpreter.cpp`
* `src/compiler/dyn-lower/validator.cpp`
* `src/gen/emit_lower_package.cpp`

## Lowering Contract

The lowering package declares language `pascalli`, contract version `1`,
namespace `bucle::langs::pascalli::lowering`, and generated output root
`out/generated/languages/pascalli/lowering`.

The package maps AST node type names to node hooks. A node hook has:

* `mode: "expr"` for expression lowering;
* `mode: "stmt"` for statement lowering;
* a list of parametric lowering op steps.

The package maps AST nodes through Tier A or Tier B shared parametric opcodes and
declares no Tier-C language-specific opcodes. Query live hook/opcode counts with
[Live Repository Inventory](../../../references/development/live_repository_inventory.md).

## Execution Paths

Hardcoded lowering:

* `generated_lower_entry` in `lowering_engine.cpp` constructs a shared
  `LoweringContext`.
* `GeneratedLowerer` dispatches by AST node type and calls shared
  `impl_*` lowering ops.

Dynamic lowering:

* `dynamic_lowerer.cpp` registers `pascalli` with `registerDynamicLowerer`.
* The dynamic lowerer constructs a shared `LoweringContext`.
* `LoweringInterpreter` reads the prebuilt or JSON package and invokes the same
  shared `impl_*` lowering ops.

Handwritten reference lowering:

* `bir_lowerer.cpp` remains a useful stable reference for behavior and contains a
  direct visitor implementation, but the registered generated/package lowering
  path above is the parity-sensitive implementation used by current compilation.
* New parity-sensitive work should update the package/op path, not only the
  reference visitor.

## Tier B Parameterisation (SEP-3b)

All PASCALLI-specific runtime function names are now provided through the JSON
contract rather than hardcoded in core. The following args fields were added to
`pascalli_lower.json` node hooks:

| Node hook | New args field | Function(s) supplied |
| --- | --- | --- |
| `StringASTNode` | `stringFromLiteralFn` | `pascal_string_from_literal` |
| `BinaryOperatorASTNode` | `stringEqFn` | `pascal_string_eq` |
| `FunctionCallASTNode` | `builtinFns` | names and runtime functions supplied by the canonical JSON |
| `AssignmentStatementASTNode` | `setFillRangeFn` | `pascal_set_fill_range` |
| `ProcedureCallStatementASTNode` | `builtinFns` | Insert, Delete |
| `ProgramDeclarationASTNode` | `runtimeInitFns` | `["pascal_strings_init"]` |
| `UnitDeclarationASTNode` | `runtimeInitFns` | `["pascal_strings_init"]` |
| `SetLiteralASTNode` | `setFillRangeFn` | `pascal_set_fill_range` |

The `builtinFns` pattern uses `(name, fn-name)` pairs matching the key names
expected by `emit_std_function` in `lower_ops.cpp` (same style as `writeFns`/`readFns`).
The `runtimeInitFns` pattern is a list of zero-argument void functions called at
program/unit init time; languages with no runtime init omit the field (defaults to empty).

## Semantic Inputs

Pascalli lowering depends on semantic facts for symbol slots, expression types,
call bindings, constants, value categories, unit metadata, routine signatures,
and imported unit visibility. Missing semantic facts usually mean the semantic
pipeline is incomplete for the feature, not that lowering should infer policy
from raw syntax.
