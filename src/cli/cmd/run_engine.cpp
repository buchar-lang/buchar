// =============================================
// File: src\cli\cmd\run_engine.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/cli/cmd/run_engine.hpp>

#include <bucle/compiler/backend/llvm/jit.hpp>

#include <iostream>
#include <utility>

namespace bucle::cli::cmd {

namespace {

bucle::llvmutil::OptLevel toLlvmOptLevel(OptLevel optLevel) {
  switch (optLevel) {
    case OptLevel::O0: return bucle::llvmutil::OptLevel::O0;
    case OptLevel::O1: return bucle::llvmutil::OptLevel::O1;
    case OptLevel::O2: return bucle::llvmutil::OptLevel::O2;
    case OptLevel::O3: return bucle::llvmutil::OptLevel::O3;
  }
  return bucle::llvmutil::OptLevel::O2;
}

} // namespace

int run_program(const RunOptions& opt) {
  if (opt.file.empty()) {
    std::cerr << "No input file.\n";
    return 1;
  }

  CompileOptions compile;
  compile.mode = opt.mode;
  compile.files = {opt.file};
  compile.language = opt.language;
  compile.languages_dir = opt.languages_dir;
  compile.module_paths = opt.module_paths;
  compile.syntax_file = opt.syntax_file;
  compile.opt = opt.opt;
  compile.verify_bir = opt.verify_bir;
  compile.verify_llvm = opt.verify_llvm;
  compile.heaptrc = opt.heaptrc;
  compile.fault_alloc = opt.fault_alloc;
  compile.lto = opt.lto;
  compile.ast_passes = opt.ast_passes;
  compile.bir_passes = opt.bir_passes;
  compile.verbosity = opt.verbosity;

  CompiledProgram program;
  const int compileStatus = compile_to_memory(compile, program);
  if (compileStatus != 0) return compileStatus;

  bucle::llvmutil::ProgramCommandLine commandLine;
  commandLine.programName = opt.file;
  commandLine.arguments = opt.program_args;

  bucle::llvmutil::JITExecutionResult result =
      bucle::llvmutil::executeInMemory(std::move(program.modules),
                                       toLlvmOptLevel(opt.opt),
                                       opt.lto != LtoMode::None, commandLine);
  if (!result.ok) {
    std::cerr << "JIT execution failed: " << result.error << "\n";
    return 9;
  }
  return result.exitCode;
}

} // namespace bucle::cli::cmd
