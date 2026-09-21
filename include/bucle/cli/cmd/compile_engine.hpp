// =============================================
// File: include\bucle\cli\cmd\compile_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_COMPILE_ENGINE_HPP
#define BUCLE_CLI_CMD_COMPILE_ENGINE_HPP

#include <cstdint>
#include <string>
#include <vector>
#include <optional>
#include <filesystem>

#include <bucle/compiler/backend/llvm/jit.hpp>

namespace bucle::cli::cmd {

enum class CompileMode { Dynamic, Hardcoded };

enum class EmitKind { BIR, LL, BC, OBJ, EXE };   // .ll, .bc, .o, linked exe
enum class OptLevel { O0, O1, O2, O3 };
// BUCLE/RUNTIME-14 (DG-RT14-B): link-time optimization of a program build.
enum class LtoMode { None, Thin, Full };

struct CompileOptions {
  CompileMode mode = CompileMode::Hardcoded;

  // inputs
  std::vector<std::string> files;
  std::optional<std::string> language;                 // "none" means syntax-check only
  std::optional<std::filesystem::path> languages_dir;  // root of language folders (manifests etc.)
  // -I/--module-path occurrences in command-line order (BUCLE/MODPATH-1). Each
  // names module roots and may itself be a platform path-separator list.
  std::vector<std::string> module_paths;

  // dynamic grammar (optional)
  std::optional<std::string> syntax_file;
  bool syntax_check = false;

  // output control
  EmitKind emit = EmitKind::LL;
  OptLevel opt  = OptLevel::O2;
  std::optional<std::string> output_dir;               // per-file outputs into this dir, if provided
  // Opt-in content-addressed cache for dependency objects. A verified hit
  // replaces that unit's separate pipeline and restores its runtime
  // requirements; importing-program semantics and final linking still run.
  std::optional<std::filesystem::path> unit_cache_dir;
  bool print_ast = false;                              // before passes
  bool print_flattened = true;                         // print flattened ASTs
  bool print_sem = false;                              // after semantic analysis
  bool print_bir = false;                              // after AST→BIR
  bool verify_bir = true;
  bool verify_llvm = true;
  bool heaptrc = false;                                // HEAPTRC balance check (Tier A, -gh analogue)
  bool heaptrc_trace = false;                          // HEAPTRC leak tracing (Tier B; implies heaptrc)
  // FAULTALLOC allocation fault injection (BUCLE/HARN-7). Negative disables the
  // regime entirely; 0 installs it to count allocations without failing any; N
  // makes the Nth allocation call, and only that one, return NULL.
  std::int64_t fault_alloc = -1;

  // Program CPU baseline (BUCLE/TOOLCHAIN DG-TC-B): the default is the
  // portable x86-64-v3 baseline; --cpu native opts into this machine's CPU.
  bool cpu_native = false;

  // Link-time optimization (BUCLE/RUNTIME-14, `--lto[=thin|full]`). A program
  // build only - `--emit exe`, or the in-memory program `bucle run` executes -
  // and never together with the diagnostic regimes above (DG-RT14-C), whose
  // allocation counts an LTO link is free to change.
  LtoMode lto = LtoMode::None;

  // pass controls (names are resolved in PassManager)
  std::vector<std::string> ast_passes; // ordered
  std::vector<std::string> bir_passes; // ordered

  // tracing/logging
  int  verbosity = 0;
  bool log_lexer_engine = false;
  bool log_ast_engine   = false;
};

struct CompiledProgram {
  std::vector<bucle::llvmutil::InMemoryModule> modules;
};

/// Returns 0 on success; >0 on error (mirrors parse_engine convention).
int run_compile(const CompileOptions& opt);

/// Compile exactly one main source and all discovered units into owning LLVM
/// modules without writing an artifact.
int compile_to_memory(const CompileOptions& opt, CompiledProgram& out);

} // namespace bucle::cli::cmd

#endif // BUCLE_CLI_CMD_COMPILE_ENGINE_HPP
