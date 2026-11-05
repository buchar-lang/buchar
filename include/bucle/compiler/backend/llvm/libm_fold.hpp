// =============================================
// File: include\bucle\compiler\backend\llvm\libm_fold.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_LLVM_LIBM_FOLD_HPP
#define BUCLE_COMPILER_BACKEND_LLVM_LIBM_FOLD_HPP

#include <llvm/IR/PassManager.h>

namespace bucle::llvmutil {

// BUCLE/LIBM-FOLD: replace a call to one of the seventeen bucle_libm_* entry
// points whose arguments are all constants with the value the program would
// compute.
//
// LLVM folds a libm call on constants only for the names it knows, and with the
// library of the machine running the compiler. The program computes with its
// own copy of LLVM libc (the bucle_libm_rt fragment), so a host fold is a value
// the program would not have computed. This pass folds with
// bucle::runtime::libm instead, which is that fragment's sources compiled into
// the compiler with the same flags and the same x86-64-v3 target, so a folded
// constant and a run-time call agree bit for bit - a NaN's payload included.
//
// A call qualifies when its callee is named as an entry point, has exactly the
// entry point's type, and every argument is a double constant. Every result is
// folded, a NaN or an infinity too: the entry points set no errno and raise no
// flag, so the value is all a call produces. Removing the call is therefore
// safe whatever attributes the call site carries.
//
// bucle::runtime::libm is AVX2 and FMA code. On a host without both, the pass
// folds nothing and every call stays, so the program still computes the value
// itself.
class LibmFoldPass : public llvm::PassInfoMixin<LibmFoldPass> {
public:
  llvm::PreservedAnalyses run(llvm::Function& F,
                              llvm::FunctionAnalysisManager& FAM);
};

// Whether this machine can run bucle::runtime::libm: AVX2 and FMA, the
// x86-64-v3 features it is compiled for. Asked once per process.
bool hostCanFoldLibm();

} // namespace bucle::llvmutil

#endif // BUCLE_COMPILER_BACKEND_LLVM_LIBM_FOLD_HPP
