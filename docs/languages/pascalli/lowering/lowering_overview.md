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

Pascalli currently has no active lowering hook declarations in the package. The
old escape-hook model has been replaced by shared parametric opcodes.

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

Legacy handwritten lowering:

* `bir_lowerer.cpp` remains a useful stable reference for behavior and contains a
  direct visitor implementation.
* New parity-sensitive work should update the package/op path, not only the
  legacy visitor.

## Semantic Inputs

Pascalli lowering depends on semantic facts for symbol slots, expression types,
call bindings, constants, value categories, unit metadata, routine signatures,
and imported unit visibility. Missing semantic facts usually mean the semantic
pipeline is incomplete for the feature, not that lowering should infer policy
from raw syntax.
