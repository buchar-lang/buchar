<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Overview

BIR means BUCLE's Internal Representation.

BIR is the first shared execution-oriented representation in the compiler
pipeline. It sits after language-specific AST and semantic analysis, and before
LLVM IR generation.

```text
source text
-> AST
-> sem::Context
-> BIR
-> LLVM IR
-> object / executable
```

Related references:

* [BIR Module Model](bir_module_model.md)
* [BIR Type System](bir_type_system.md)
* [BIR Values and Instructions](bir_values_and_instructions.md)
* [BIR Builder API](bir_builder_api.md)
* [BIR Runtime Helpers](bir_runtime_helpers.md)
* [BIR Dump Format](bir_dump_format.md)
* [BIR to LLVM Overview](../llvm/bir_to_llvm_overview.md)

## Role

BIR is the emission target of the entire lowering tier. Every lowering op -
generic core ops, shared ops parameterized by language-supplied runtime names,
and language-specific ops - constructs BIR through `bucle::bir::Builder`.
Whatever a language means by a statement arrives here as functions, blocks,
typed values, memory operations, calls, and terminators.

What BIR is *for* is best stated as a contract surface: a stage whose output is
a stable, diffable artifact that several separate guarantees are checked
against. This is a narrower and more specific claim than the pipeline diagram
suggests, and stating it plainly matters, because BIR is not a portability layer
and does not earn its place by being one.

BIR does five jobs.

### 1. It is the parity substrate

Two independent lowering engines must produce the same program: the JSON-driven
interpreter in `src/compiler/dyn-lower/`, and the generated hardcoded engine.
BIR is where "the same" becomes checkable as text. `bucle::bir::print` produces
the dump, the repository holds 107 `expected.bir` goldens (98 PASCALLI, 9
BUCHAR), and `--deep` harness runs compare hardcoded and dynamic BIR directly.

LLVM IR cannot serve this purpose as well. It carries backend, optimizer, and
target detail that changes for reasons unrelated to lowering, so a difference
found there has to be triaged before it can be trusted. A difference in BIR is
always a lowering difference.

### 2. It is the inspection point for the language/core boundary

Above BIR the vocabulary is language-shaped: resolved semantic types, ARC
witnesses, dimension algebra, tuple and record layouts. Below it the vocabulary
is machine-shaped: `i64`, `ptr`, `struct`, `gep`, `call`.

The rule that core carries no language-named concept is auditable because there
is one named artifact whose whole vocabulary can be read end to end. `bir::Op`
has forty-five entries and not one names a language, a language's type, or a
language's runtime symbol. ARC retain and release appear there because reference
counting is generic infrastructure core owns deliberately, not because any
language named it.

### 3. It is the runtime dependency channel

A runtime dependency appears in BIR as a bodiless `bir::Function` plus a `call`
naming it. That is the whole of what lowering states. Which mechanism later
answers the name is decided below BIR.

### 4. It carries linkage and program-structure decisions made before LLVM

`Module::isUnit`, `exportedFunctions`, `exportedGlobals`, `Function::isPure`,
and the `GlobalInit` kinds are all resolved at BIR construction and realized by
the backend. Deciding them on the LLVM side would mean re-deriving them from
symbol names after the shape that justified them has been discarded.

### 5. It is verified on its own terms

`bucle::bir::verify` runs on every compile through the fused `bucle` CLI, which
exposes no flag to disable it; the language cut CLIs expose `--verify-bir`,
defaulting to true. It catches structural mistakes - malformed address
computation, `sizeof` and `gep.array` results, call arity against locally
defined callees - before LLVM turns them into a crash or a misleading dominance
error.

## What BIR Does Not Carry

### Platform ABI

BIR has no ABI vocabulary. There is no struct-return classification, no `sret`,
no `byval`, and no calling convention in BIR or in BIR -> LLVM lowering.

This is a consequence of what lowering emits rather than an omission. Aggregates
are addressed, not passed: a record, tuple, or static array lives in an `alloca`
and travels as a pointer. Across all 107 BIR goldens every function type is
`void`, `i32`, `i64`, `f64`, or `ptr`; no aggregate appears in a parameter or
return position, so there is nothing for a platform ABI to classify differently.

One target fact does reach BIR. `Op::SizeOf` folds to a byte count while the
module is still being built, so BIR -> LLVM receives the target data layout to
measure with. That is a measurement, not a convention.

### Runtime bodies

BIR never contains a runtime body. Whether a declared runtime name is answered
by a C fragment compiled to bitcode, by an IRBuilder-constructed definition, or
by a CRT import is settled entirely below BIR, and the requirement set itself is
harvested from the LLVM module by scanning its declarations, not from BIR.

This is why a fragment and an IRBuilder definer are interchangeable to the
module that needs a symbol, and why the runtime can be converted one symbol at a
time with nothing above the backend noticing.

### Evidence

Two large changes have replaced what lies underneath BIR without changing BIR.
The compiler moved from an MSVC-ABI toolchain to a self-hosted LLVM-MinGW
target, and the runtime moved from IRBuilder-constructed LLVM bodies to C
kernels compiled to bitcode. Neither touched `src/compiler/bir/` or
`include/bucle/compiler/bir/`.

The goldens show the same fact from the other side. When the LLVM middle-end
pass pipeline was introduced, all 91 PASCALLI `.ll` goldens changed while every
corresponding `.bir` golden stayed byte-identical. The LLVM-MinGW move then left
those `.ll` goldens stale - an MSVC triple and MSVC comdat mangling - and the
`.bir` goldens again did not move.

