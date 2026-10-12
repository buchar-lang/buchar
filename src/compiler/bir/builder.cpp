// =============================================
// File: src\compiler\bir\builder.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/bir/builder.hpp>
#include <algorithm>

namespace bucle::bir {

Function& Builder::createFunction(const std::string& name, Type* fnTy) {
  M->funcs.push_back(Function{});
  auto& f = M->funcs.back();
  f.name = name; f.type = fnTy;
  return f;
}

Global& Builder::createGlobal(const std::string& name, Type* valTy, bool isConst,
                              GlobalInit init) {
  M->globals.push_back(Global{});
  auto& g = M->globals.back();
  g.name = name; g.type = valTy; g.isConst = isConst; g.init = std::move(init);
  return g;
}

Global& Builder::createExternalGlobal(const std::string& name, Type* valTy) {
  M->globals.push_back(Global{});
  auto& g = M->globals.back();
  g.name = name; g.type = valTy; g.isExternalDecl = true;
  return g;
}

BasicBlock& Builder::createBlock(Function& f, const std::string& name) {
  f.blocks.push_back(BasicBlock{});
  auto& bb = f.blocks.back();
  bb.name = name;
  BB = &bb; F = &f;
  return bb;
}

Instr& Builder::emit(Instr I) {
  if (I.hasResult && I.id == kNoValue) I.id = fresh();
  BB->insts.push_back(std::move(I));
  return BB->insts.back();
}
  
// ---- type helpers ---------------------------------------------------------
static Type* append_type(Module* M, Type t) {
  M->types.push_back(new Type(std::move(t)));
  return M->types.back();
}

Type* Builder::typeVoid() { 
  return append_type(M, Type{TypeKind::Void}); 
}

Type* Builder::typeI1() {
  return append_type(M, Type{TypeKind::I, 1});
}

Type* Builder::typeI8() {
  return append_type(M, Type{TypeKind::I, 8});
}

Type* Builder::typePtr(Type* elem, CopyKind copyKind) {
  Type T;
  T.kind = TypeKind::Ptr;
  T.copyKind = copyKind;
  if (elem) T.params.push_back(elem);
  return append_type(M, std::move(T));
}

Type* Builder::typeI32()  { 
  return append_type(M, Type{TypeKind::I, 32}); 
}

Type* Builder::typeI64()  {
  return append_type(M, Type{TypeKind::I, 64});
}

Type* Builder::typeInt(unsigned bits) {
  return append_type(M, Type{TypeKind::I, bits});
}

Type* Builder::typeF64() {
  return append_type(M, Type{TypeKind::F, 64});
}

Type* Builder::typeFn(Type* ret, std::initializer_list<Type*> params) {
  Type T; T.kind = TypeKind::Function;
  T.params.assign(params.begin(), params.end()); // params[0..n-1]
  // store ret type at the end (simple convention) or keep separately;
  // we’ll store ret at params.back() for now (document in lowering/emit).
  T.params.push_back(ret);
  return append_type(M, std::move(T));
}

// ---- IR helpers -----------------------------------------------------------
ValueId Builder::const_i64(long long v) {
  Instr I; I.op = Op::ConstI64; I.hasResult = true; I.ty = typeI64(); I.immI64 = v;
  return emit(std::move(I)).id;
}

ValueId Builder::const_int(Type* integerTy, long long v) {
  Instr I;
  I.op = Op::ConstI64;
  I.hasResult = true;
  I.ty = integerTy;
  I.immI64 = v;
  return emit(std::move(I)).id;
}

ValueId Builder::const_i1(bool v) {
  Instr I;
  I.op = Op::ConstI64;
  I.hasResult = true;
  I.ty = typeI1();
  I.immI64 = v ? 1 : 0;
  return emit(std::move(I)).id;
}

ValueId Builder::const_f64(double v) {
  Instr I;
  I.op = Op::ConstF64;
  I.hasResult = true;
  I.ty = typeF64();
  I.immF64 = v;
  return emit(std::move(I)).id;
}

ValueId Builder::const_cstr(const std::string& text) {
  Instr I;
  I.op = Op::ConstCString;
  I.hasResult = true;
  I.ty = typePtr(typeI8());
  I.immStr = text;
  return emit(std::move(I)).id;
}

ValueId Builder::add_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Add; I.hasResult = true; I.ty = typeI64(); I.ops = {a, b};
  return emit(std::move(I)).id;
}

