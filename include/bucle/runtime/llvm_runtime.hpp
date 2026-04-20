// =============================================
// File: include\bucle\runtime\llvm_runtime.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_RUNTIME_LLVM_RUNTIME_HPP
#define BUCLE_RUNTIME_LLVM_RUNTIME_HPP

namespace llvm { class Module; }

namespace bucle::runtime {

void materializeBuiltinRuntime(llvm::Module& module);

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_LLVM_RUNTIME_HPP
