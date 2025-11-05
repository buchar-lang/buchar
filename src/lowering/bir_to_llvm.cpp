// =============================================
// File: src\lowering\bir_to_llvm.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/lowering/bir_to_llvm.hpp>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>

namespace bucle::lowering {

std::unique_ptr<LLVMOut> lowerBIRtoLLVM(const bucle::bir::Module&, const BIRToLLVMOptions&) {
  auto out = std::make_unique<LLVMOut>();
  out->ctx = std::make_unique<llvm::LLVMContext>();
  out->mod = std::make_unique<llvm::Module>("bucle-module", *out->ctx);
  // TODO: map BIR types/funcs/blocks/instructions to LLVM 22 using IRBuilder
  return out;
}

} // namespace bucle::lowering