ValueId Builder::sub_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Sub; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::mul_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Mul; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::sdiv_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::SDiv; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::udiv_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::UDiv; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::srem_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::SRem; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::urem_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::URem; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}

ValueId Builder::and_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::And; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::or_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Or; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::xor_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Xor; I.hasResult = true; I.ty = typeI64(); I.ops = {a,b};
  return emit(std::move(I)).id;
}
ValueId Builder::shl_i64(ValueId v, ValueId amt) {
  Instr I; I.op = Op::Shl; I.hasResult = true; I.ty = typeI64(); I.ops = {v,amt};
  return emit(std::move(I)).id;
}
ValueId Builder::lshr_i64(ValueId v, ValueId amt) {
  Instr I; I.op = Op::LShr; I.hasResult = true; I.ty = typeI64(); I.ops = {v,amt};
  return emit(std::move(I)).id;
}
ValueId Builder::ashr_i64(ValueId v, ValueId amt) {
  Instr I; I.op = Op::AShr; I.hasResult = true; I.ty = typeI64(); I.ops = {v,amt};
  return emit(std::move(I)).id;
}

ValueId Builder::icmp_i64(ICmpPred p, ValueId a, ValueId b) {
  Instr I; I.op = Op::Icmp; I.hasResult = true; I.ty = typeI1(); I.ops = {a,b}; I.icmpPred = p;
  return emit(std::move(I)).id;
}

ValueId Builder::not_i64(ValueId v) {
  // v XOR -1
  auto allOnes = const_i64(-1);
  return xor_i64(v, allOnes);
}

ValueId Builder::alloca_ty(Type* elemTy) {
  Instr I;
  I.op = Op::Alloca;
  I.hasResult = true;
  I.ty = typePtr(elemTy);
  return emit(std::move(I)).id;
}

ValueId Builder::alloca_ty_hoisted(Type* elemTy, BasicBlock* targetBB,
                                    std::size_t& idx) {
  Instr I;
  I.op = Op::Alloca;
  I.hasResult = true;
  I.ty = typePtr(elemTy);
  I.id = fresh();
  targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx), I);
  ++idx;
  return I.id;
}

void Builder::store_null_hoisted(Type* slotElemPtrTy, ValueId slot,
                                 BasicBlock* targetBB, std::size_t& idx) {
  // PtrNull constant, then Store — both inserted into the entry block at idx.
  // PtrNull lowers to an LLVM ConstantPointerNull, but its BIR instruction must
  // precede the Store in the same block so the value is mapped before use.
  Instr N;
  N.op = Op::PtrNull;
  N.hasResult = true;
  N.ty = slotElemPtrTy;
  N.id = fresh();
  targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx), N);
  ++idx;
  Instr S;
  S.op = Op::Store;
  S.hasResult = false;
  S.ty = slotElemPtrTy;
  S.ops = {slot, N.id};
  targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx), S);
  ++idx;
}

void Builder::memset_zero_hoisted(Type* inlineTy, ValueId slot,
                                  BasicBlock* targetBB, std::size_t& idx) {
  auto insertAt = [&](Instr I) {
    targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx),
                           std::move(I));
    ++idx;
  };
  Instr Z;
  Z.op = Op::ConstI64; Z.hasResult = true; Z.ty = typeI64(); Z.immI64 = 0; Z.id = fresh();
  ValueId zeroId = Z.id;
  insertAt(std::move(Z));
  Instr Sz;
  Sz.op = Op::SizeOf; Sz.hasResult = true; Sz.ty = typeI64(); Sz.sourceTy = inlineTy;
  Sz.id = fresh();
  ValueId sizeId = Sz.id;
  insertAt(std::move(Sz));
  Instr M;
  M.op = Op::MemSet; M.hasResult = false; M.ops = {slot, zeroId, sizeId};
  insertAt(std::move(M));
}

// Two scalar types the backend lowers to the same LLVM type. Types are not
// uniqued, so identity would miss an equal type built by another helper.
static bool same_scalar_type(const Type* a, const Type* b) {
  if (!a || !b || a->kind != b->kind) return false;
  if (a->kind == TypeKind::Ptr) return true;
  return (a->kind == TypeKind::I || a->kind == TypeKind::F) && a->bits == b->bits;
}

static MemAccess access_through(const Builder& b, ValueId ptr, const Type* valTy) {
  const auto it = b.typedAddresses.find(ptr);
  if (it == b.typedAddresses.end() || !same_scalar_type(it->second, valTy))
    return MemAccess::Untyped;
  return MemAccess::Typed;
}

