<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Values and Instructions

This document describes BIR value identifiers and instruction payloads.

## Source Files

* `include/bucle/compiler/bir/value.hpp`
* `include/bucle/compiler/bir/instruction.hpp`
* `include/bucle/compiler/bir/builder.hpp`
* `src/compiler/bir/builder.cpp`
* `src/compiler/bir/printer.cpp`
* `src/compiler/lowering/bir_to_llvm.cpp`

## Values

```cpp
using ValueId = uint32_t;
constexpr ValueId kNoValue = 0;
```

Result-producing instructions receive a nonzero `ValueId`. `Builder::nextId`
starts at `1`, and `Builder::fresh()` increments it.

During LLVM lowering, each function builds a local map:

```text
ValueId -> llvm::Value*
```

Value IDs are therefore function-local in practice.

## Instruction Shape

```cpp
struct Instr {
  Op op;
  bool hasResult = false;
  Type* ty = nullptr;
  Type* sourceTy = nullptr;
  ValueId id = kNoValue;
  std::vector<ValueId> ops;
  std::string dbg;
  long long immI64 = 0;
  double immF64 = 0.0;
  std::string immStr;
  std::string callee;
  ICmpPred icmpPred = ICmpPred::EQ;
};
```

Payload fields are opcode-dependent.

| Field | Common use |
|---|---|
| `op` | instruction opcode |
| `hasResult` | whether the instruction defines `id` |
| `ty` | result type, value type, pointee type, function type, or opcode-specific type |
| `sourceTy` | source aggregate type for nested address operations such as `GEPArray` |
| `id` | result value ID |
| `ops` | operand value IDs |
| `dbg` | optional debug/source payload |
| `immI64` | integer constant, parameter index, field index |
| `immF64` | floating constant |
| `immStr` | string constant, branch target, or other string payload |
| `callee` | direct callee name, function name, or false branch target |
| `icmpPred` | integer or floating comparison predicate |

## Opcode Groups

| Group | Opcodes |
|---|---|
| constants | `ConstI64`, `ConstF64`, `ConstCString` |
| function inputs | `Arg` |
| arithmetic | `Add`, `Sub`, `Mul`, `UDiv`, `SDiv`, `FDiv`, `URem`, `SRem` |
| bitwise / shifts | `And`, `Or`, `Xor`, `Shl`, `LShr`, `AShr` |
| comparisons | `Icmp`, `Fcmp` |
| memory | `Load`, `Store`, `Alloca`, `GEP`, `GEPStruct`, `GEPArray`, `MemCopy`, `MemMove`, `MemSet` |
| pointer / heap | `PtrNull`, `New`, `Dispose` |
| ARC runtime | `ArcRetain`, `ArcRelease` |
| calls | `Call`, `CallIndirect`, `FnAddr` |
| terminators / control | `Ret`, `Br`, `CondBr`, `Phi`, `Select` |
| conversion | `Cast` |

`Phi` and `Select` exist in the enum but do not currently have dedicated
builder helpers or substantive LLVM lowering behavior.

## Compare Predicates

```cpp
enum class ICmpPred {
  EQ, NE,
  ULT, ULE, UGT, UGE,
  SLT, SLE, SGT, SGE
};
```

`Icmp` maps all predicates to LLVM integer comparisons.

`Fcmp` maps ordered floating comparisons for `EQ`, `NE`, `SLT`, `SLE`, `SGT`,
and `SGE`. Unsupported unsigned predicates currently fall back to ordered
equality in the LLVM lowerer.

## Instruction Reference

| Opcode | Main payload | Result | LLVM lowering |
|---|---|---|---|
| `ConstI64` | `immI64`, integer `ty` | integer constant | `ConstantInt` |
| `ConstF64` | `immF64`, floating `ty` | floating constant | `ConstantFP` |
| `ConstCString` | `immStr` | pointer to string data | private global string plus GEP |
| `Arg` | `immI64` parameter index, `ty` | function argument | `llvm::Argument` lookup |
| `Add`/`Sub`/`Mul` | `ops[0..1]`, `ty` | numeric result | integer or floating op based on LLVM operand type |
| `UDiv`/`SDiv` | `ops[0..1]`, `ty` | numeric result | unsigned/signed integer division or floating division for FP operands |
| `URem`/`SRem` | `ops[0..1]`, `ty` | integer result | `CreateURem` / `CreateSRem` |
| `And`/`Or`/`Xor` | `ops[0..1]`, `ty` | integer result | LLVM bitwise op |
| `Shl`/`LShr`/`AShr` | `ops[0..1]`, `ty` | integer result | LLVM shift op |
| `Icmp` | `ops[0..1]`, `icmpPred` | `i1` | LLVM integer comparison |
| `Fcmp` | `ops[0..1]`, `icmpPred` | `i1` | LLVM ordered floating comparison |
| `Alloca` | `ty = ptr(element)`, optional `ops[0]` count | pointer | `CreateAlloca` |
| `Load` | `ops[0]` pointer, `ty` value type | loaded value | `CreateLoad` |
| `Store` | `ops[0]` pointer, `ops[1]` value, `ty` slot value type | none | `CreateStore` with simple int/FP coercion |
| `GEP` | `ops[0]` pointer, `ops[1]` index, `ty = ptr(element)` | pointer | inbounds GEP |
| `GEPStruct` | `ops[0]` pointer, `immI64` field index, `ty` struct type | pointer | inbounds struct GEP |
| `GEPArray` | `ops[0]` array pointer, `ops[1]` index, `sourceTy` array type | element pointer | inbounds nested array GEP |
| `MemCopy` | destination, source, byte-count operands | none | LLVM `memcpy` intrinsic |
| `MemMove` | destination, source, byte-count operands | none | LLVM `memmove` intrinsic |
| `MemSet` | destination, byte-value, byte-count operands | none | LLVM `memset` intrinsic |
| `PtrNull` | pointer `ty` | null pointer | `ConstantPointerNull` |
| `New` | `ty` pointee type | pointer | call to `malloc(size)` |
| `Dispose` | `ops[0]` pointer | none | call to `free(ptr)` |
| `ArcRetain` | `ops[0]` pointer | pointer | call to `bucle_arc_retain` |
| `ArcRelease` | `ops[0]` pointer | none | call to `bucle_arc_release` |
| `FnAddr` | `callee`, function pointer `ty` | function pointer | function value or inserted stub |
| `Call` | `callee`, arg `ops`, return `ty` | optional | direct LLVM call |
| `CallIndirect` | `ops[0]` function pointer, args after it, `ty` function type | optional | indirect LLVM call |
| `Ret` | optional `ops[0]`, return `ty` | none | `ret` or `ret void` |
| `Br` | `immStr` target block name | none | unconditional branch |
| `CondBr` | `ops[0]` condition, `immStr` true target, `callee` false target | none | conditional branch |
| `Cast` | `ops[0]`, destination `ty` | converted value | FP-to-int, int-to-FP, or identity |

## Current Notes

`Builder::fdiv_f64` currently emits `Op::SDiv` with `f64` type. The LLVM
lowerer recognizes floating operands for `SDiv` and emits floating division.
The textual BIR dump therefore currently prints real division as `sdiv.f64`.

`FnAddr` and `CallIndirect` are supported by the LLVM lowerer. The current BIR
printer has generic/fallback output for some newer opcodes, so expected BIR
goldens may display them less explicitly than the enum names.
