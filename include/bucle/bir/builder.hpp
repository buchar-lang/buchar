// =============================================
// File: include\bucle\bir\builder.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_BUILDER_HPP
#define BUCLE_BIR_BUILDER_HPP

#include <bucle/bir/module.hpp>
#include <bucle/bir/instruction.hpp>
#include <initializer_list>

namespace bucle::bir {

struct Builder {
  Module* M = nullptr;
  Function* F = nullptr;
  BasicBlock* BB = nullptr;
  ValueId nextId = 1;

  explicit Builder(Module* m) : M(m) {}

  Function& createFunction(const std::string& name, Type* fnTy);
  BasicBlock& createBlock(Function& f, const std::string& name);
  Instr& emit(Instr I);
  ValueId fresh() { return nextId++; }

  // ---- Minimal type helpers (owned by Module->types) ----
  Type* typeVoid();
  Type* typeI32();
  Type* typeI64();
  Type* typeFn(Type* ret, std::initializer_list<Type*> params);

  // ---- Minimal IR helpers for Stage-2 ----
  // position is already tracked by BB/F
  ValueId const_i64(long long v);
  ValueId add_i64(ValueId a, ValueId b);
  ValueId call(Function& callee, std::initializer_list<ValueId> args, Type* retTy);
  void    ret_i32(ValueId v);

  // convenience shorthands (naming mirrors the earlier sketch)
  Function* function(const std::string& name, Type* fnTy) { return &createFunction(name, fnTy); }
  BasicBlock* block(Function* f, const std::string& name)  { return &createBlock(*f, name); }
  void positionAtEnd(BasicBlock* bb) { BB = bb; }
};

} // namespace bucle::bir

#endif // BUCLE_BIR_BUILDER_HPP
