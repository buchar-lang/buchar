// =============================================
// File: src\bir\builder.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/bir/builder.hpp>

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

} // namespace bucle::bir