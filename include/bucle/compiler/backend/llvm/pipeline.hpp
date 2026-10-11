// =============================================
// File: include\bucle\llvm\pipeline.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_LLVM_PIPELINE_HPP
#define BUCLE_LLVM_PIPELINE_HPP

#include <optional>
#include <string>
#include <vector>
#include <filesystem>

namespace llvm { class LLVMContext; class Module; }

namespace bucle::llvmutil {

enum class EmitKind { BIR, LL, BC, OBJ, EXE };
enum class OptLevel { O0, O1, O2, O3 };
// BUCLE/RUNTIME-14: how a program object takes part in link-time optimization.
enum class LtoMode { None, Thin, Full };

struct EmitOptions {
  EmitKind kind = EmitKind::LL;
  OptLevel opt  = OptLevel::O2;
  std::optional<std::string> outDir;
  std::string baseInput;         // for deriving output file name
  bool verify = true;
  // Program target CPU (BUCLE/TOOLCHAIN DG-TC-B): the default is the portable
  // x86-64-v3 baseline generated programs are distributed with. `cpuNative`
  // is the explicit opt-in (`--cpu native`) for a build tuned to this machine.
  bool cpuNative = false;
  // Print the complete logical link recipe before invoking LLD (concept 4.4).
  bool verboseLink = false;
  // BUCLE/RUNTIME-14: with EmitKind::OBJ, write the pre-link pipeline's bitcode
  // (ThinLTO bitcode carries its summary) instead of machine code, under the
  // same object file name, for linkObjects to optimize at link time.
  LtoMode lto = LtoMode::None;
};

bool optimizeAndEmit(llvm::LLVMContext& C, llvm::Module& M, const EmitOptions& opt);

// The host target's data layout, as an LLVM layout string, or empty when no host
// target machine can be created. The backend owns target selection, so it is the
// only place that can answer this; BIR lowering needs it because Op::SizeOf folds
// to a byte count while the module is still being built, long before the backend
// stamps the layout for code generation. Answering that query from LLVM's default
// layout mis-measures any aggregate with alignment padding.
std::string hostDataLayoutString();

// Stable inputs for content-addressing target objects. Target selection belongs
// to this backend, so cache clients query it rather than restating the program
// triple or CPU policy. programCpuName is defined in bucle_llvmopt, beside the
// middle end that also tunes for it on the JIT path (BUCLE/OPT-2).
std::string programTargetTriple();
std::string programCpuName(bool cpuNative);

// Link one or more object files into a single executable against the private
// LLVM-MinGW UCRT target sysroot (BUCLE/TOOLCHAIN T3) — the only program
// target per DG-TC-A. The sysroot is located beside this running executable;
// linking fails with a diagnostic if it is missing or incomplete.
// Used by the compile engine when building multi-file programs (program + unit objects).
// `extraObjs` are additional object files to link (e.g. the HEAPTRC runtime under
// --heaptrc-trace); `extraDefaultLibs` are extra default library names (e.g. kernel32),
// linked in addition to the sysroot's own default set.
// `lto` other than None asks LLD to optimize the program's bitcode objects at
// link time at `ltoOpt`, for both the middle end and code generation.
bool linkObjects(const std::vector<std::string>& objPaths, const std::string& exePath,
                 const std::vector<std::string>& extraObjs = {},
                 const std::vector<std::string>& extraDefaultLibs = {},
                 bool verboseLink = false,
                 LtoMode lto = LtoMode::None,
                 OptLevel ltoOpt = OptLevel::O2);

}

#endif // BUCLE_LLVM_PIPELINE_HPP
