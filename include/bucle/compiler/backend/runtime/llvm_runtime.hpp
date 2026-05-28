// =============================================
// File: include\bucle\runtime\llvm_runtime.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_RUNTIME_LLVM_RUNTIME_HPP
#define BUCLE_RUNTIME_LLVM_RUNTIME_HPP

namespace llvm { class Module; }

#include <functional>
#include <string>

namespace bucle::runtime {

void materializeBuiltinRuntime(llvm::Module& module);

// Register a language-specific runtime materializer.  The callback is called
// by materializeBuiltinRuntime after the generic write/read helpers and before
// the ARC runtime, so declared ARC function stubs are visible.
// Called once at static-init time by each language's *_runtime.cpp.
void registerLanguageRuntime(const std::string& langKey,
                             std::function<void(llvm::Module&)> materializer);

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_LLVM_RUNTIME_HPP
