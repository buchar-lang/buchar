// =============================================
// File: include\bucle\compiler\backend\llvm\opt_pipeline.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_COMPILER_BACKEND_LLVM_OPT_PIPELINE_HPP
#define BUCLE_COMPILER_BACKEND_LLVM_OPT_PIPELINE_HPP

#include <bucle/compiler/backend/llvm/pipeline.hpp>

#include <string>

namespace llvm { class Module; }

namespace bucle::llvmutil {

// Run LLVM's middle-end optimisation pipeline over a lowered module, selected
// by OptLevel: O0 runs nothing, O1/O2/O3 run the corresponding
// `default<On>` per-module pipeline. O2 and O3 add inductive range check
// elimination (BUCHAR/6-8), which LLVM's default pipeline lacks.
//
// This is the only middle end BUCLE has; the TargetMachine's CodeGenOptLevel
// governs instruction selection alone, which is why -O0 and -O3 produced
// identical IR before this existed. It lives in its own translation unit
// because both ahead-of-time emission and in-memory (JIT) execution must run
// the same pipeline, and the JIT must not have to link the LLD driver that the
// emission path pulls in.
//
// The module must already carry the target triple and data layout: passes read
// pointer sizes and alignments from it, and an empty layout makes their
// reasoning unsound. `cpu` names the CPU the cost model tunes for (BUCLE/OPT-2,
// DG-OPT-2-A), and O2 and O3 run the loop and SLP vectorizers against it, as
// clang does. Both paths pass programCpuName: the JIT passes the baseline even
// though it selects instructions for the host, so that `bucle run` and
// `bucle compile` produce the same optimised IR (DG-OPT-2-B). Returns false,
// having printed why, when no target machine can be created for the module.
bool runMiddleEndPipeline(llvm::Module& M, OptLevel optLevel,
                          const std::string& cpu);

// BUCLE/UNWIND-1: request an asynchronous unwind table for every function the
// module defines, and for any function a pass synthesizes later, as clang's
// MinGW target does. Windows x64 needs a `.pdata` entry for every function that
// allocates stack or calls; without `uwtable`, LLVM omits one for any function
// it infers `nounwind`, and no debugger, profiler or WER can walk the stack
// through it. Called before the middle end, so `--emit ll` shows it and the
// inliner's attribute merge sees it, on both the emission and the JIT path.
void requireUnwindTables(llvm::Module& M);

// BUCLE/RUNTIME-14: the pre-link half of link-time optimization. Selected by
// OptLevel exactly as above, but the ThinLTO or full-LTO pre-link pipeline runs
// instead of the per-module one, deferring the whole-program work to the link;
// O0 runs LLVM's O0 pipeline prepared for that link. `cpu` and the result are
// as for runMiddleEndPipeline.
bool runLtoPreLinkPipeline(llvm::Module& M, OptLevel optLevel, bool thin,
                           const std::string& cpu);

} // namespace bucle::llvmutil

#endif // BUCLE_COMPILER_BACKEND_LLVM_OPT_PIPELINE_HPP
