// =============================================
// File: include\bucle\runtime\llvm_runtime.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_RUNTIME_LLVM_RUNTIME_HPP
#define BUCLE_RUNTIME_LLVM_RUNTIME_HPP

namespace llvm { class Module; }

#include <cstdint>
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
// Either report opens with one unconditional `HEAPTRC-CENSUS: allocs=.. frees=..
// live=..` line (BUCLE/HARN-10), so a reader can tell a program that balanced
// from one that never allocated. Findings keep the `HEAPTRC:` prefix to
// themselves.
enum class HeapTrackMode { Balance, Trace };
void installHeapTracking(llvm::Module& module,
                         HeapTrackMode mode = HeapTrackMode::Balance);

// FAULTALLOC diagnostic regime (BUCLE/HARN-7). Redirects the CRT allocators to
// `bucle_faultalloc_*` wrappers that count every allocation call and make the
// `failAt`-th one - and only that one - return NULL without reaching the CRT,
// then emits a report call before `main` returns. This is the only way to
// execute the runtime's allocation-failure paths - the
// `BUCLE_RT_STATUS_ALLOCATION_FAILED` status, and the `bucle_rt_ws_abort` that
// makes a failed kernel atomic - which are otherwise argued from the code and
// never run.
//
// Reaches runtime-fragment bitcode for the reason `bucle_rt_platform.h` states:
// `bucle_rt_alloc` is always_inline, so a kernel's call site still reads
// `malloc` and this name-keyed module pass can see it. Nothing in the runtime,
// in a fragment, or in the ABI changes.
//
// `failAt < 1` installs the wrappers and the report but injects nothing, which
// is how a caller discovers how many allocations a program performs before
// sweeping 1..N over them. At process startup, `BUCLE_FAULT_ALLOC` overrides
// `failAt`, allowing one instrumented executable to serve that whole sweep.
// Call ONLY when the regime is requested, ONLY after materializeBuiltinRuntime,
// and - when HEAPTRC is also on - AFTER installHeapTracking, so a failed
// allocation is not counted as a live block.
void installAllocationFaultInjection(llvm::Module& module,
                                    std::int64_t failAt);

// The program allocator (BUCLE/ARC-UPGRADE-1, DG-ARC-UPGRADE-1-B). Renames every
// remaining call of `malloc`, `calloc`, `realloc` and `free` to the size-class
// allocator in `bucle_pool_rt`, except inside that allocator's own bodies, and
// declares what it renames to. materializeBuiltinRuntime links the allocator
// into any module that holds one of the four names, so a runtime module and a
// standalone emission define what a program module only declares.
//
// Call on EVERY module of a program build and on a standalone emission, ALWAYS -
// a block must never cross from one allocator to the other - and LAST, after
// installHeapTracking and installAllocationFaultInjection, so that both regimes
// still key on the C names and their own wrappers are bound with the rest.
//
// Returns false when, after the rename, the module still holds one of the four
// C names outside the allocator's own bodies - a definition of one, or a use the
// rename did not reach - and describes the first such reference in `unbound`.
// The caller must refuse such a module (BUCLE/RUNTIME-16): a block it frees
// could have come from the other allocator.
bool bindProgramAllocator(llvm::Module& module, std::string& unbound);

// Register a language-specific runtime materializer.  The callback is called
// by materializeBuiltinRuntime after the generic write/read helpers and before
// the ARC runtime, so declared ARC function stubs are visible.
// Called once at static-init time by each language's *_runtime.cpp.
void registerLanguageRuntime(const std::string& langKey,
                             std::function<void(llvm::Module&)> materializer);

} // namespace bucle::runtime

#endif // BUCLE_RUNTIME_LLVM_RUNTIME_HPP
