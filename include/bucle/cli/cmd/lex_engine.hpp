// =============================================
// File: include\bucle\cli\cmd\lex_engine.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_CLI_CMD_LEX_ENGINE_HPP
#define BUCLE_CLI_CMD_LEX_ENGINE_HPP

#include <string>
#include <vector>
#include <optional>
#include <filesystem>
#include <bucle/compiler/frontend/lang/provider.hpp>

namespace bucle::cli::cmd {

enum class LexMode { Syntax, Dynamic, Hardcoded };

struct LexOptions {
  LexMode mode = LexMode::Syntax;

  // shared
  std::vector<std::string> files;
  std::vector<std::string> include_dirs;
  bool print_specs = false;
  bool reference_output = false;
  int  verbosity   = 0;

  // hardcoded + dynamic (for manifest discovery)
  std::optional<std::string> language;
  std::optional<std::filesystem::path> languages_dir;

  // dynamic only
  std::optional<std::string> syntax_file;
};

/// Returns 0 on success; >0 on error (mirrors your current return codes).
int run_lex(const LexOptions& opt);

} // namespace bucle::cli::cmd

#endif // BUCLE_CLI_CMD_LEX_ENGINE_HPP