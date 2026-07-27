// =============================================
// File: include\bucle\llvm\pipeline.hpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2025 North Bohemian Computing Factory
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

struct EmitOptions {
  EmitKind kind = EmitKind::LL;
  OptLevel opt  = OptLevel::O2;
  std::optional<std::string> outDir;
  std::string baseInput;         // for deriving output file name
  bool verify = true;
};

bool optimizeAndEmit(llvm::LLVMContext& C, llvm::Module& M, const EmitOptions& opt);

// Link one or more object files into a single executable.
// Used by the compile engine when building multi-file programs (program + unit objects).
// `extraObjs` are additional object files to link (e.g. the HEAPTRC runtime under
// --heaptrc-trace); `extraDefaultLibs` are extra `-defaultlib:` names (e.g. kernel32).
bool linkObjects(const std::vector<std::string>& objPaths, const std::string& exePath,
                 const std::vector<std::string>& extraObjs = {},
                 const std::vector<std::string>& extraDefaultLibs = {});

}

#endif // BUCLE_LLVM_PIPELINE_HPP