ValueId Builder::load_ty(Type* valTy, ValueId ptr) {
  Instr I;
  I.op = Op::Load;
  I.hasResult = true;
  I.ty = valTy;
  I.ops = {ptr};
  I.access = access_through(*this, ptr, valTy);
  return emit(std::move(I)).id;
}

void Builder::store_ty(Type* valTy, ValueId ptr, ValueId val) {
  Instr I;
  I.op = Op::Store;
  I.hasResult = false;
  I.ty = valTy;
  I.ops = {ptr, val};
  I.access = access_through(*this, ptr, valTy);
  emit(std::move(I));
}

void Builder::mark_typed_address(ValueId addr, Type* valTy) {
  if (addr == kNoValue || !valTy) return;
  typedAddresses[addr] = valTy;
}

ValueId Builder::call(Function& callee, std::initializer_list<ValueId> args, Type* retTy) {
  Instr I; I.op = Op::Call; I.ty = retTy; I.ops.assign(args.begin(), args.end());
  I.hasResult = (retTy && retTy->kind != TypeKind::Void);
  I.callee = callee.name;
  return emit(std::move(I)).id;
}

ValueId Builder::call_v(Function& callee, const std::vector<ValueId>& args, Type* retTy) {
  Instr I; I.op = Op::Call; I.ty = retTy; I.ops = args;
  I.hasResult = (retTy && retTy->kind != TypeKind::Void);
  I.callee = callee.name;
  return emit(std::move(I)).id;
}

ValueId Builder::fn_addr(const std::string& name, Type* fnPtrTy) {
  Instr I;
  I.op = Op::FnAddr;
  I.hasResult = true;
  I.ty = fnPtrTy;
  I.callee = name;
  return emit(std::move(I)).id;
}

ValueId Builder::global_addr(const std::string& name, Type* ptrTy) {
  Instr I;
  I.op = Op::GlobalAddr;
  I.hasResult = true;
  I.ty = ptrTy;
  I.callee = name;
  return emit(std::move(I)).id;
}

ValueId Builder::global_addr_hoisted(const std::string& name, Type* ptrTy,
                                     BasicBlock* targetBB, std::size_t& idx) {
  // Same address value as global_addr, but inserted into the entry block at the
  // hoist index rather than appended at the current point — mirrors
  // store_null_hoisted, and for the same reason: a cached address must be mapped
  // before every use, and later hoisted allocas insert *ahead* of anything
  // appended earlier, which would otherwise leave the address defined after the
  // instruction that reads it (BUCHAR/1-7 promoted top-level values).
  // GlobalAddr lowers to an LLVM constant, so its position is free.
  Instr I;
  I.op = Op::GlobalAddr;
  I.hasResult = true;
  I.ty = ptrTy;
  I.callee = name;
  I.id = fresh();
  targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx), I);
  ++idx;
  return I.id;
}

ValueId Builder::call_indirect_v(Type* fnTy, ValueId fnPtr, const std::vector<ValueId>& args) {
  Instr I;
  I.op = Op::CallIndirect;
  I.ty = fnTy;  // function type (not pointer); LLVM needs it for CreateCall
  I.ops.reserve(1 + args.size());
  I.ops.push_back(fnPtr);
  I.ops.insert(I.ops.end(), args.begin(), args.end());
  // has a result iff return type is non-void
  bool hasRet = false;
  if (fnTy && fnTy->kind == TypeKind::Function && !fnTy->params.empty())
    hasRet = (fnTy->params.back()->kind != TypeKind::Void);
  I.hasResult = hasRet;
  return emit(std::move(I)).id;
}

void Builder::ret_i32(ValueId v) {
  Instr I; I.op = Op::Ret; I.hasResult = false; I.ty = typeI32(); I.ops = {v};
  emit(std::move(I));
}

void Builder::ret_void() {
  Instr I; I.op = Op::Ret; I.hasResult = false; I.ty = typeVoid();
  emit(std::move(I));
}

void Builder::ret_val(Type* ty, ValueId v) {
  Instr I; I.op = Op::Ret; I.hasResult = false; I.ty = ty; I.ops = {v};
  emit(std::move(I));
}

// ---- floating-point arithmetic ----

ValueId Builder::add_f64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Add; I.hasResult = true; I.ty = typeF64(); I.ops = {a, b};
  return emit(std::move(I)).id;
}

