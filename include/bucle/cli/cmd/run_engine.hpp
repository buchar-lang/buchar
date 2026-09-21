// =============================================
// File: include\bucle\cli\cmd\run_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_RUN_ENGINE_HPP
#define BUCLE_CLI_CMD_RUN_ENGINE_HPP

#include <bucle/cli/cmd/compile_engine.hpp>

#include <filesystem>
#include <optional>
#include <string>
#include <vector>

namespace bucle::cli::cmd {

struct RunOptions {
  CompileMode mode = CompileMode::Hardcoded;
  std::string file;
  std::optional<std::string> language;
  std::optional<std::filesystem::path> languages_dir;
  std::vector<std::string> module_paths;  // -I/--module-path, as CompileOptions
  std::optional<std::string> syntax_file;
  OptLevel opt = OptLevel::O2;
  bool verify_bir = true;
  bool verify_llvm = true;
  // HEAPTRC balance check (Tier A). Tier B tracing is not offered here: its
  // leak backtraces need the native `bucle_heaptrc_rt` object on a link line,
  // and an in-memory program has none.
  bool heaptrc = false;
  // FAULTALLOC allocation fault injection (BUCLE/HARN-7). Negative disables it,
  // 0 counts without failing, N fails the Nth allocation. Unlike HEAPTRC's
  // trace tier this needs nothing on a link line, so the JIT offers it in full.
  std::int64_t fault_alloc = -1;
  // BUCLE/RUNTIME-14 (DG-RT14-A): an in-memory program has no link step, so
  // `--lto` merges all of its modules into one before the middle end runs. Thin
  // and full are accepted for symmetry with `compile` and behave identically.
  LtoMode lto = LtoMode::None;
  // BUCLE/CMDLN-ARGS-1: the program's own arguments, everything after `--` on
  // the `run` command line. The program sees `file` as its argument 0.
  std::vector<std::string> program_args;
  std::vector<std::string> ast_passes;
  std::vector<std::string> bir_passes;
  int verbosity = 0;
};

int run_program(const RunOptions& opt);

} // namespace bucle::cli::cmd

#endif // BUCLE_CLI_CMD_RUN_ENGINE_HPP
