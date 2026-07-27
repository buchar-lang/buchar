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

// HEAPTRC diagnostic regime (Free-Pascal `-gh` analogue). Redirects the CRT
// allocators to `bucle_heaptrc_*` wrappers that keep a process-wide
// allocation/free balance and emits a `bucle_heaptrc_report` call before `main`
// returns (a nonzero balance prints a leak warning). Call ONLY when the
// diagnostic regime is requested and ONLY after materializeBuiltinRuntime; the
// release regime never calls it, so its IR is byte-identical to before.
void installHeapTracking(llvm::Module& module);

// Register a language-specific runtime materializer.  The callback is called
// by materializeBuiltinRuntime after the generic write/read helpers and before
// the ARC runtime, so declared ARC function stubs are visible.
// Called once at static-init time by each language's *_runtime.cpp.
void registerLanguageRuntime(const std::string& langKey,
                             std::function<void(llvm::Module&)> materializer);

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_LLVM_RUNTIME_HPP
