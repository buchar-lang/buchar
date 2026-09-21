<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BIR Builder API

This document describes `bucle::bir::Builder`, the helper used by lowering code
to construct BIR.

## Source Files

* `include/bucle/compiler/bir/builder.hpp`
* `src/compiler/bir/builder.cpp`
* `include/bucle/compiler/bir/module.hpp`
* `include/bucle/compiler/bir/function.hpp`
* `include/bucle/compiler/bir/basic_block.hpp`
* `include/bucle/compiler/bir/instruction.hpp`

## Core State

```cpp
struct Builder {
  Module* M = nullptr;
  Function* F = nullptr;
  BasicBlock* BB = nullptr;
  ValueId nextId = 1;
};
```

`M` is the target module. `F` and `BB` track the current insertion context.
`emit` appends to `BB->insts`.

## Positioning and Creation

| Method | Effect |
|---|---|
| `createFunction(name, fnTy)` | appends a function to `M->funcs` |
| `createBlock(function, name)` | appends a block, sets `F` and `BB` |
| `emit(Instr)` | assigns result ID if needed and appends instruction |
| `fresh()` | returns the next value ID |
| `positionAtEnd(bb)` | sets the current basic block |
| `function(name, fnTy)` | pointer-returning shorthand for `createFunction` |
| `block(function, name)` | pointer-returning shorthand for `createBlock` |

`createFunction` does not set the current function by itself. `createBlock`
sets both current function and current block.

## Type Helpers

| Method | Type produced |
|---|---|
| `typeVoid()` | void |
| `typeI1()` | i1 |
| `typeI8()` | i8 |
| `typeI32()` | i32 |
| `typeI64()` | i64 |
| `typeF64()` | f64 |
| `typePtr(elem)` | pointer |
| `typeFn(ret, params)` | function type |
| `typeFnV(ret, params)` | function type from vector |
| `typeArray(elemTy, count)` | fixed array |
| `typeStruct(name, fieldTypes)` | struct |

Every type helper appends a fresh `Type` object to `Module::types`.

## Constant Helpers

| Method | Opcode | Result |
|---|---|---|
| `const_i64(v)` | `ConstI64` | i64 |
| `const_i1(v)` | `ConstI64` | i1 with integer payload 0 or 1 |
| `const_f64(v)` | `ConstF64` | f64 |
| `const_cstr(text)` | `ConstCString` | pointer to i8 |

## Arithmetic and Bitwise Helpers

| Method | Opcode | Result type |
|---|---|---|
| `add_i64` | `Add` | i64 |
| `sub_i64` | `Sub` | i64 |
| `mul_i64` | `Mul` | i64 |
| `sdiv_i64` | `SDiv` | i64 |
| `udiv_i64` | `UDiv` | i64 |
| `srem_i64` | `SRem` | i64 |
| `urem_i64` | `URem` | i64 |
| `and_i64` | `And` | i64 |
| `or_i64` | `Or` | i64 |
| `xor_i64` | `Xor` | i64 |
| `shl_i64` | `Shl` | i64 |
| `lshr_i64` | `LShr` | i64 |
| `ashr_i64` | `AShr` | i64 |
| `not_i64` | `Xor` with `-1` | i64 |
| `add_f64` | `Add` | f64 |
| `sub_f64` | `Sub` | f64 |
| `mul_f64` | `Mul` | f64 |
| `fdiv_f64` | `SDiv` with f64 type | f64 |

`icmp_i64` and `fcmp_f64` emit `Icmp` and `Fcmp` respectively and return `i1`.

## Memory Helpers

| Method | Opcode | Notes |
|---|---|---|
| `alloca_ty(elemTy)` | `Alloca` | result type is `ptr(elemTy)` |
| `alloca_array(elemTy, countVal)` | `Alloca` | non-empty `ops` marks counted alloca |
| `load_ty(valTy, ptr)` | `Load` | result type is `valTy` |
| `store_ty(valTy, ptr, val)` | `Store` | no result |
| `gep(elemTy, ptr, idx)` | `GEP` | result type is `ptr(elemTy)` |
| `gep_struct(structTy, ptr, fieldIdx)` | `GEPStruct` | stores field index in `immI64` |

## Calls

| Method | Opcode | Notes |
|---|---|---|
| `call(callee, args, retTy)` | `Call` | initializer-list args |
| `call_v(callee, args, retTy)` | `Call` | vector args |
| `fn_addr(name, fnPtrTy)` | `FnAddr` | function pointer value |
| `call_indirect_v(fnTy, fnPtr, args)` | `CallIndirect` | `ops[0]` is function pointer |

Direct calls produce a result only when `retTy` is non-void.

Indirect calls inspect the function type return type, stored as the last
function-type parameter.

## Parameters and Returns

| Method | Opcode | Notes |
|---|---|---|
| `arg(index, ty)` | `Arg` | reads function parameter by index |
| `ret_i32(v)` | `Ret` | return i32 |
| `ret_void()` | `Ret` | return void |
| `ret_val(ty, v)` | `Ret` | return value of supplied type |

## Control Flow

| Method | Opcode | Payload |
|---|---|---|
| `br(target)` | `Br` | `immStr = target` |
| `cond_br(cond, if_true, if_false)` | `CondBr` | `ops[0] = cond`, `immStr = true`, `callee = false` |

Branch targets are basic block names, not block pointers.

## Pointer, Heap, and ARC Helpers

| Method | Opcode | Notes |
|---|---|---|
| `ptr_null(ptrTy)` | `PtrNull` | null pointer of supplied pointer type |
| `new_heap(pointeeTy)` | `New` | lowering computes allocation size and calls `malloc` |
| `dispose_heap(ptrVal)` | `Dispose` | calls `free` |
| `arc_retain(userPtr)` | `ArcRetain` | calls `bucle_arc_retain`, returns pointer |
| `arc_release(userPtr)` | `ArcRelease` | calls `bucle_arc_release` |

## Builder Invariants

* `BB` must be set before emitting instructions.
* Result IDs are assigned only for `Instr::hasResult`.
* Types are module-owned raw pointers.
* Function and basic-block storage uses `std::deque` to preserve pointer
  stability as new functions and blocks are appended.
