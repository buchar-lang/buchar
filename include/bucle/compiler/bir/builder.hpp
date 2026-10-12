// =============================================
// File: include\bucle\bir\builder.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_BUILDER_HPP
#define BUCLE_BIR_BUILDER_HPP

#include <bucle/compiler/bir/module.hpp>
#include <bucle/compiler/bir/instruction.hpp>
#include <initializer_list>
#include <string>
#include <unordered_map>
#include <vector>

namespace bucle::bir {

struct Builder {
  Module* M = nullptr;
  Function* F = nullptr;
  BasicBlock* BB = nullptr;
  ValueId nextId = 1;
  // Addresses a language has declared typed objects (mark_typed_address).
  std::unordered_map<ValueId, Type*> typedAddresses;

  explicit Builder(Module* m) : M(m) {}

  Function& createFunction(const std::string& name, Type* fnTy);
  // Declare or define a named global storage location (Tier A — purely
  // structural). `valTy` is the storage's value (pointee) type; `init`
  // optionally supplies a scalar constant materialized into the data section.
  Global& createGlobal(const std::string& name, Type* valTy, bool isConst,
                       GlobalInit init = {});
  // Declare a reference to another module's global — no definition emitted
  // (ExternalLinkage declaration only). Mirrors createFunction's bodiless
  // external-stub convention for cross-module symbol bridging.
  Global& createExternalGlobal(const std::string& name, Type* valTy);
  BasicBlock& createBlock(Function& f, const std::string& name);
  Instr& emit(Instr I);
  ValueId fresh() { return nextId++; }

  // ---- Minimal type helpers (owned by Module->types) ----
  Type* typeVoid();
  Type* typeI1();
  Type* typeI8();
  Type* typePtr(Type* elem, CopyKind copyKind = CopyKind::Trivial);
  Type* typeI32();
  Type* typeI64();
  // Integer type of an arbitrary width. The fixed-width helpers above are the
  // spellings for the common cases; this one exists because BUCHAR/1-13 derives
  // a storage width from the semantic type and 16 had no helper at all.
  Type* typeInt(unsigned bits);
  Type* typeF64();
  Type* typeFn(Type* ret, std::initializer_list<Type*> params);
  Type* typeArray(Type* elemTy, unsigned count);
  Type* typeStruct(const std::string& name, const std::vector<Type*>& fieldTypes);
  // Canonical inline fixed-string layout: { i32 length, [capacity + 1 x i8] data }.
  // Returns nullptr when capacity is outside 1..2^32-2.
  Type* typeFixedString(std::uint32_t capacity);

  // ---- IR operator helpers ----
  // position is already tracked by BB/F
  ValueId const_i64(long long v);
  ValueId const_int(Type* integerTy, long long v);
  ValueId const_i1(bool v);
  ValueId const_f64(double v);
  ValueId const_cstr(const std::string& text);

  ValueId add_i64(ValueId a, ValueId b);
  ValueId sub_i64(ValueId a, ValueId b);
  ValueId mul_i64(ValueId a, ValueId b);
  ValueId sdiv_i64(ValueId a, ValueId b);
  ValueId udiv_i64(ValueId a, ValueId b);
  ValueId srem_i64(ValueId a, ValueId b);
  ValueId urem_i64(ValueId a, ValueId b);

  ValueId and_i64(ValueId a, ValueId b);
  ValueId or_i64 (ValueId a, ValueId b);
  ValueId xor_i64(ValueId a, ValueId b);
  ValueId shl_i64(ValueId v, ValueId amt);
  ValueId lshr_i64(ValueId v, ValueId amt);
  ValueId ashr_i64(ValueId v, ValueId amt);

  // Booleans (i1) — useful for comparisons
  ValueId icmp_i64(ICmpPred p, ValueId a, ValueId b);

  // Convenience: bitwise NOT as xor with -1
  ValueId not_i64(ValueId v);  

