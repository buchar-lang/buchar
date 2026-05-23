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
* [BIR to LLVM Overview](../llvm/bir_to_llvm_overview.md)

## Role

BIR receives a source-shaped AST plus semantic facts and represents program
execution in a language-neutral form suitable for LLVM lowering.

BIR should make these concerns explicit:

* functions and units
* basic blocks
* values and temporaries
* memory operations
* calls
* branches and terminators
* runtime helper references

## Source Files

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

## Boundary

The semantic stage owns source-language meaning such as identifier binding,
resolved types, builtin classification, and constant facts.

BIR owns execution shape. It should consume semantic facts rather than repeat
semantic analysis.

LLVM lowering owns backend realization. Language policy should not be pushed
down into LLVM lowering when it can be resolved before BIR.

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

## Runtime Boundary

BIR may reference runtime helper declarations, but LLVM runtime helper bodies
are materialized later in the backend. This keeps AST-to-BIR lowering focused
on requested operations while the backend decides which helper definitions are
needed in the final LLVM module.

## Validation

BIR validation and printing are intentionally separate from lowering:

* the printer provides stable textual inspection
* the verifier catches structural mistakes before LLVM lowering
* the parity harness compares BIR output across dynamic and hardcoded pipelines
