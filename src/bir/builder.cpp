// =============================================
// File: src\bir\builder.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/bir/builder.hpp>
#include <algorithm>

namespace bucle::bir {

Function& Builder::createFunction(const std::string& name, Type* fnTy) {
  M->funcs.push_back(Function{});
  auto& f = M->funcs.back();
  f.name = name; f.type = fnTy;
  return f;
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

Type* Builder::typeI32()  { 
  return append_type(M, Type{TypeKind::I, 32}); 
}

Type* Builder::typeI64()  { 
  return append_type(M, Type{TypeKind::I, 64}); 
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

ValueId Builder::add_i64(ValueId a, ValueId b) {
  Instr I; I.op = Op::Add; I.hasResult = true; I.ty = typeI64(); I.ops = {a, b};
  return emit(std::move(I)).id;
}

ValueId Builder::call(Function& callee, std::initializer_list<ValueId> args, Type* retTy) {
  Instr I; I.op = Op::Call; I.ty = retTy; I.ops.assign(args.begin(), args.end());
  // If return type is void, the call has no result
  I.hasResult = (retTy && retTy->kind != TypeKind::Void);
  I.callee = callee.name;
  return emit(std::move(I)).id;
}

void Builder::ret_i32(ValueId v) {
  Instr I; I.op = Op::Ret; I.hasResult = false; I.ty = typeI32(); I.ops = {v};
  emit(std::move(I));
}

} // namespace bucle::bir