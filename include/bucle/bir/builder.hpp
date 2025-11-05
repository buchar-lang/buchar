// =============================================
// File: include\bucle\bir\module.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_BIR_BUILDER_HPP
#define BUCLE_BIR_BUILDER_HPP

#include <bucle/bir/module.hpp>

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
};

} // namespace bucle::bir

#endif // BUCLE_BIR_BUILDER_HPP
