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
// allocators to `bucle_heaptrc_*` wrappers and emits a report call before `main`
// returns. Call ONLY when the diagnostic regime is requested and ONLY after
// materializeBuiltinRuntime; the release regime never calls it, so its IR is
// byte-identical to before.
//
//   Balance (Tier A): the wrappers keep process-wide alloc/free counters and a
//     synthesized report prints a leak warning iff the balance is nonzero. No
//     external dependency; nothing extra to link.
//   Trace (Tier B): the wrappers call the native `bucle_heaptrc_rt` runtime
//     (record/forget) which captures a per-block backtrace; the compiler also
//     emits a per-module {function-address, name} table + a startup ctor that
//     registers it, so the exit report labels each leaked block's stack with our
//     own function names (no OS symbolizer / debug info needed). Requires the
//     `bucle_heaptrc_rt` object (+ platform capture lib) on the program link.
enum class HeapTrackMode { Balance, Trace };
void installHeapTracking(llvm::Module& module,
                         HeapTrackMode mode = HeapTrackMode::Balance);

// Register a language-specific runtime materializer.  The callback is called
// by materializeBuiltinRuntime after the generic write/read helpers and before
// the ARC runtime, so declared ARC function stubs are visible.
// Called once at static-init time by each language's *_runtime.cpp.
void registerLanguageRuntime(const std::string& langKey,
                             std::function<void(llvm::Module&)> materializer);

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_LLVM_RUNTIME_HPP