  ValueId alloca_ty(Type* elemTy);
  // Insert an Alloca at position idx in targetBB rather than at the current BB.
  // Increments idx so repeated calls append in order. Used to hoist variable
  // allocas to the function entry block even after control flow has been emitted.
  ValueId alloca_ty_hoisted(Type* elemTy, BasicBlock* targetBB, std::size_t& idx);
  // Hoist a `store null` into the entry block (a PtrNull constant + Store, both
  // inserted at idx so the null is materialised before the store). Null-inits an
  // ARC pointer slot on every path, so an unassigned slot (untaken branch, early
  // return before a later decl) reads null and a scope-exit arc_release no-ops.
  // `slotElemPtrTy` is the pointer element type of the slot (i.e. ptr-to-i8).
  void    store_null_hoisted(Type* slotElemPtrTy, ValueId slot,
                             BasicBlock* targetBB, std::size_t& idx);
  // Hoist a zero-fill (ConstI64 0 + SizeOf + MemSet) of `inlineTy` bytes at `slot`
  // into the entry block — the aggregate analogue of store_null_hoisted, so an
  // inline record/tuple/array with ARC leaves reads null leaves on an unassigned
  // path and a witness-destroy walks nulls instead of stack garbage.
  void    memset_zero_hoisted(Type* inlineTy, ValueId slot,
                              BasicBlock* targetBB, std::size_t& idx);
  ValueId alloca_array(Type* elemTy, ValueId countVal);
  // Hoisted counted alloca — same as alloca_ty_hoisted but with a count operand.
  ValueId alloca_array_hoisted(Type* elemTy, ValueId countVal,
                                BasicBlock* targetBB, std::size_t& idx);
  // Hoisted counted alloca with a compile-time constant count (stored in immI64).
  // Avoids the forward-reference problem of alloca_array_hoisted: the count
  // literal is embedded in the instruction rather than referenced by ValueId.
  ValueId alloca_array_const(Type* elemTy, long long count,
                              BasicBlock* targetBB, std::size_t& idx);
  ValueId gep(Type* elemTy, ValueId ptr, ValueId idx);
  ValueId gep_struct(Type* structTy, ValueId ptr, unsigned fieldIdx);
  ValueId gep_array(Type* arrayTy, ValueId ptr, ValueId idx);
  ValueId load_ty(Type* valTy, ValueId ptr);
  void    store_ty(Type* valTy, ValueId ptr, ValueId val);
  // Declare that `addr` addresses an object only ever accessed as `valTy`, or
  // as bytes (DG-6-5-A). Every later load_ty / store_ty through exactly that
  // value at a scalar type of the same kind and width is emitted
  // MemAccess::Typed, whichever lowering helper emits it. A ValueId is unique
  // in the module, so the registration cannot reach another address.
  void    mark_typed_address(ValueId addr, Type* valTy);
  void    memcpy(ValueId dst, ValueId src, ValueId sizeBytes);
  void    memmove(ValueId dst, ValueId src, ValueId sizeBytes);
  void    memset(ValueId dst, ValueId byteValue, ValueId sizeBytes);
  // Produce the i64 allocation size (in bytes, including alignment padding) of a
  // type, resolved against the target DataLayout at BIR -> LLVM lowering. The
  // queried type rides on sourceTy; the result type is i64.
  ValueId size_of_ty(Type* ty);

  ValueId call(Function& callee, std::initializer_list<ValueId> args, Type* retTy);
  ValueId call_v(Function& callee, const std::vector<ValueId>& args, Type* retTy);

  // ---- procedure-variable / indirect-call support ----
  // Produce a pointer value holding the address of a named function.
  // fnPtrTy should be typePtr(typeFnV(...)).
  ValueId fn_addr(const std::string& name, Type* fnPtrTy);
  // Produce a pointer value holding the address of a named global.
  // ptrTy should be typePtr(<global's value type>).
  ValueId global_addr(const std::string& name, Type* ptrTy);
  // Hoisted global address: same value, inserted into the entry block at the
  // hoist index so it precedes every later hoisted alloca and every use.
  ValueId global_addr_hoisted(const std::string& name, Type* ptrTy,
                              BasicBlock* targetBB, std::size_t& idx);
  // Emit an indirect call through a function pointer.
  // fnTy must be TypeKind::Function (the callee's signature, not the ptr).
  // fnPtr is ops[0]; args follow in ops[1..].
  ValueId call_indirect_v(Type* fnTy, ValueId fnPtr, const std::vector<ValueId>& args);
  void    ret_i32(ValueId v);
  void    ret_void();
  void    ret_val(Type* ty, ValueId v);

  // ---- floating-point arithmetic ----
  ValueId add_f64(ValueId a, ValueId b);
  ValueId sub_f64(ValueId a, ValueId b);
  ValueId mul_f64(ValueId a, ValueId b);
  ValueId fdiv_f64(ValueId a, ValueId b);
  ValueId fcmp_f64(ICmpPred p, ValueId a, ValueId b);
  ValueId fptosi(ValueId v);   // f64 → i64
  ValueId sitofp(ValueId v);   // i64 → f64
  // BUCHAR/1-52: the unsigned reading of the same i64. One Op::Cast like
  // sitofp, with the conversion kind carried in immI64 as widen_int carries its
  // extension kind; the emitter picks uitofp over sitofp from it.
  ValueId uitofp(ValueId v);   // u64 → f64

  // ---- integer width conversion (BUCHAR/1-13) ----
  // Reduce an integer to `bits` (LLVM trunc), and widen one back out to 64,
  // sign- or zero-extending according to the source type's signedness. Both
  // emit Op::Cast; the emitter picks the LLVM instruction from the operand and
  // result widths, so `isUnsigned` only has to distinguish sext from zext.
  ValueId trunc_int(ValueId v, unsigned bits);
  ValueId widen_int(ValueId v, bool isUnsigned);

  // ---- function parameter value ----
  ValueId arg(int index, Type* ty = nullptr);

  // ---- control-flow terminators ----
  void br(const std::string& target);
  void cond_br(ValueId cond, const std::string& if_true, const std::string& if_false);

  // ---- pointer operations ----
  ValueId ptr_null(Type* ptrTy);
  ValueId new_heap(Type* pointeeTy);
  void    dispose_heap(ValueId ptrVal);
  ValueId arc_retain(ValueId userPtr);   // ARC retain — null-safe; returns same pointer
  void    arc_release(ValueId userPtr);  // ARC release — null-safe; destructor+free at 0

  // ---- dynamic function-type constructor ----
  Type* typeFnV(Type* ret, const std::vector<Type*>& params);

  // convenience shorthands (naming mirrors the earlier sketch)
  Function* function(const std::string& name, Type* fnTy) { return &createFunction(name, fnTy); }
  BasicBlock* block(Function* f, const std::string& name)  { return &createBlock(*f, name); }
  void positionAtEnd(BasicBlock* bb) { BB = bb; }
};

} // namespace bucle::bir

#endif // BUCLE_BIR_BUILDER_HPP