ValueId Builder::sub_f64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Sub; I.hasResult = true; I.ty = typeF64(); I.ops = {a, b};
  return emit(std::move(I)).id;
}

ValueId Builder::mul_f64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Mul; I.hasResult = true; I.ty = typeF64(); I.ops = {a, b};
  return emit(std::move(I)).id;
}

ValueId Builder::fdiv_f64(ValueId a, ValueId b) {
  Instr I; I.op = Op::SDiv; I.hasResult = true; I.ty = typeF64(); I.ops = {a, b};
  return emit(std::move(I)).id;
}

ValueId Builder::fcmp_f64(ICmpPred p, ValueId a, ValueId b) {
  Instr I; I.op = Op::Fcmp; I.hasResult = true; I.ty = typeI1(); I.ops = {a, b}; I.icmpPred = p;
  return emit(std::move(I)).id;
}

ValueId Builder::fptosi(ValueId v) {
  Instr I; I.op = Op::Cast; I.hasResult = true; I.ty = typeI64(); I.ops = {v};
  return emit(std::move(I)).id;
}

ValueId Builder::sitofp(ValueId v) {
  Instr I; I.op = Op::Cast; I.hasResult = true; I.ty = typeF64(); I.ops = {v};
  return emit(std::move(I)).id;
}

ValueId Builder::uitofp(ValueId v) {
  Instr I; I.op = Op::Cast; I.hasResult = true; I.ty = typeF64(); I.ops = {v};
  I.immI64 = 1;
  return emit(std::move(I)).id;
}

ValueId Builder::trunc_int(ValueId v, unsigned bits) {
  Instr I; I.op = Op::Cast; I.hasResult = true; I.ty = typeInt(bits); I.ops = {v};
  return emit(std::move(I)).id;
}

ValueId Builder::widen_int(ValueId v, bool isUnsigned) {
  Instr I; I.op = Op::Cast; I.hasResult = true; I.ty = typeI64(); I.ops = {v};
  // immI64 is free on a Cast (it carries a payload only for ConstI64 and Arg),
  // so the extension kind rides there rather than in a new Instr field.
  I.immI64 = isUnsigned ? 1 : 0;
  return emit(std::move(I)).id;
}

// ---- function parameter value ----

ValueId Builder::arg(int index, Type* ty) {
  Instr I; I.op = Op::Arg; I.hasResult = true;
  I.ty = ty ? ty : typeI64();
  I.immI64 = static_cast<long long>(index);
  return emit(std::move(I)).id;
}

// ---- control-flow terminators ----

void Builder::br(const std::string& target) {
  Instr I; I.op = Op::Br; I.hasResult = false; I.immStr = target;
  emit(std::move(I));
}

void Builder::cond_br(ValueId cond, const std::string& if_true, const std::string& if_false) {
  Instr I; I.op = Op::CondBr; I.hasResult = false;
  I.ops = {cond}; I.immStr = if_true; I.callee = if_false;
  emit(std::move(I));
}

// ---- dynamic function-type constructor ----

Type* Builder::typeFnV(Type* ret, const std::vector<Type*>& params) {
  Type T; T.kind = TypeKind::Function;
  T.params = params;
  T.params.push_back(ret);
  return append_type(M, std::move(T));
}

// ---- array type and element access ----

Type* Builder::typeArray(Type* elemTy, unsigned count) {
  Type T;
  T.kind = TypeKind::Array;
  T.bits = count;
  if (elemTy) T.params.push_back(elemTy);
  return append_type(M, std::move(T));
}

Type* Builder::typeStruct(const std::string& name, const std::vector<Type*>& fieldTypes) {
  Type T;
  T.kind = TypeKind::Struct;
  T.name = name;
  T.params = fieldTypes;
  return append_type(M, std::move(T));
}

Type* Builder::typeFixedString(std::uint32_t capacity) {
  if (capacity == 0 || capacity > kMaxFixedStringCapacity) return nullptr;

  Type* dataTy = typeArray(typeI8(), capacity + 1U);
  return typeStruct("fixed_string[" + std::to_string(capacity) + "]",
                    {typeI32(), dataTy});
}

ValueId Builder::alloca_array(Type* elemTy, ValueId countVal) {
  Instr I;
  I.op = Op::Alloca;
  I.hasResult = true;
  I.ty = typePtr(elemTy);  // result: ptr to elemTy (first element)
  I.ops = {countVal};      // non-empty ops signals counted alloca to lowering
  return emit(std::move(I)).id;
}