BIR describes what a program does in machine-shaped terms. It does not describe
how a machine is reached, which is why replacing the machine leaves it alone.

## Source Files

BIR itself:

* `include/bucle/compiler/bir/module.hpp`
* `include/bucle/compiler/bir/function.hpp`
* `include/bucle/compiler/bir/basic_block.hpp`
* `include/bucle/compiler/bir/types.hpp`
* `include/bucle/compiler/bir/value.hpp`
* `include/bucle/compiler/bir/instruction.hpp`
* `include/bucle/compiler/bir/builder.hpp`
* `src/compiler/bir/builder.cpp`
* `src/compiler/bir/printer.cpp`
* `src/compiler/bir/verifier.cpp`

Principal producers and consumers:

* `src/compiler/lowering/ops/lower_ops.cpp` - core lowering ops that build BIR
* `src/compiler/dyn-lower/interpreter.cpp` - the dynamic lowering engine
* `src/compiler/lowering/bir_to_llvm.cpp` - BIR to LLVM realization
* `src/cli/cmd/compile_engine.cpp` - verification, printing, `--emit bir`
* `tests/harness/bucle_harness/deep.py` - BIR golden and cross-mode comparison

## Boundary

The semantic stage owns source-language meaning such as identifier binding,
resolved types, builtin classification, and constant facts.

BIR owns execution shape. It consumes semantic facts rather than repeating
semantic analysis. A semantic mismatch must be diagnosed with a source location
before BIR is built; neither BIR verification nor LLVM verification is a
diagnostic fallback, and raw LLVM in a type-error golden indicates a defect in a
semantic pass.

LLVM lowering owns backend realization. Language policy is not pushed down into
LLVM lowering when it can be resolved before BIR.

## Core Shape

```text
bir::Module
-> bir::Function[]
-> bir::BasicBlock[]
-> bir::Instr[]
```

A module contains functions, global slots, string literals, runtime helper
declarations, and unit/export metadata. A function contains typed parameters,
locals, basic blocks, and declaration/definition state. A basic block contains
ordered instructions and ends in an explicit terminator when control flow is
complete.

Functions, globals, and blocks are held in `std::deque` so that appending one -
a runtime declaration stub added late, for instance - never invalidates a
`Function*`, `Global*`, or `BasicBlock*` already held by the builder or by a
lowering context.

## Value Model

BIR instructions refer to values by `ValueId`. Value ids name constants,
function parameters, locals, temporaries, global slots, string literals, and
function addresses. This keeps BIR stable enough for printing and LLVM lowering
without directly embedding frontend AST nodes.

## Instruction Model

BIR instructions are explicit operations such as arithmetic, loads, stores,
calls, branches, returns, casts, address computation, and runtime helper calls.
The builder API owns most construction details so language lowerers do not
manually assemble every instruction field.

Instructions carry no domain beyond their operand types. Integer and floating
addition are the same opcode; BIR to LLVM selects `add` or `fadd` from the
lowered operand type. A value whose BIR type is wrong therefore produces a
silently wrong instruction rather than a verification failure.

## Runtime Boundary

BIR references runtime helpers as declaration-only functions; the bodies are
materialized later in the backend. This keeps AST-to-BIR lowering focused on the
operations a program requested, while the backend decides which definitions the
final module needs and where each one comes from.

See [BIR Runtime Helpers](bir_runtime_helpers.md) for the declaration-stub form
and how it appears in BIR dumps.

## Validation

BIR validation and printing are intentionally separate from lowering:

* the printer provides stable textual inspection, through `--print-bir` and
  `--emit bir`
* the verifier catches structural mistakes before LLVM lowering, and runs by
  default
* the parity harness compares BIR output across the dynamic and hardcoded
  pipelines, and against `expected.bir` goldens

Cross-mode BIR comparison is part of `--deep` harness runs. A default parity run
compares program output and exit status only, so a lowering difference that does
not change observable behavior is visible only under `--deep` or against a
golden.

## Extension Points Not Yet Used

Three parts of the BIR surface exist but are not currently exercised. They are
recorded here so the model above is not read as more complete than it is.

| Surface | State |
|---|---|
| BIR pass tier | `PassManager::runOnBIR`, `addBIRByName`, `registerBirPassFactory`, and `makeBirPassByName` exist, and the compile engine runs the pipeline between BIR verification and BIR to LLVM. No BIR pass is registered anywhere in the repository. |
| `Instr::dbg` | Declared on every instruction and never assigned. Source-level debug information depends on populating it. |
| `bir::isAddressOnly`, `bir::needsDrop` | No callers. The live predicates are `sem::isAddressOnly` and `sem::needsDrop` in `src/compiler/sem/helpers.cpp`. Of the four predicates in `bir/types.hpp`, only `isAggregate` and `isTriviallyCopyable` are used, at a single site in core lowering. |

`bir::Module` also carries a `// TODO: data layout, attrs` note; the layout is
currently supplied to BIR to LLVM as an option rather than held on the module.

The empty pass tier is the most consequential of these. Optimization runs in
LLVM's `PassBuilder`, which is the right home for it, so BIR is a translation
waypoint rather than an optimization IR. What a BIR pass would still be uniquely
good for is any transformation that must be identical in both lowering modes: it
runs after the two engines have converged on one artifact, so anything expressed
there is parity-safe by construction.
