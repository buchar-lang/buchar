// =============================================
// File: include\bucle\lowering\bir_to_llvm.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LOWERING_BIR_TO_LLVM_HPP
#define BUCLE_LOWERING_BIR_TO_LLVM_HPP

#include <memory>
#include <string>

namespace llvm { class LLVMContext; class Module; }
namespace bucle { namespace bir { struct Module; } }

namespace bucle::lowering {
  
struct BIRToLLVMOptions {
  int optLevel = 2; /* fast-math flags etc. */
  // Target data layout string, supplied by the caller (the backend owns target
  // selection). Sizes are measured during lowering — Op::SizeOf folds to a byte
  // count here — so an empty layout falls back to LLVM's default, under which
  // i64 has 4-byte ABI alignment and any aggregate with padding mis-measures.
  std::string dataLayout;
};

struct LLVMOut {
  std::unique_ptr<llvm::LLVMContext> ctx;
  std::unique_ptr<llvm::Module>      mod;
};

/// Returns nullptr on failure: an instruction operand that names no value
/// lowered before it, which is reported on llvm::errs (BUCHAR/1-101).
std::unique_ptr<LLVMOut> lowerBIRtoLLVM(const bucle::bir::Module& in,
                                        const BIRToLLVMOptions& opt);

} // bucle::lowering

#endif // BUCLE_LOWERING_BIR_TO_LLVM_HPP
