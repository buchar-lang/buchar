// =============================================
// File: include\bucle\lowering\bir_to_llvm.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWERING_BIR_TO_LLVM_HPP
#define BUCLE_LOWERING_BIR_TO_LLVM_HPP

#include <memory>

namespace llvm { class LLVMContext; class Module; }
namespace bucle { namespace bir { struct Module; } }

namespace bucle::lowering {
  
struct BIRToLLVMOptions { int optLevel = 2; /* fast-math flags etc. */ };

struct LLVMOut {
  std::unique_ptr<llvm::LLVMContext> ctx;
  std::unique_ptr<llvm::Module>      mod;
};

/// Returns nullptr on failure in your impl; skeleton returns nullptr until implemented.
std::unique_ptr<LLVMOut> lowerBIRtoLLVM(const bucle::bir::Module& in,
                                        const BIRToLLVMOptions& opt);

} // bucle::lowering

#endif // BUCLE_LOWERING_BIR_TO_LLVM_HPP
