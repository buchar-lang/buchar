<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR to LLVM Lowering Reference

This document maps current BIR types and instructions to LLVM lowering
behavior.

## Source Files

* `src/compiler/lowering/bir_to_llvm.cpp`
* `include/bucle/compiler/bir/types.hpp`
* `include/bucle/compiler/bir/instruction.hpp`

## Type Mapping

| BIR type | LLVM type |
|---|---|
| `Void` | `void` |
| `I` 1/8/16/32/64 | matching LLVM integer type |
| other `I` widths | `llvm::IntegerType::get(width)`, defaulting to 64 if width is zero |
| `F` 32 | `float` |
| `F` 64 | `double` |
| other `F` widths | `double` |
| `Ptr` | unqualified pointer to lowered pointee, or pointer to i8 when missing |
| `Array` | LLVM array with lowered element type and `bits` as count |
| `Struct` | anonymous LLVM struct from lowered field types |
| `Function` | LLVM function type; final BIR `params` entry is the return type |

## Instruction Mapping

| BIR opcode | LLVM lowering |
|---|---|
| `ConstI64` | `llvm::ConstantInt` using instruction type or i64 fallback |
| `ConstF64` | `llvm::ConstantFP` using instruction type or double fallback |
| `ConstCString` | private global string plus inbounds GEP to first byte |
| `Arg` | lookup of the Nth LLVM function argument |
| `Add` | `CreateAdd` or `CreateFAdd` depending on operand type |
| `Sub` | `CreateSub` or `CreateFSub` |
| `Mul` | `CreateMul` or `CreateFMul` |
| `UDiv` | `CreateUDiv` or `CreateFDiv` for floating operands |
| `SDiv` | `CreateSDiv` or `CreateFDiv` for floating operands |
| `URem` | `CreateURem` |
| `SRem` | `CreateSRem` |
| `And` | `CreateAnd` |
| `Or` | `CreateOr` |
| `Xor` | `CreateXor` |
| `Shl` | `CreateShl` |
| `LShr` | `CreateLShr` |
| `AShr` | `CreateAShr` |
| `Icmp` | LLVM integer comparison by `ICmpPred` |
| `Fcmp` | ordered floating comparison for supported signed predicates |
| `FnAddr` | LLVM function value; inserts external void stub if missing |
| `Call` | direct call, inserting or replacing declaration when needed |
| `CallIndirect` | indirect call through `ops[0]` using BIR function type |
| `Ret` | `CreateRetVoid` or typed `CreateRet` with simple coercion |
| `Br` | branch to block named by `immStr` |
| `CondBr` | conditional branch to `immStr` true target and `callee` false target |
| `Alloca` | stack allocation of pointee type, optional count operand |
| `GEP` | inbounds GEP using pointee element type |
| `GEPStruct` | inbounds struct GEP using `immI64` field index |
| `PtrNull` | `ConstantPointerNull` |
| `New` | call to `malloc(sizeof(pointee))` |
| `Dispose` | call to `free(ptr)` |
| `ArcRetain` | call to `bucle_arc_retain` |
| `ArcRelease` | call to `bucle_arc_release` |
| `Cast` | FP-to-signed-int, signed-int-to-FP, or identity |

`Phi` and `Select` exist in the BIR opcode enum but do not currently have
substantive lowering behavior in this switch.

## Type Harmonization

Arithmetic lowering performs simple compatibility fixes:

* integer/integer width casts
* floating/floating casts
* signed integer to floating conversion for mixed integer/real operations

Stores also coerce integer to floating or floating to integer when the slot type
requires it.

## Calls

For direct calls, if the callee declaration does not exist, the lowerer creates
one from the argument LLVM value types and BIR return type.

If an existing non-vararg declaration has a different parameter count, it is
replaced with a newly inferred declaration.

Missing operand values are reported to `llvm::errs()` and replaced with `undef`
i64 so lowering can continue far enough to expose the problem.

## Verification

`lowerBIRtoLLVM` calls:

```text
llvm::verifyModule
```

It prints verifier diagnostics to `llvm::errs()`. The function currently still
returns the `LLVMOut` object after verification.