ValueId Builder::alloca_array_hoisted(Type* elemTy, ValueId countVal,
                                       BasicBlock* targetBB, std::size_t& idx) {
  Instr I;
  I.op = Op::Alloca;
  I.hasResult = true;
  I.ty = typePtr(elemTy);
  I.id = fresh();
  I.ops = {countVal};
  targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx), I);
  ++idx;
  return I.id;
}

ValueId Builder::alloca_array_const(Type* elemTy, long long count,
                                     BasicBlock* targetBB, std::size_t& idx) {
  Instr I;
  I.op = Op::Alloca;
  I.hasResult = true;
  I.ty = typePtr(elemTy);
  I.id = fresh();
  I.immI64 = count;           // count embedded; ops left empty (no ValueId reference)
  targetBB->insts.insert(targetBB->insts.begin() + static_cast<std::ptrdiff_t>(idx), I);
  ++idx;
  return I.id;
}

ValueId Builder::gep(Type* elemTy, ValueId ptr, ValueId idx) {
  Instr I;
  I.op = Op::GEP;
  I.hasResult = true;
  I.ty = typePtr(elemTy);  // result: ptr to element
  I.ops = {ptr, idx};
  return emit(std::move(I)).id;
}

ValueId Builder::gep_struct(Type* structTy, ValueId ptr, unsigned fieldIdx) {
  Instr I;
  I.op = Op::GEPStruct;
  I.hasResult = true;
  I.ty = structTy;                              // struct type; lowering uses it for CreateInBoundsGEP
  I.immI64 = static_cast<long long>(fieldIdx);
  I.ops = {ptr};
  return emit(std::move(I)).id;
}

ValueId Builder::gep_array(Type* arrayTy, ValueId ptr, ValueId idx) {
  Instr I;
  I.op = Op::GEPArray;
  I.hasResult = true;
  I.sourceTy = arrayTy;
  Type* elemTy = arrayTy && arrayTy->kind == TypeKind::Array
                     && arrayTy->params.size() == 1
                   ? arrayTy->params.front()
                   : nullptr;
  I.ty = typePtr(elemTy);
  I.ops = {ptr, idx};
  return emit(std::move(I)).id;
}

void Builder::memcpy(ValueId dst, ValueId src, ValueId sizeBytes) {
  Instr I;
  I.op = Op::MemCopy;
  I.ops = {dst, src, sizeBytes};
  emit(std::move(I));
}

void Builder::memmove(ValueId dst, ValueId src, ValueId sizeBytes) {
  Instr I;
  I.op = Op::MemMove;
  I.ops = {dst, src, sizeBytes};
  emit(std::move(I));
}

void Builder::memset(ValueId dst, ValueId byteValue, ValueId sizeBytes) {
  Instr I;
  I.op = Op::MemSet;
  I.ops = {dst, byteValue, sizeBytes};
  emit(std::move(I));
}

ValueId Builder::size_of_ty(Type* ty) {
  Instr I;
  I.op = Op::SizeOf;
  I.hasResult = true;
  I.ty = typeI64();   // result type: byte count
  I.sourceTy = ty;    // queried type; lowering computes sizeof via DataLayout
  return emit(std::move(I)).id;
}

ValueId Builder::ptr_null(Type* ptrTy) {
  Instr I;
  I.op = Op::PtrNull;
  I.hasResult = true;
  I.ty = ptrTy;
  return emit(std::move(I)).id;
}

ValueId Builder::new_heap(Type* pointeeTy) {
  Instr I;
  I.op = Op::New;
  I.hasResult = true;
  I.ty = pointeeTy; // pointee type; lowering computes sizeof(pointee) for malloc
  return emit(std::move(I)).id;
}

void Builder::dispose_heap(ValueId ptrVal) {
  Instr I;
  I.op = Op::Dispose;
  I.hasResult = false;
  I.ops = {ptrVal};
  emit(std::move(I));
}

ValueId Builder::arc_retain(ValueId userPtr) {
  Instr I;
  I.op = Op::ArcRetain;
  I.hasResult = true;
  I.ty = typePtr(typeI8()); // returns the same pointer
  I.ops = {userPtr};
  return emit(std::move(I)).id;
}

void Builder::arc_release(ValueId userPtr) {
  Instr I;
  I.op = Op::ArcRelease;
  I.hasResult = false;
  I.ops = {userPtr};
  emit(std::move(I));
}

} // namespace bucle::bir
